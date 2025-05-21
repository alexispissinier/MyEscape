//
//  PopUpVC.swift
//  MyEscape
//
//  Created by Kshitij on 26/11/24.
//

import UIKit

class PopUpVC: UIViewController {
    var imgName: String = ""
    var heading: String = ""
    var message: String = ""
    var accept: String = ""
    @IBOutlet weak var imgTop: UIImageView?
    @IBOutlet weak var lblTitle: UILabel?
    @IBOutlet weak var lblMessage: UILabel?
    @IBOutlet weak var btnAccept: UIButton?
    
    var handlerOkDismiss: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.imgTop?.image = UIImage(named: imgName)
        self.lblTitle?.text = heading
        self.lblMessage?.text = message
        self.btnAccept?.setTitle(accept, for: .normal)
    }

    @IBAction func btnCancelPressed(_ sender: Any){
        self.dismiss(animated: true) {
            
        }
    }
    
    @IBAction func btnOkPressed(_ sender: Any) {
        self.dismiss(animated: true) {
            self.handlerOkDismiss?()
        }
    }
}
