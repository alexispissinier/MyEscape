//
//  SearchEscapeRoomVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import GoogleMaps
import MyEscapeAPI
import GoogleMapsUtils

class SearchEscapeRoomVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    @IBOutlet weak var vwBgTopBar: UIView!
    @IBOutlet weak var roomListTableBG: UIView!
    @IBOutlet weak var consRoomListTableHeight: NSLayoutConstraint!
    @IBOutlet weak var segmentVW: UISegmentedControl!
    @IBOutlet weak var vwBgSearch: UIView!
    @IBOutlet weak var tfSearch: UITextField!
    @IBOutlet weak var mpView: GMSMapView!
    @IBOutlet weak var vwBgList: UIView!
    private var viewModel: SearchEscapeRoomVCViewModelProtocol!
    
    @IBOutlet weak var consFiltersHeight: NSLayoutConstraint!
    @IBOutlet weak var btnClearAll: UIButton!
    @IBOutlet weak var collView: UICollectionView!
    var locationManager: CLLocationManager!
    var currentLocation: CLLocation?
    var preciseLocationZoomLevel: Float = 15.0
    var approximateLocationZoomLevel: Float = 10.0
    private var clusterManager: GMUClusterManager!
    var isShowingRooms: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
       // mpView.rot
        LocationService.sharedInstance.startUpdatingLocation()
        self.setupMapView()
        self.vwBgList.isHidden = true
        self.vwBgTopBar.backgroundColor = .clear
        
        let titleTextSelectedAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white, NSAttributedString.Key.font: UIFont.SourceSansProRegular(ofSize: 16)]
        let titleTextUnSelectedAttributes = [NSAttributedString.Key.foregroundColor: UIColor.hexStringToUIColor(hexStr: "EF9292"), NSAttributedString.Key.font: UIFont.SourceSansProRegular(ofSize: 16)]
        segmentVW.setTitleTextAttributes(titleTextUnSelectedAttributes as [NSAttributedString.Key : Any], for: .normal)
        segmentVW.setTitleTextAttributes(titleTextSelectedAttributes as [NSAttributedString.Key : Any], for: .selected)
        
        vwBgSearch.layer.shadowOffset = CGSize(width: 2, height: 2)
        vwBgSearch.layer.shadowColor = UIColor.black.cgColor
        vwBgSearch.layer.shadowOpacity = 0.7
        vwBgSearch.layer.shadowRadius = 4
        vwBgSearch.clipsToBounds = false
        
        segmentVW.layer.shadowOffset = CGSize(width: 2, height: 2)
        segmentVW.layer.shadowColor = UIColor.black.cgColor
        segmentVW.layer.shadowOpacity = 0.3
        segmentVW.layer.shadowRadius = 4
        segmentVW.clipsToBounds = false
        
        self.setDependency()
        self.viewModel.getDataForLocation()
        self.bind()
        collView.registerCell(type: RoomTagsCVC.self)
        
        let button = UIButton(frame: CGRect(x: 20, y: screenHeight-150, width: 150, height: 30))
          button.backgroundColor = .gray
          button.setTitle("Test Company", for: .normal)
          button.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
        button.roundedCorner(radius: 4.0)
          self.view.addSubview(button)
    }
    @objc func buttonAction(sender: UIButton!) {
        Router.showCompanyDetail(comp: CompanyCustom(idStr: "2be808b4-c4bd-ee11-b661-00224838a5b3"))
    }
    func setDependency() {
        self.viewModel = SearchEscapeRoomVCViewModel.init()
    }
    
    func bind() {
        viewModel.isLoading.bind {[weak self]  loading in
            if loading{
//                self?.btnContinue.showLoader(userInteraction: false)
            }else{
                self?.loadCards()
            }
        }
        
        viewModel.companyList.bind { [weak self] arr in
            self?.mpView.clear()
            self?.clusterManager.clearItems()
            
            self?.showMarkerOnMap()
        }
    }

    @IBAction func textUpdateInSearch(_ sender: UITextField) {
        
    }
    @IBAction func btnFilterPressed(_ sender: UIButton) {
        Router.showSearchOptions {
            self.designSearchHeader()
        }
    }
    @IBAction func btnClearAllPressed(_ sender: UIButton) {
        FilterManager.sharedInstance.resetFilters()
        self.designSearchHeader()
    }
    @IBAction func mapListSwitched(_ sender: UISegmentedControl) {
        if self.segmentVW.selectedSegmentIndex == 0 {
            self.vwBgList.isHidden = true
            self.vwBgTopBar.backgroundColor = .clear
            self.vwBgSearch.backgroundColor = .white
            vwBgSearch.clipsToBounds = false
            segmentVW.clipsToBounds = false
        } else {
            self.vwBgList.isHidden = false
            self.vwBgTopBar.backgroundColor = .white
            self.vwBgSearch.backgroundColor = .hexStringToUIColor(hexStr: "F2F2F2")
            vwBgSearch.clipsToBounds = true
            segmentVW.clipsToBounds = true
            
        }
    }
    func setupMapView() {
        locationManager = CLLocationManager()
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestWhenInUseAuthorization()
        locationManager.distanceFilter = 50
        locationManager.startUpdatingLocation()
        locationManager.delegate = self
        
        let camera = GMSCameraPosition.camera(withLatitude: 48.865716, longitude: 2.349014, zoom: 10.0)
        mpView.camera = camera
        mpView.isMyLocationEnabled = true
        
        do {
                    // Set the map style by passing the URL of the local file.
                    if let styleURL = Bundle.main.url(forResource: "style", withExtension: "json") {
                        mpView.mapStyle = try GMSMapStyle(contentsOfFileURL: styleURL)

                    } else {
                        NSLog("Unable to find style.json")
                    }
                } catch {
                    NSLog("One or more of the map styles failed to load. \(error)")
                }
        
        let iconGenerator = GMUDefaultClusterIconGenerator(buckets: [99999], backgroundColors: [UIColor.appRed])
        let algorithm = GMUNonHierarchicalDistanceBasedAlgorithm()
        let renderer = GMUDefaultClusterRenderer(mapView: mpView, clusterIconGenerator: iconGenerator)
        clusterManager = GMUClusterManager(map: mpView, algorithm: algorithm, renderer: renderer)
        
        // Register self to listen to GMSMapViewDelegate events.
        clusterManager.setMapDelegate(self)
        
        // Generate and add random items to the cluster manager.
//        generateClusterItems()

        // Call cluster() after items have been added to perform the clustering and rendering on map.
        clusterManager.cluster()
    }
    func showMarkerOnMap() {
        for obj in viewModel.locationList {
            if let loc = obj.location, let com = obj.company {
                placeMarker(location: CLLocationCoordinate2D(latitude: loc.location?.latitude?.toDouble() ?? 0.0, longitude: loc.location?.longitude?.toDouble() ?? 0.0), loc: obj)
            }
         }
        
    }
    func placeMarker(location: CLLocationCoordinate2D, loc: LocationForCompany) {
        let marker = GMSMarker(position: CLLocationCoordinate2DMake(location.latitude, location.longitude))
        marker.userData = loc
        let icon = UIImage(named: "pinMap")?.withRenderingMode(.alwaysOriginal)
        let markerView = UIImageView(image: icon)
        marker.iconView = markerView
        marker.tracksViewChanges = true
        clusterManager.add(marker)
        //            marker.map = mpView
    }
    
    func showRooms() {
//        self.roomListTableBG.isHidden = false
//        self.consRoomListTableHeight.constant = 400
//        UIView.animate(withDuration: 0.5) {
//            self.view.layoutIfNeeded()
//        }
    }
}

