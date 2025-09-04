//
//  StatisticVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import MyEscapeAPI
import ProgressHUD
import Floaty

class StatisticVC: UIViewController {
    @IBOutlet weak var tblView: CardTableView!
    
    @IBOutlet weak var btnStats: UIButton!
    @IBOutlet weak var btnHistorique: UIButton!
    @IBOutlet weak var btnAchievement: UIButton!
    @IBOutlet weak var topView: UIView!
    
    @IBOutlet weak var lblNbGameHeader: UILabel!
    @IBOutlet weak var lblNbWinHeader: UILabel!
    @IBOutlet weak var lblNbLossHeader: UILabel!
    
    @IBOutlet weak var lblBestTimeHeader: UILabel!
    @IBOutlet weak var lblLastGameHeader: UILabel!
    
    @IBOutlet weak var lblNbGame: UILabel!
    @IBOutlet weak var lblNbWin: UILabel!
    @IBOutlet weak var lblNbLoss: UILabel!
    @IBOutlet weak var lblBestTime: UILabel!
    @IBOutlet weak var lblLastGame: UILabel!
    @IBOutlet weak var vwProgress: MKMagneticProgress!
    var sort = OrderBy.desc
    private var viewModel: StatisticsViewModelProtocol!//Find a room near you
    let floaty = Floaty()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setDependency()
        self.bind()
        self.loadCards()
        self.setup()
        self.setupHeader()
        
    }
    override func viewWillAppear(_ animated: Bool) {
        floaty.buttonColor = UIColor.white
        floaty.buttonImage = UIImage.init(named: "sort")
        floaty.items.removeAll()
        floaty.addItem("", icon: UIImage(named: "sort_desc"), handler: { item in
            self.sort = OrderBy.desc
            self.viewModel.getPlayedHistoryData(sort: self.sort)
        })
        floaty.addItem("", icon: UIImage(named: "sort_asc"), handler: { item in
            self.sort = OrderBy.asc
            self.viewModel.getPlayedHistoryData(sort: self.sort)
        })
        self.viewModel.getStatisticsData()
        self.viewModel.getPlayedHistoryData(sort: sort)
        //        refreshControl = UIRefreshControl()
        //        refreshControl.attributedTitle = NSAttributedString(string: "pullRefresh"~)
        //        refreshControl.addTarget(self, action: #selector(refresh), for: .valueChanged)
        //        tblView.addSubview(refreshControl)
    }
    
    @objc func refresh(_ sender: Any) {
        self.viewModel.getStatisticsData()
        self.viewModel.getPlayedHistoryData(sort: sort)
    }
    func bind() {
        viewModel?.isLoading.bind {[weak self]  loading in
            if loading{
                self?.topView.showSkeletonView(configurations: [
                    .skeleton(frame: .init(x: 0, y: 0, width: Int(self?.topView.frame.width ?? 1.0), height: Int(self?.topView.frame.height ?? 1.0)), cornerRadius: 4)])
                
                self?.tblView.showSkeletonView(configurations: [
                    .skeleton(frame: .init(x: 0, y: 0, width: Int(self?.tblView.frame.width ?? 1.0), height: Int(self?.tblView.frame.height ?? 1.0)), cornerRadius: 4)])
                ProgressHUD.animate()
                
                //                self?.btnContinue.showLoader(userInteraction: false)
            }else{
                self?.topView.hideSkeletonView()
                self?.tblView.hideSkeletonView()
                ProgressHUD.dismiss()
                // self?.loadCards()
            }
        }
        viewModel?.objGameStats.bind {[weak self] objStats in
            self?.setupHeader()
            self?.loadCards()
        }
        viewModel?.arrItems.bind {[weak self] arr in
            self?.loadCards()
        }
    }
    private func setDependency() {
        self.viewModel = StatisticsViewModel.init()
    }
    private func setup(){
        self.setSelectedButton(btn: btnStats)
    }
    private func setupHeader(){
        self.lblNbGame.text = "\(self.viewModel.objGameStats.value?.KPIs?.nbGame ?? 0)"
        self.lblNbWin.text =  "\(self.viewModel.objGameStats.value?.KPIs?.nbGameWin ?? 0)"
        self.lblNbLoss.text = "\(self.viewModel.objGameStats.value?.KPIs?.nbGameLost ?? 0)"
        self.lblBestTime.text = "\(self.viewModel.objGameStats.value?.KPIs?.bestTime ?? 0)"
        self.lblLastGame.text = convertDateFormat(from: self.viewModel.objGameStats.value?.KPIs?.lastGameDate)
        
        self.lblNbWinHeader.text = "victories"~
        self.lblNbGameHeader.text = "games_played"~
        self.lblNbLossHeader.text = "losses"~
        self.lblBestTimeHeader.text = "best_time"~
        self.lblLastGameHeader.text = "last_game"~
        vwProgress.setProgress(progress: (Double(self.viewModel.objGameStats.value?.KPIs?.sucessRate ?? 0)/100.0))
        vwProgress.title = "success_rate"~
        self.btnHistorique.setTitle("history"~)
        self.btnAchievement.setTitle("Achievement"~, for: .normal)
    }
}
extension StatisticVC{
    
    @IBAction func btnStatsTapped(_ sender: UIButton) {
        hideFloaty()
        self.setSelectedButton(btn: btnStats)
    }
    
