//
//  SearchFilterVC.swift
//  MyEscape
//
//  Created by Kshitij on 19/03/24.
//

import UIKit
import CommonData

class SearchFilterVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    @IBOutlet private weak var btnApply: LoadingButton!
    var searchResponseModel: SearchResponseModel? = nil
    var handlerDismiss: ((SearchResponseModel?) -> Void)?
    var localFilterArray = [filterItem]()
    private var searchWorkItem: DispatchWorkItem?
    private let queue = DispatchQueue.global(qos: .userInteractive)
    var currentAPICount = 0
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var btnReset: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        tableView.contentInset.bottom = 30
        FilterManager.sharedInstance.initializeFilter()
        self.loadCards()
        self.btnApply.indicator = MaterialLoadingIndicator(color: UIColor.white)
        self.designApplyButton()
        self.localizeScreen()
    }
    func localizeScreen() {
        self.lblTitle.text = "Filters"~
        self.btnReset.setTitle("Reset"~, for: .normal)
    }
 
    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    @IBAction func btnApplyPressed(_ sender: UIButton) {
        FilterManager.sharedInstance.applyFilter()
        self.handlerDismiss?(searchResponseModel)
        self.dismiss(animated: true)
    }
    
    @IBAction func btnResetPressed(_ sender: UIButton) {
        FilterManager.sharedInstance.resetFilters()
        self.loadCards()
        self.updateApplyButton()
    }
    
    func updateApplyButton() {
        searchWorkItem?.cancel()
        
       // self.btnApply.hideLoader()
      //  self.designApplyButton()
        self.btnApply.showLoader(userInteraction: false)
        searchWorkItem = DispatchWorkItem { [weak self] in
            self?.getDataForLocation(latitude: String(LocationService.sharedInstance.locationManager?.location?.coordinate.latitude ?? 0.0), longitude: String(LocationService.sharedInstance.locationManager?.location?.coordinate.longitude ?? 0.0))
        }
        if let workItem = searchWorkItem {
            queue.asyncAfter(deadline: .now()+1, execute: workItem)
        }
        
    }
    
    func designApplyButton() {
        if let count = self.searchResponseModel?.odataCount {
            self.btnApply.setTitle("\("Show"~) \(count) \("Results"~)", for: .normal)
        } else {
            self.btnApply.setTitle("\("Show"~) \("Results"~)", for: .normal)
        }
        
    }
    
    func getDataForLocation(latitude: String, longitude: String) {
        
        let apiCount = currentAPICount + 1
        currentAPICount = currentAPICount + 1
        RemoteDataSource.getSearchData(with: SearchRequestModel(skip: FilterManager.sharedInstance.makeSearchStringFromFiltersForNumbers() == "" ? nil : 0, top: FilterManager.sharedInstance.makeSearchStringFromFiltersForNumbers() == "" ? nil : 10000, count: true, orderby: "geo.distance(GPS, geography'POINT(\(latitude) \(longitude))') asc", select: "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes, companyID, address, Description", filter: FilterManager.sharedInstance.makeSearchStringFromFiltersForNumbers()) ) {[weak self] response in
            if apiCount != self?.currentAPICount {
                return
            }
            DispatchQueue.main.async {
                self?.btnApply.hideLoader()
                self?.searchResponseModel = response
                self?.loadCards()
                self?.designApplyButton()
            }
        } failed: {[weak self] err in
            DispatchQueue.main.async {
                self?.btnApply.hideLoader()
            }
            print(err)
        }
    }
    
}

