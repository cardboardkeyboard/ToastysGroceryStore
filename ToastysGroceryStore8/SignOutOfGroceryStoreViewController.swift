//
//  SignOutOfGroceryStoreViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 12/4/24.
//

import UIKit

class SignOutOfGroceryStoreViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnSignOut(_ sender: Any) {
        let mainStoryboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        
        let vc : UIViewController = mainStoryboard.instantiateViewController(withIdentifier: "UserLogIn") as UIViewController
    
    self.present(vc,animated: true,completion: nil)
    }
    override func viewDidAppear(_ animated: Bool) {
        var count:Int = 0

        do{
            var data = try context.fetch(ItemList.fetchRequest())
            for existingItem in data{
                    if(existingItem.username==currentUser && (existingItem.weight>0||existingItem.count>0)){
                                count=count+1
                            }
                        }
                    
                
        }catch{}
        lblCartNumOfItems.text = String(count)
    }
    
    @IBOutlet weak var lblCartNumOfItems: UILabel!
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
