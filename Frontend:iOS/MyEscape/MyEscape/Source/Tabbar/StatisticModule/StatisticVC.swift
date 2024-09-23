//
//  StatisticVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import MyEscapeAPI
import ProgressHUD

class StatisticVC: UIViewController {
    @IBOutlet weak var tblView: CardTableView!
    
    @IBOutlet weak var btnStats: UIButton!
    @IBOutlet weak var btnHistorique: UIButton!
    @IBOutlet weak var btnAchievement: UIButton!
    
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
    
    
    private var viewModel: StatisticsViewModelProtocol!//Find a room near you
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setDependency()
        self.bind()
        self.loadCards()
        self.setup()
        // Do any additional setup after loading the view.
        self.viewModel.getStatisticsData()
        self.viewModel.getPlayedHistoryData()
    }
    func bind() {
        viewModel?.isLoading.bind {[weak self]  loading in
            if loading{
                ProgressHUD.animate()
//                self?.btnContinue.showLoader(userInteraction: false)
            }else{
                ProgressHUD.dismiss()
                // self?.loadCards()
            }
        }
        viewModel?.objGameStats.bind {[weak self] objStats in
            self?.loadCards()
        }
        viewModel?.arrItems.bind {[weak self] arr in
            self?.loadCards()
        }
    }
    func setDependency() {
        self.viewModel = StatisticsViewModel.init()
      }
    func setup(){
        self.setSelectedButton(btn: btnStats)
    }
}
extension StatisticVC{
    
    @IBAction func btnStatsTapped(_ sender: UIButton) {
        self.setSelectedButton(btn: btnStats)
    }
    
    @IBAction func btnHistoriqueTapped(_ sender: UIButton) {
        self.setSelectedButton(btn: btnHistorique)

    }
    
    @IBAction func btnAchievementsTapped(_ sender: UIButton) {
        self.setSelectedButton(btn: btnAchievement)
        self.presentAlertWithTitle(message: "Coming Soon", options: "Ok", completion: {_ in
            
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
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 10.0) {
               //call any function
            if let rm = self.viewModel.arrItems?.first {
                self.goToPlayedRoomDetailScreen(room: rm)
            }
            
        }
    }
    
    private func goToPlayedRoomDetailScreen(room : UsersQuery.Data.Users.Item.RoomUser.Item) {
        Router.addEscapeRoom(roomPLayed: room)
    }
}
extension StatisticVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        if self.btnStats.isSelected{
            sections.append(CardTableViewSection(
                GameStatsTVC.self,
                item: GameStatsTVC.UiModel()
            ))
            
            sections.append(CardTableViewSection(
                DisoveryStatsTVC.self,
                item: DisoveryStatsTVC.UiModel()
            ))
            sections.append(CardTableViewSection(
                GamePlayedChartTVC.self,
                item: GamePlayedChartTVC.UiModel()
            ))
        } else if self.btnHistorique.isSelected{
            sections.append(CardTableViewSection(
                HistoryTVC.self,
                item: HistoryTVC.UiModel(isLoss: false)
            ))
            sections.append(CardTableViewSection(
                HistoryTVC.self,
                item: HistoryTVC.UiModel(isLoss: true)
            ))
            sections.append(CardTableViewSection(
                HistoryTVC.self,
                item: HistoryTVC.UiModel(isLoss: false)
            ))
            sections.append(CardTableViewSection(
                HistoryTVC.self,
                item: HistoryTVC.UiModel(isLoss: true)
            ))
        }
       
        tblView.reloadCards(for: sections)
    }
}
