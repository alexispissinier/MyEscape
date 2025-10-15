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
import ProgressHUD

class SearchEscapeRoomVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    @IBOutlet private weak var companyRoomTableView: CardTableView!
    @IBOutlet private weak var companyNameCollView: UICollectionView!
    @IBOutlet weak var vwBgTopBar: UIView!
    @IBOutlet weak var roomListTableBG: UIView!
    @IBOutlet weak var consRoomListTableHeight: NSLayoutConstraint!
    @IBOutlet weak var segmentVW: UISegmentedControl!
    @IBOutlet weak var vwBgSearch: UIView!
    @IBOutlet weak var tfSearch: UITextField!
    @IBOutlet weak var mpView: GMSMapView!
    @IBOutlet weak var vwBgList: UIView!
    private var viewModel: SearchEscapeRoomVCViewModelProtocol!
    var allMarkers = [GMSMarker]()
    var isLoadedView = false
    var allowAutoChangeInZoom = true
    var allowMapRefocusOnPoints = false
    
    @IBOutlet weak var lblSearchListTitle: UILabel!
    @IBOutlet weak var lblSearchTopTitle: UILabel!
    @IBOutlet weak var consFiltersHeight: NSLayoutConstraint!
    @IBOutlet weak var btnClearAll: UIButton!
    @IBOutlet weak var btnFilter: UIButton!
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
        self.isLoadedView = true
        self.tfSearch.placeholder = "searchPlaceholder"~
        self.setupMapView()
        self.vwBgList.isHidden = true
        self.vwBgTopBar.backgroundColor = .clear
        
        let titleTextSelectedAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white, NSAttributedString.Key.font: UIFont.SourceSansProRegular(ofSize: 16)]
        let titleTextUnSelectedAttributes = [NSAttributedString.Key.foregroundColor: UIColor.hexStringToUIColor(hexStr: "7B0D04"), NSAttributedString.Key.font: UIFont.SourceSansProRegular(ofSize: 16)]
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
        segmentVW.setTitle("mapSegment"~, forSegmentAt: 0)
        segmentVW.setTitle("listSegment"~, forSegmentAt: 1)
        
        self.setDependency()
        
        self.bind()
        tableView.contentInset.bottom = 100
        
        // Initialize Swipe Gesture Recognizer
            let swipeGestureRecognizerDown = UISwipeGestureRecognizer(target: self, action: #selector(didSwipe(_:)))

            // Configure Swipe Gesture Recognizer
            swipeGestureRecognizerDown.direction = .down
        roomListTableBG.addGestureRecognizer(swipeGestureRecognizerDown)
        
        roomListTableBG.layer.shadowOffset = CGSize(width: 2, height: 2)
        roomListTableBG.layer.shadowColor = UIColor.black.cgColor
        roomListTableBG.layer.shadowOpacity = 0.3
        roomListTableBG.layer.shadowRadius = 4
        roomListTableBG.clipsToBounds = false
        
        self.lblSearchListTitle.text = "Search results"~
        self.lblSearchTopTitle.text = "Research"~
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.designSearchHeader()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
//        self.tfSearch.text = ""
    }
   
    @objc private func didSwipe(_ sender: UISwipeGestureRecognizer) {
//        let mapInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
//        self.mpView.padding = mapInsets
//        self.consRoomListTableHeight.constant = 0
//        UIView.animate(withDuration: 0.5) {
//            self.roomListTableBG.isHidden = true
//            self.view.layoutIfNeeded()
//        }
        self.unselectMarker()
    }
    
    func setDependency() {
        self.viewModel = SearchEscapeRoomVCViewModel.init()
    }
    func refreshResults() {
        if self.isLoadedView {
            self.viewModel.getDataForLocation(latitude: String(LocationService.sharedInstance.locationManager?.location?.coordinate.latitude ?? 0.0), longitude: String(LocationService.sharedInstance.locationManager?.location?.coordinate.longitude ?? 0.0))
        }
        
    }
    
    func bind() {
        viewModel.isLoading.bind {[weak self]  loading in
            if loading{
                ProgressHUD.animate()
            }else{
                ProgressHUD.dismiss()
            }
        }
        
        viewModel.companyListNameSelected.bind { [weak self] arr in
            self?.companyNameCollView.reloadData()
        }
        
        viewModel.locationList.bind { [weak self] arr in
            self?.mpView.clear()
            self?.clusterManager.clearItems()
            
            self?.showMarkerOnMap()
            self?.loadCards()
        }
    }

   
    @IBAction func btnFilterPressed(_ sender: UIButton) {
        if self.viewModel.isLoading.value {
            return
        }
        if FilterManager.sharedInstance.arrTheme.count == 0 {
            return
        }
        self.allowAutoChangeInZoom = false
        self.tfSearch.resignFirstResponder()
        Router.showSearchOptions(searchResponseModel: self.viewModel.searchResponseModel) { response in
            print("")
            self.tfSearch.text = ""
            self.designSearchHeader()
            
//            let mapInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
//            self.mpView.padding = mapInsets
//            self.consRoomListTableHeight.constant = 0
//            self.roomListTableBG.isHidden = true
//            self.view.layoutIfNeeded()
            self.hideCompanyTable()
            self.viewModel.setDataForLocation(responseModel: response)
        }
        
    }
    @IBAction func btnClearAllPressed(_ sender: UIButton) {
        FilterManager.sharedInstance.resetFilters()
        self.designSearchHeader()
    }
    @IBAction func btnHideCompanyTablePressed(_ sender: UIButton) {
        
        self.hideCompanyTable()
    }
    func unselectMarker() {
        self.hideCompanyTable()
        self.mpView.selectedMarker = nil
        for obj in allMarkers {
            let icon = UIImage(named: "pinMap")?.withRenderingMode(.alwaysOriginal)
            let markerView = UIImageView(image: icon)
            obj.iconView = markerView
            obj.zIndex = 1
        }
    }
    func hideCompanyTable() {
        let mapInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
        self.mpView.padding = mapInsets
        self.consRoomListTableHeight.constant = 0
        UIView.animate(withDuration: 0.5) {
            self.roomListTableBG.isHidden = true
            self.view.layoutIfNeeded()
        }
    }
    @IBAction func mapListSwitched(_ sender: UISegmentedControl) {
        if self.segmentVW.selectedSegmentIndex == 0 {
            self.selectMap()
        } else {
            self.selectList()
        }
    }
    func selectList() {
        self.tfSearch.resignFirstResponder()
        self.vwBgList.isHidden = false
        self.vwBgTopBar.backgroundColor = .white
        self.vwBgSearch.backgroundColor = .hexStringToUIColor(hexStr: "F2F2F2")
        vwBgSearch.clipsToBounds = true
        segmentVW.clipsToBounds = false
        self.unselectMarker()
    }
    func selectMap() {
        self.tfSearch.resignFirstResponder()
        self.vwBgList.isHidden = true
        self.vwBgTopBar.backgroundColor = .clear
        self.vwBgSearch.backgroundColor = .white
        vwBgSearch.clipsToBounds = false
        segmentVW.clipsToBounds = false
    }
    func setupMapView() {
        locationManager = CLLocationManager()
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        
        let authStatus = locationManager.authorizationStatus
        if authStatus == .notDetermined {
            locationManager.requestWhenInUseAuthorization()
        } else {
            
        }
        
        
        locationManager.distanceFilter = 50
        locationManager.startUpdatingLocation()
        locationManager.delegate = self
        
        let camera = GMSCameraPosition.camera(withLatitude: 48.865716, longitude: 2.349014, zoom: 1.0)
        mpView.camera = camera
        mpView.isMyLocationEnabled = true
        mpView.settings.myLocationButton = true
        mpView.delegate = self

        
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
        let algorithm = GMUNonHierarchicalDistanceBasedAlgorithm(clusterDistancePoints: 100)
        let renderer = GMUDefaultClusterRenderer(mapView: mpView, clusterIconGenerator: iconGenerator)
        clusterManager = GMUClusterManager(map: mpView, algorithm: algorithm ?? GMUNonHierarchicalDistanceBasedAlgorithm(), renderer: renderer)
        
        // Register self to listen to GMSMapViewDelegate events.
        clusterManager.setMapDelegate(self)
        
        // Generate and add random items to the cluster manager.
//        generateClusterItems()

        // Call cluster() after items have been added to perform the clustering and rendering on map.
        clusterManager.cluster()
    }
    func showMarkerOnMap() {
        let zoomLevel = Float(12.0)//locationManager.accuracyAuthorization == .fullAccuracy ? preciseLocationZoomLevel : approximateLocationZoomLevel
      
        self.mpView.clear()
        self.clusterManager.clearItems()
        allMarkers.removeAll()
        
        var arrLocations = viewModel.locationList.value
        
        if let strSearch = self.tfSearch.text?.trim().lowercased(), strSearch.isEmpty == false {
            arrLocations = arrLocations.filter({ ob in
                (ob.roomName?.lowercased().contains(strSearch) ?? false) || (ob.companyName?.lowercased().contains(strSearch) ?? false) || (ob.address?.lowercased().contains(strSearch) ?? false) || (ob.description?.lowercased().contains(strSearch) ?? false)
            })
        }
        var bounds = GMSCoordinateBounds()
        for obj in arrLocations {//viewModel.locationList.value {
            let coordinate = CLLocationCoordinate2D(
                    latitude: obj.latitude?.toDouble() ?? 0.0,
                    longitude: obj.longitude?.toDouble() ?? 0.0
                )
            
            placeMarker(location: coordinate, loc: obj)
            bounds = bounds.includingCoordinate(coordinate)
         }
        if self.allowAutoChangeInZoom {
            self.allowAutoChangeInZoom = false
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
                //call any function
                let camera = GMSCameraPosition.camera(withLatitude: self?.locationManager.location?.coordinate.latitude ?? 0.0, longitude: self?.locationManager.location?.coordinate.longitude ?? 0.0,
                                                      zoom: zoomLevel)
                // self?.mpView.animate(to: camera)//.animate(toZoom: 12.0)//camera = camera
                
                //  self?.mpView.camera = camera
                
                
                CATransaction.begin()
                CATransaction.setValue(1.0, forKey: kCATransactionAnimationDuration)
                self?.mpView.animate(to: camera)
                CATransaction.commit()
            }
        } else if self.allowMapRefocusOnPoints {
            self.allowMapRefocusOnPoints = false
            CATransaction.begin()
            CATransaction.setValue(1.0, forKey: kCATransactionAnimationDuration)
            self.mpView.animate(with: GMSCameraUpdate.fit(bounds))
            CATransaction.commit()
        }
    }
    func placeMarker(location: CLLocationCoordinate2D, loc: Value) {
        let marker = GMSMarker(position: CLLocationCoordinate2DMake(location.latitude, location.longitude))
        marker.userData = loc
        let icon = UIImage(named: "pinMap")?.withRenderingMode(.alwaysOriginal)
        let markerView = UIImageView(image: icon)
        marker.iconView = markerView
        marker.tracksViewChanges = true
        clusterManager.add(marker)
        allMarkers.append(marker)
        //            marker.map = mpView
    }
    
    func showRooms(for companyId: String) {
        self.loadCardsForSelected(for: companyId)
        let probableHeight = CGFloat((self.viewModel.getListForCompany(idCompany: companyId).count*108)+44+40)
        var heightActual = CGFloat(0)
        if probableHeight > CGFloat(300) {
            heightActual = CGFloat(300)
        } else {
            heightActual = CGFloat(probableHeight)
        }
        self.roomListTableBG.isHidden = false
        self.consRoomListTableHeight.constant = heightActual
        UIView.animate(withDuration: 0.5) {
            self.view.layoutIfNeeded()
        }
    }
}

