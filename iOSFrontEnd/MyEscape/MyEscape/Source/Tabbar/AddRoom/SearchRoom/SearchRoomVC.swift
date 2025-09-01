//
//  SearchRoomVC.swift
//  MyEscape
//
//  Created by Sandeep Singh on 16/08/24.
//

import UIKit
import CommonData

class SearchRoomVC: UIViewController {
    
    var handlerDismiss: ((Value?) -> Void)?
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var searchTextField: PaddedTextField!
    @IBOutlet weak var animateVw: UIActivityIndicatorView!
    
    private var viewModel: SearchRoomViewModel!
    private var searchWorkItem: DispatchWorkItem?
    private let queue = DispatchQueue.global(qos: .userInteractive)
    private var arrRoom: [Value] = []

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
    func setDependency(viewModel: SearchRoomViewModel) {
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
        searchTextField.placeholder = "Search by name"~
//        searchTextField.setRightImage(image: UIImage(named: "searchIcon"))
        view.layer.cornerRadius = 8
        view.clipsToBounds = true
        tblView.registerCell(type: SearchRoomTVC.self)
        tblView.delegate = self
        tblView.dataSource = self
        searchTextField.bgColor = .lightGray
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
        viewModel.locationList.bind { [weak self] rooms in
            self?.arrRoom = rooms
            self?.tblView.isHidden = false
            self?.tblView.reloadData()
        }
    }
    
    private func addLoaderView() {
        tblView.isHidden = true
        animateVw?.startAnimating()
        animateVw.isHidden = false
    }
    private func removeLoaderView() {
        if arrRoom.count > 0 {
            tblView.isHidden = false
        }
        animateVw?.stopAnimating()
        animateVw.isHidden = true
    }
    
    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.dismiss(animated: true) {
            
        }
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
        self.handlerDismiss?(arrRoom[indexPath.row])
        self.dismiss(animated: true)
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
        self.viewModel.isLoading.update(with: true)
        searchWorkItem = DispatchWorkItem { [weak self] in
            self?.viewModel.searchByName(str: text)
        }
        if let workItem = searchWorkItem {
            queue.asyncAfter(deadline: .now() + 1, execute: workItem)
        }
       
    }
}
