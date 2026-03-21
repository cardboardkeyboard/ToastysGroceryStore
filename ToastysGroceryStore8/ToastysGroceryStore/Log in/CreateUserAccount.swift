//
//  CreateUserAccount.swift
//  ToastysGroceryStore
//
//  Created by Turing on 11/21/24.
//

import UIKit

class CreateUserAccount: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBOutlet weak var txtUsername: UITextField!
    
    @IBOutlet weak var txtPassword: UITextField!
    
    @IBAction func btnCreateAccount(_ sender: Any) {
        var isNewUserAndPass = true
        do{
            var data = try context.fetch(UserLoginCredentials.fetchRequest())
            
            for existingItem in data{
                if(existingItem.userUsername == txtUsername.text && existingItem.userPassword == txtPassword.text){
                    isNewUserAndPass = false
                }
            }
        }catch{}
        if(isNewUserAndPass){
            let newUser = UserLoginCredentials(context: context)
            newUser.userUsername = txtUsername.text
            newUser.userPassword = txtPassword.text
            
            appDelegate.saveContext()

            txtUsername.text = ""
            txtPassword.text = ""
        }
    }
    
    
    @IBAction func btnGoBackToLogIn(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "UserLogIn")
        
        self.present(vc, animated: true, completion: nil)
    }
    

}