extension SearchEscapeRoomVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        var arrLocList = [RoomListTVC.UiModel]()
        var arrLocations = viewModel.searchResponseModel?.value ?? []
        
        if let strSearch = self.tfSearch.text?.trim().lowercased(), strSearch.isEmpty == false {
            arrLocations = arrLocations.filter({ ob in
                (ob.roomName?.lowercased().contains(strSearch) ?? false) || (ob.companyName?.lowercased().contains(strSearch) ?? false) || (ob.address?.lowercased().contains(strSearch) ?? false) || (ob.description?.lowercased().contains(strSearch) ?? false)
            })
        }
        
        for room in arrLocations {
            
            let myLocation = CLLocation(latitude: LocationService.sharedInstance.lastLocation?.coordinate.latitude ?? 0.0, longitude: LocationService.sharedInstance.lastLocation?.coordinate.longitude ?? 0.0)

            //room location
            let roomLocation = CLLocation(latitude: room.latitude?.toDouble() ?? 0.0, longitude: room.longitude?.toDouble() ?? 0.0)

            //Measuring my distance to room (in km)
            let distance = myLocation.distance(from: roomLocation) / 1000
        
            
//            arrLocList.append(CompanyListTVC.UiModel(title: obj.roomName
//                                                     , companyName: obj.companyName, theme: obj.themes?.compactMap({ theme in theme.theme }).joined(separator: " | "), difficult: DifficultyEnum(rawValue: obj.difficulty ?? "1")?.displayTitle, distance: LocationService.sharedInstance.lastLocation?.coordinate.latitude == nil ? "" : String(format: "%.1fkm", distance), imgUrl: obj.urLmedia) {
//                print("Tapped on room")
////                Router.showRoomDetail(room: nil)
//            } )
            arrLocList.append(RoomListTVC.UiModel(
                title: room.roomName, theme: room.themes?.compactMap({ theme in theme.theme }).joined(separator: " | "), difficulty: DifficultyEnum(rawValue: room.difficulty ?? "1")?.displayTitle, distance: LocationService.sharedInstance.lastLocation?.coordinate.latitude == nil ? "" : String(format: "%.1fkm", distance), imgUrl: room.urLmedia ?? "", review: "\(room.nbOfRating ?? 0) "+"Reviews"~, companyName: room.companyName, reviewValue: Float(room.avgRating ?? 0), selectRowTapped: {
                    Router.showRoomDetail(room: RoomCustom(obj: room), navController: self.navigationController)
                }
        ))
        }
        
        sections.append(CardTableViewSection(
            RoomListTVC.self,
            items: arrLocList
        ))
        
        tableView.reloadCards(for: sections)
    }
    private func loadCardsForSelected(for companyId: String) {
        var sections = [CardTableViewSection]()
        
        var arrLocList = [RoomListTVC.UiModel]()
        
        for room in viewModel.getListForCompany(idCompany: companyId) {
            
            let myLocation = CLLocation(latitude: LocationService.sharedInstance.lastLocation?.coordinate.latitude ?? 0.0, longitude: LocationService.sharedInstance.lastLocation?.coordinate.longitude ?? 0.0)

            //room location
            let roomLocation = CLLocation(latitude: room.latitude?.toDouble() ?? 0.0, longitude: room.longitude?.toDouble() ?? 0.0)

            //Measuring my distance to room (in km)
            let distance = myLocation.distance(from: roomLocation) / 1000
        
            arrLocList.append(RoomListTVC.UiModel(
                title: room.roomName, theme: room.themes?.compactMap({ theme in theme.theme }).joined(separator: " | "), difficulty: DifficultyEnum(rawValue: room.difficulty ?? "1")?.displayTitle, distance: LocationService.sharedInstance.lastLocation?.coordinate.latitude == nil ? "" : String(format: "%.1fkm", distance), imgUrl: room.urLmedia ?? "", review: "\(room.nbOfRating ?? 0) "+"Reviews"~, companyName: room.companyName, reviewValue: Float(room.avgRating ?? 0), selectRowTapped: {
                    Router.showRoomDetail(room: RoomCustom(obj: room), navController: self.navigationController)
                }
        ))
        }
        
        sections.append(CardTableViewSection(
            RoomListTVC.self,
            items: arrLocList
        ))
        
        companyRoomTableView.reloadCards(for: sections)
    }
    
    func designSearchHeader() {
        self.btnFilter.isSelected = !(FilterManager.sharedInstance.makeSearchStringFromFilters() == nil)
    }
}
extension SearchEscapeRoomVC: CLLocationManagerDelegate {

