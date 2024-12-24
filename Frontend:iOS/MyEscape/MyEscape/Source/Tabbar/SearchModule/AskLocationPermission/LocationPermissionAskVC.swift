//
//  LocationPermissionAskVC.swift
//  MyEscape
//
//  Created by Kshitij on 16/01/24.
//

import UIKit
import CoreLocation

class LocationPermissionAskVC: UIViewController {
    @IBOutlet weak var lbltitle: UITextField!
    @IBOutlet weak var lblsubTitle: UITextField!
    
    var handlerDismiss: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.lbltitle.text = "Activate your location"~
        self.lblsubTitle.text = "Please allow your location to be used to display nearby escapes on the map."~
    }

    @IBAction func btnOkPressed(_ sender: Any) {
        LocationService.sharedInstance.delegate = self
        LocationService.sharedInstance.askForPermission()
        
        
    }
}

extension LocationPermissionAskVC: LocationServiceDelegate {
    func tracingLocation(currentLocation: CLLocation) {
        
    }
    
    func tracingLocationDidFailWithError(error: NSError) {
        
    }
    
    func updateLocationAuthorizationStatus(status: CLAuthorizationStatus) {
        self.handlerDismiss?()
        self.dismiss(animated: true) {
            
        }
    }
    
    
}