extension SearchEscapeRoomVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        var arrLocList = [CompanyListTVC.UiModel]()
        
        for obj in viewModel.locationList {
            arrLocList.append(CompanyListTVC.UiModel(title: "TBD", companyName: obj.company?.companyName, theme: "TBD", difficult: "TBD", distance: "TBD", imgUrl: "TBD") {
                print("Tapped on room")
//                Router.showRoomDetail(room: nil)
            } )
        }
        
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            items: arrLocList
        ))
        
        tableView.reloadCards(for: sections)
    }
    
    func designSearchHeader() {
        let arrSelectedFilters = FilterManager.sharedInstance.getFilterStringArray()
        
        if arrSelectedFilters.count > 0 {
            self.btnClearAll.isHidden = false
            self.collView.isHidden = false
            self.consFiltersHeight.constant = 48
        } else {
            self.btnClearAll.isHidden = true
            self.collView.isHidden = true
            self.consFiltersHeight.constant = 0
        }
        
        self.collView.reloadData()
        
//        var sections = [CardCollectionViewSection]()
//        
//        var arrFilterList = [RoomTagsCVC.UiModel]()
//        
//        for obj in arrSelectedFilters {
//            arrFilterList.append(RoomTagsCVC.UiModel(title: obj, color: UIColor.getRandomAppRedColor())  )
//        }
//        
//        sections.append(CardCollectionViewSection(
//            RoomTagsCVC.self,
//            items: arrFilterList
//        ))
//        
//        collView.reloadCards(for: sections)
    }
}
extension SearchEscapeRoomVC: CLLocationManagerDelegate {