    @IBAction func btnHistoriqueTapped(_ sender: UIButton) {
        showFloaty()
        self.setSelectedButton(btn: btnHistorique)
        
    }
    private func showFloaty(){
        self.view.addSubview(floaty)
    }
    private func hideFloaty(){
        floaty.removeFromSuperview()
    }
    @IBAction func btnAchievementsTapped(_ sender: UIButton) {
        hideFloaty()
        self.setSelectedButton(btn: btnAchievement)
        self.presentAlertWithTitle(title:"feature_coming_soon_title"~ ,message: "feature_coming_soon_message"~, options: "Ok", completion: {_ in
            
        })
    }
    
    private func setSelectedButton(btn: UIButton){
        switch btn {
        case self.btnStats:
            self.btnStats.isSelected = true
            self.btnHistorique.isSelected = false
            self.btnAchievement.isSelected = false
            
            self.btnStats.backgroundColor = .white
            self.btnStats.setTitleColor(.black, for: .normal)
            self.btnHistorique.backgroundColor = .clear
            self.btnHistorique.setTitleColor(.white, for: .normal)
            self.btnAchievement.backgroundColor = .clear
            self.btnAchievement.setTitleColor(.white, for: .normal)
        case self.btnHistorique:
            self.btnHistorique.isSelected = true
            self.btnStats.isSelected = false
            self.btnAchievement.isSelected = false
            
            self.btnHistorique.backgroundColor = .white
            self.btnHistorique.setTitleColor(.black, for: .normal)
            self.btnStats.backgroundColor = .clear
            self.btnStats.setTitleColor(.white, for: .normal)
            self.btnAchievement.backgroundColor = .clear
            self.btnAchievement.setTitleColor(.white, for: .normal)
        default:
            print("unknown btn")
        }
        self.loadCards()
        
        
    }
    
    private func goToPlayedRoomDetailScreen(room : UsersQuery.Data.Users.Item.RoomUser.Item) {
        Router.addEscapeRoom(roomPlayed: room)
    }
}
extension StatisticVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        if self.btnStats.isSelected{
            sections.append(CardTableViewSection(
                GameStatsTVC.self,
                item: GameStatsTVC.UiModel(totalTime: "\(self.viewModel.objGameStats.value?.KPIs?.totalTime ?? 0)", favTheme: self.viewModel.objGameStats.value?.KPIs?.favoriteTheme ?? "n/a", winSeries: "\(self.viewModel.objGameStats.value?.KPIs?.winSerie ?? 0)", currentWinSeries: "\(self.viewModel.objGameStats.value?.KPIs?.currentWInSerie ?? 0)", nbTeammate: "\(self.viewModel.objGameStats.value?.KPIs?.nbTeammate ?? 0)", difficulty: "\(self.viewModel.objGameStats.value?.KPIs?.difficulty ?? "")")
            ))
            
            sections.append(CardTableViewSection(
                DisoveryStatsTVC.self,
                item: DisoveryStatsTVC.UiModel(nbCompany: "\(self.viewModel.objGameStats.value?.KPIs?.nbCompany ?? 0)", territoryRate: "\(self.viewModel.objGameStats.value?.KPIs?.territoryRate ?? 0)", nbDept: "\(self.viewModel.objGameStats.value?.KPIs?.nbDepartment ?? 0)", nbCity: "\(self.viewModel.objGameStats.value?.KPIs?.city ?? 0)")
            ))
            sections.append(CardTableViewSection(
                GamePlayedChartTVC.self,
                item: GamePlayedChartTVC.UiModel(arrOfRoomByDate: self.viewModel.objGameStats.value?.GraphByDate)
            ))
            sections.append(CardTableViewSection(
                GameDifficultyTVC.self,
                item: GameDifficultyTVC.UiModel(arrDiff: self.viewModel.objGameStats.value?.GraphByDifficulty, totalGames: Double(self.viewModel.objGameStats.value?.KPIs?.nbGame ?? 1))
            ))
        } else if self.btnHistorique.isSelected{
            if let arrVal = self.viewModel.arrItems.value, arrVal.count > 0{
                for obj in arrVal{
                    sections.append(CardTableViewSection(
                        HistoryTVC.self,
                        item: HistoryTVC.UiModel(isLoss: (obj.gameResult == "WIN") ? false : true, companyName: obj.room.company?.companyName ?? "", gameName: obj.room.roomName ?? "", gameDate: obj.gameDate ?? "", address: obj.room.location?.address ?? "", historyTapped: {
                            self.goToPlayedRoomDetailScreen(room: obj)
                        })
                    ))
                }
            }
        }
        tblView.reloadCards(for: sections)
    }
    
    func convertDateFormat(from inputDate: String?) -> String {
        // Check if the input is nil, empty, or has a length of 0
        guard let inputDate = inputDate, !inputDate.isEmpty else {
            return "n/a" // Return "n/a" for invalid input
        }
        
        // Define the input and output date formats
        let inputDateFormat = "yyyy-MM-dd"
        let outputDateFormat = "dd/MM/yyyy"
        
        // Create a DateFormatter for parsing the input string
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = inputDateFormat
        dateFormatter.locale = Locale(identifier: "en_US_POSIX") // Use a consistent locale
        
        // Convert the input string to a Date object
        guard let date = dateFormatter.date(from: inputDate) else {
            return "n/a" // Return "n/a" if the string cannot be parsed
        }
        
        // Set the output format and convert the Date object back to a string
        dateFormatter.dateFormat = outputDateFormat
        let formattedDate = dateFormatter.string(from: date)
        
        return formattedDate
    }
}