  // Handle incoming location events.
  func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    let location: CLLocation = locations.last!
    print("Location: \(location)")
      
      self.viewModel.getDataForLocation(latitude: String(location.coordinate.latitude), longitude: String(location.coordinate.longitude))

      let zoomLevel = Float(5.0)//locationManager.accuracyAuthorization == .fullAccuracy ? preciseLocationZoomLevel : approximateLocationZoomLevel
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
    
    func mapView(_ mapView: GMSMapView, didTapAt coordinate: CLLocationCoordinate2D) {
//        let mapInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
//        self.mpView.padding = mapInsets
//        self.consRoomListTableHeight.constant = 0
//        UIView.animate(withDuration: 0.5) {
//            self.roomListTableBG.isHidden = true
//            self.view.layoutIfNeeded()
//        }
        self.unselectMarker()
    }
    
    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
//      mapView.animate(toLocation: marker.position)
      if let _ = marker.userData as? GMUCluster {
//        mapView.animate(toZoom: mapView.camera.zoom + 1)
        NSLog("Did tap cluster")
        return true
      }
      NSLog("Did tap marker")
        self.tfSearch.resignFirstResponder()
        isShowingRooms = true
        if let loc : Value = marker.userData as? Value {
            self.viewModel.getListOfCompanyAt(latitude: loc.latitude ?? "", longitude: loc.longitude ?? "")
            self.showRooms(for: loc.companyID ?? "")
        }
        
//        let mapInsets = UIEdgeInsets(top: 20.0, left: 0.0, bottom: 250, right: 0.0)
//        self.mpView.padding = mapInsets
//        
//        let camera = GMSCameraPosition.camera(withLatitude: marker.position.latitude, longitude: marker.position.longitude, zoom: 13.0)
//        self.mpView.animate(to: camera)
        
