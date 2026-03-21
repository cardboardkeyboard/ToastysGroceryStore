//
//  LogInToGroceryStore.swift
//  ToastysGroceryStore
//
//  Created by Turing on 11/21/24.
//

import UIKit

let appDelegate = UIApplication.shared.delegate as! AppDelegate
let context = appDelegate.persistentContainer.viewContext
var currentUser:String = ""


class LogInToGroceryStore: UIViewController {

    @IBOutlet weak var txtUsername: UITextField!
    
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var childView: UIView!
    @IBOutlet var parentView: UIView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        childView.widthAnchor.constraint(equalTo: parentView.widthAnchor, multiplier: 1).isActive = true
    }
    
    @IBAction func logIn(_ sender: UIButton) {
        do{
            var data = try context.fetch(UserLoginCredentials.fetchRequest())
            
            for existingItem in data{
                if(existingItem.userUsername == txtUsername.text && existingItem.userPassword == txtPassword.text){
                    let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
                    let vc = storyboard.instantiateViewController(withIdentifier: "tabBarController")
                    
                    currentUser = existingItem.userUsername!
                    
                    self.present(vc, animated: true, completion: nil)
                }
            }
        }catch{}
    }
    
    
    
    @IBAction func goToEmployeePage(_ sender: UIButton) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "EmployeeLogIn")
        
        self.present(vc, animated: true, completion: nil)
    }
    
    @IBAction func createAccount(_ sender: UIButton) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "createUserAccount")
        
        self.present(vc, animated: true, completion: nil)
    }
    

}
