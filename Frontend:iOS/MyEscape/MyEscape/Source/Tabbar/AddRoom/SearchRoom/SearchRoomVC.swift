//
//  SearchRoomVC.swift
//  MyEscape
//
//  Created by Sandeep Singh on 16/08/24.
//

import UIKit

class SearchRoomVC: UIViewController {
    
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var vwBg: UIView!
    @IBOutlet weak var searchTextField: PaddedTextField!
    @IBOutlet weak var vwLottieLoader: UIView!
    
    private var viewModel: SearchRoomViewModelProtocol!
    private var searchWorkItem: DispatchWorkItem?
    private let queue = DispatchQueue.global(qos: .userInteractive)
    private var arrRoom: [RoomCustom] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        initializeUi()
        bind()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        searchTextField.becomeFirstResponder()
    }
    func setDependancy(viewModel: SearchRoomViewModelProtocol) {
        self.viewModel = viewModel
    }
    private func initializeUi() {
        if #available(iOS 15.0, *) {
            tblView.sectionHeaderTopPadding = 0
        }
        if #available(iOS 11.0, *) {
            tblView.contentInsetAdjustmentBehavior = .never
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }
        searchTextField.setLeftImage(image: UIImage(named: "SearchGray"))
        searchTextField.setRightImage(image: UIImage(named: "cross"))
        vwBg.clipsToBounds = true
        vwBg.layer.cornerRadius = 8
        view.layer.cornerRadius = 8
        view.clipsToBounds = true
        searchTextField.roundedCorner(radius: 0)
        tblView.registerCell(type: SearchRoomTVC.self)
        tblView.delegate = self
        tblView.dataSource = self
        searchTextField.onRightViewAction = { [weak self] in
//            if let parent = self?.parent as? ExperienceListViewController {
//                parent.searchContainerView.isHidden = true
//            }
            self?.willMove(toParent: nil)
            self?.view.removeFromSuperview()
            self?.removeFromParent()
        }
    }
    private func bind() {
        viewModel.isLoading.bind { [weak self] isLoading in
            isLoading ? self?.addLoaderView() : self?.removeLoaderView()
        }
//        viewModel.arr.bind { [weak self] rooms in
//            self?.arrRoom = rooms
//            self?.tblView.isHidden = false
//            self?.tblView.reloadData()
//        }
    }
    
    private func addLoaderView() {
        tblView.isHidden = true
        vwLottieLoader.isHidden = false
//        animateVw?.play()
    }
    private func removeLoaderView() {
        if arrRoom.count > 0 {
            tblView.isHidden = false
        }
        vwLottieLoader.isHidden = true
//        animateVw?.pause()
    }

}
extension SearchRoomVC: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        arrRoom.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueCell(with: SearchRoomTVC.self, for: indexPath)
        let room = arrRoom[indexPath.row]
        cell.setupWith(room: room)
        cell.selectionStyle = .none
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        //viewModel.selectTourAt(index: indexPath.item)
    }
}

extension SearchRoomVC: UITextFieldDelegate{

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        self.searchTextField.resignFirstResponder()
        return true
    }

    @IBAction func textFieldDidChange(_ sender: UITextField) {
        guard let text = sender.text else { return }
        
        searchWorkItem?.cancel()
        guard text.count >= 2 else {
            arrRoom.removeAll()
            tblView.isHidden = true
            return
        }
        searchWorkItem = DispatchWorkItem { [weak self] in
           // self?.viewModel.searchByName(text)
        }
        if let workItem = searchWorkItem {
            queue.asyncAfter(deadline: .now() + 1, execute: workItem)
        }
       
    }
}