        if let loc : Value = marker.userData as? Value, let locPrev : Value = mapView.selectedMarker?.userData as? Value {
            if loc.id == locPrev.id {
                return true
            }
        }
        
        // remove color from currently selected marker
        if let selectedMarker = mapView.selectedMarker {
            let icon = UIImage(named: "pinMap")?.withRenderingMode(.alwaysOriginal)
            let markerView = UIImageView(image: icon)
            selectedMarker.iconView = markerView
            marker.zIndex = 1
        }
        
        // select new marker and make green
        mapView.selectedMarker = marker
        marker.iconView = nil
        let icon = UIImage(named: "pinMapSelected")?.withRenderingMode(.alwaysOriginal)
        let markerView = UIImageView(image: icon)
        marker.iconView = markerView
        marker.zIndex = 10
      return true
    }
//    func mapView(_ mapView: GMSMapView, markerInfoWindow marker: GMSMarker) -> UIView? {
//        // Customize the info window view
//        if let loc : Value = marker.userData as? Value {
//            var widthText = loc.companyName?.widthOfString(usingFont: .SourceSansProMedium(ofSize: 15)) ?? 50
//            if widthText > 200 {
//                widthText = 200
//            }
//            let infoWindow = UIView(frame: CGRect(x: 0, y: 0, width: widthText+20, height: 35))
//            infoWindow.backgroundColor = UIColor.hexStringToUIColor(hexStr: "F8F8F9")
//            infoWindow.layer.cornerRadius = 5
//            infoWindow.layer.masksToBounds = true
//            
//            
//            let titleLabel = UILabel(frame: CGRect(x: 10, y: 7.5, width: widthText, height: 20))
//            titleLabel.textColor = .appRed
//            titleLabel.font = .SourceSansProMedium(ofSize: 15)
//            
//       
//            
//            titleLabel.text = loc.companyName
//            infoWindow.addSubview(titleLabel)
//            
//            return infoWindow
//        } else {
//            return nil
//        }
//        
//        
//    }
    func mapView(_ mapView: GMSMapView, didTapInfoWindowOf marker: GMSMarker) {
        // Handle info window tap
        if let loc : Value = marker.userData as? Value {
//            if let companyObj = loc.company {
//                Router.showCompanyDetail(comp: CompanyCustom(obj: companyObj), navController: self.navigationController)
//            }
            
        }
    }
    
    func mapView(_ mapView: GMSMapView, willMove gesture: Bool) {
        self.tfSearch.resignFirstResponder()
    }
}

