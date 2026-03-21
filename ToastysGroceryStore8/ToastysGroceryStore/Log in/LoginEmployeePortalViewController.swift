//
//  LoginEmployeePortalViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 11/25/24.
//

import UIKit

class LoginEmployeePortalViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBOutlet weak var txtUsername: UITextField!
    
    @IBOutlet weak var txtPassword: UITextField!
    
    @IBAction func btnLogInEmployeePortal(_ sender: UIButton) {
        if((txtUsername.text=="t1300" && txtPassword.text=="123456")||(txtUsername.text=="t1400" && txtPassword.text=="123456")||(txtUsername.text=="t1500" && txtPassword.text=="123456")
        ){
            let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "ViewOfAllGroceryItems")
            
            self.present(vc, animated: true, completion: nil)
        }
    }
    
    
    
    
    @IBAction func btnGoBackToGroceryStoreLogIn(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "UserLogIn")
        
        self.present(vc, animated: true, completion: nil)
    }
    
    
}