extension SearchFilterVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        //Number of Players
        sections.append(CardTableViewSection(
            SearchHeadingTVC.self,
            item: SearchHeadingTVC.UiModel(title: "Number of Players"~)
        ))
        sections.append(CardTableViewSection(
            FilterStepperTVC.self,
            item: FilterStepperTVC.UiModel(stepperValue: "\(FilterManager.sharedInstance.numberOfPlayers)", minValue: 1, maxValue: 1000, onStepperValueChanged: { val in
                FilterManager.sharedInstance.numberOfPlayers = val
                self.updateApplyButton()
            })
        ))
        
        //Difficulty
        sections.append(CardTableViewSection(
            SearchHeadingTVC.self,
            item: SearchHeadingTVC.UiModel(title: "Difficulty"~)
        ))
        sections.append(CardTableViewSection(
            AddTagTableViewCell.self,
            item: AddTagTableViewCell.UiModel(tags: [Tag(title: "🔒Easy"~, difficulty: DifficultyEnum.Easy, isSelected: FilterManager.sharedInstance.arrSelectedDifficulty.contains(where: { obj in obj == DifficultyEnum.Easy })),
                                                     Tag(title: "🔒🔒Medium"~, difficulty: DifficultyEnum.Medium,  isSelected: FilterManager.sharedInstance.arrSelectedDifficulty.contains(where: { obj in obj == DifficultyEnum.Medium })),
                                                     Tag(title: "🔒🔒🔒Hard"~, difficulty: DifficultyEnum.Hard, isSelected: FilterManager.sharedInstance.arrSelectedDifficulty.contains(where: { obj in obj == DifficultyEnum.Hard })),
                                                     Tag(title: "🔒🔒🔒🔒Expert"~, difficulty: DifficultyEnum.Expert, isSelected: FilterManager.sharedInstance.arrSelectedDifficulty.contains(where: { obj in obj == DifficultyEnum.Expert })),
                                                     Tag(title: "Unrated"~, difficulty: DifficultyEnum.unrated, isSelected: FilterManager.sharedInstance.arrSelectedDifficulty.contains(where: { obj in obj == DifficultyEnum.unrated }))], tagSelected: { arrSelectedTag in
                                                         FilterManager.sharedInstance.arrSelectedDifficulty = arrSelectedTag.compactMap({ diff in
                                                             diff.difficulty
                                                         })
                                                         
                                                         //Call Number API
                                                         self.updateApplyButton()
            })
        ))
        
        //Theme
        sections.append(CardTableViewSection(
            SearchHeadingTVC.self,
            item: SearchHeadingTVC.UiModel(title: "Theme"~)
        ))
        
        let arrTags = FilterManager.sharedInstance.arrTheme.compactMap { theme in
            return Tag(title: theme.theme ?? "", Theme: theme, isSelected: FilterManager.sharedInstance.arrSelectedTheme.contains(where: { obj in obj.id == theme.id }))
        }
        
        sections.append(CardTableViewSection(
            AddTagTableViewCell.self,
            item: AddTagTableViewCell.UiModel(tags: arrTags, tagSelected: { arrTag in
                FilterManager.sharedInstance.arrSelectedTheme = arrTag.compactMap({ tag in
                    tag.Theme
                })
                
                //Call Number API
                self.updateApplyButton()
            })
        ))
        
        //Maximum price
        sections.append(CardTableViewSection(
            SearchHeadingTVC.self,
            item: SearchHeadingTVC.UiModel(title: "Maximum price"~)
        ))
        sections.append(CardTableViewSection(
            FilterSliderTVC.self,
            item: FilterSliderTVC.UiModel(sliderValue: FilterManager.sharedInstance.maxPrice, minValue: "0", maxValue: "150", onSliderValueChanged: { val in
                FilterManager.sharedInstance.maxPrice = Int(val)
                self.updateApplyButton()
            })
        ))
        
        //Minimum Age
        sections.append(CardTableViewSection(
            SearchHeadingTVC.self,
            item: SearchHeadingTVC.UiModel(title: "Minimum Age"~)
        ))
        sections.append(CardTableViewSection(
            FilterStepperTVC.self,
            item: FilterStepperTVC.UiModel(stepperValue: "\(FilterManager.sharedInstance.minimumAge)", minValue: 0, maxValue: 1000, onStepperValueChanged: { val in
                FilterManager.sharedInstance.minimumAge = val
                self.updateApplyButton()
            })
        ))
        
        
//        sections.append(CardTableViewSection(
//            FilterStepperTVC.self,
//            item: FilterStepperTVC.UiModel(stepperValue: "22", minValue: 2, maxValue: 10, onStepperValueChanged: { val in
//                print("")
//            })
//        ))
//        
//        for (i, heading) in localFilterArray.enumerated() {
//            sections.append(CardTableViewSection(
//                SearchHeadingTVC.self,
//                item: SearchHeadingTVC.UiModel(title: heading.heading)
//            ))
//            
//            for (j, item) in heading.items.enumerated() {
//                sections.append(CardTableViewSection(
//                    SearchItemTVC.self,
//                    item: SearchItemTVC.UiModel(title: item.title, isSelected: item.selected, onItemTapped: {
//                        self.localFilterArray[i].items[j].selected = !self.localFilterArray[i].items[j].selected
//                        
//                        self.loadCards()
//                    })
//                ))
//            }
//        }
        
        tableView.reloadCards(for: sections)
    }
}