extension SearchEscapeRoomVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.viewModel.companyListNameSelected.value.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: CompanyNameCVC.self, for: indexPath)
        let obj = self.viewModel.companyListNameSelected.value[indexPath.item]
        cell.lblName.text = obj.companyName
        if obj.id == self.viewModel.selectedCompanyId {
            cell.lblName.font = UIFont.SourceSansProMedium(ofSize: 20)
            cell.lblName.textColor = .black
        } else {
            cell.lblName.font = UIFont.SourceSansProRegular(ofSize: 16)
            cell.lblName.textColor = .lightGray
        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let obj = self.viewModel.companyListNameSelected.value[indexPath.item]
        showRooms(for: obj.id ?? "")
        self.companyNameCollView.reloadData()
    }
    
}

extension SearchEscapeRoomVC: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        self.allowMapRefocusOnPoints = true
        self.showMarkerOnMap()
        self.tfSearch.resignFirstResponder()
        return true
    }
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if self.viewModel.isLoading.value {
            return false
        }
        self.unselectMarker()
//        if self.segmentVW.selectedSegmentIndex == 0 {
//            self.selectList()
//            self.segmentVW.selectedSegmentIndex = 1
//        }
        return true
    }
    @IBAction func textUpdateInSearch(_ sender: UITextField) {
        self.unselectMarker()
        self.showMarkerOnMap()
        self.loadCards()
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

class CompanyNameCVC: UICollectionViewCell {
    @IBOutlet weak var lblName: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