  // Handle incoming location events.
  func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    let location: CLLocation = locations.last!
    print("Location: \(location)")

    let zoomLevel = locationManager.accuracyAuthorization == .fullAccuracy ? preciseLocationZoomLevel : approximateLocationZoomLevel
    let camera = GMSCameraPosition.camera(withLatitude: location.coordinate.latitude,
                                          longitude: location.coordinate.longitude,
                                          zoom: zoomLevel)

    if mpView.isHidden {
        mpView.isHidden = false
        mpView.camera = camera
    } else {
        mpView.animate(to: camera)
    }
      locationManager.stopUpdatingLocation()
  }

  // Handle authorization for the location manager.
  func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
    // Check accuracy authorization
    let accuracy = manager.accuracyAuthorization
    switch accuracy {
    case .fullAccuracy:
        print("Location accuracy is precise.")
    case .reducedAccuracy:
        print("Location accuracy is not precise.")
    @unknown default:
      fatalError()
    }
    
    // Handle authorization status
    switch status {
    case .restricted:
      print("Location access was restricted.")
    case .denied:
      print("User denied access to location.")
      // Display the map using the default location.
        mpView.isHidden = false
    case .notDetermined:
      print("Location status not determined.")
    case .authorizedAlways: fallthrough
    case .authorizedWhenInUse:
      print("Location status is OK.")
    @unknown default:
      fatalError()
    }
  }

  // Handle location manager errors.
  func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
//    locationManager.stopUpdatingLocation()
    print("Error: \(error)")
  }
}
extension SearchEscapeRoomVC: GMSMapViewDelegate {
    
    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
      mapView.animate(toLocation: marker.position)
      if let _ = marker.userData as? GMUCluster {
        mapView.animate(toZoom: mapView.camera.zoom + 1)
        NSLog("Did tap cluster")
        return true
      }
      NSLog("Did tap marker")
        isShowingRooms = true
        self.showRooms()
        let mapInsets = UIEdgeInsets(top: 20.0, left: 0.0, bottom: 150, right: 0.0)
        self.mpView.padding = mapInsets
        
        let camera = GMSCameraPosition.camera(withLatitude: marker.position.latitude, longitude: marker.position.longitude, zoom: 15.0)
        self.mpView.animate(to: camera)
        
        
      return false
    }
    func mapView(_ mapView: GMSMapView, markerInfoWindow marker: GMSMarker) -> UIView? {
        // Customize the info window view
        if let loc : LocationForCompany = marker.userData as? LocationForCompany {
            var widthText = loc.company?.companyName?.widthOfString(usingFont: .SourceSansProMedium(ofSize: 15)) ?? 50
            if widthText > 200 {
                widthText = 200
            }
            let infoWindow = UIView(frame: CGRect(x: 0, y: 0, width: widthText+20, height: 35))
            infoWindow.backgroundColor = UIColor.hexStringToUIColor(hexStr: "F8F8F9")
            infoWindow.layer.cornerRadius = 5
            infoWindow.layer.masksToBounds = true
            
            
            let titleLabel = UILabel(frame: CGRect(x: 10, y: 7.5, width: widthText, height: 20))
            titleLabel.textColor = .appRed
            titleLabel.font = .SourceSansProMedium(ofSize: 15)
            
       
            
            titleLabel.text = loc.company?.companyName
            infoWindow.addSubview(titleLabel)
            
            return infoWindow
        } else {
            return nil
        }
        
        
    }
    func mapView(_ mapView: GMSMapView, didTapInfoWindowOf marker: GMSMarker) {
        // Handle info window tap
        if let loc : LocationForCompany = marker.userData as? LocationForCompany {
            if let companyObj = loc.company {
                Router.showCompanyDetail(comp: CompanyCustom(obj: companyObj))
            }
            
        }
    }
}

extension SearchEscapeRoomVC : UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return FilterManager.sharedInstance.getFilterStringArray().count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: RoomTagsCVC.self, for: indexPath)
        let obj = FilterManager.sharedInstance.getFilterStringArray()[indexPath.item]
        cell.lblTag.text = obj
        cell.vwBg.backgroundColor = UIColor.getRandomAppRedColor()
        return cell
    }
}

class POIItem: NSObject, GMUClusterItem {
  var position: CLLocationCoordinate2D
  var name: String!

  init(position: CLLocationCoordinate2D, name: String) {
    self.position = position
    self.name = name
  }
}

