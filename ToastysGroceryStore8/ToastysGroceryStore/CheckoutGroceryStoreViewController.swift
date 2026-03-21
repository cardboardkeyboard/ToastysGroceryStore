//
//  CheckoutGroceryStoreViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 12/6/24.
//

import UIKit

class CheckoutGroceryStoreViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        txtvRecipt.text=""
        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnGoBack(_ sender: UIButton) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "tabBarController") as! UITabBarController
        vc.selectedIndex = 2
        self.present(vc, animated: true, completion: nil)
    }
    @IBOutlet weak var txtvRecipt: UITextView!
    
    @IBOutlet weak var txtCardNum: UITextField!
    
    @IBOutlet weak var txtNameOnCard: UITextField!
    
    @IBOutlet weak var txtDate: UITextField!
    
    @IBOutlet weak var txtCVV: UITextField!
    
    @IBAction func btnPayForItems(_ sender: Any) {
        if(itemsBalance.count>0){
            
            
            let alert = UIAlertController(title: "Order created", message: "Click on the Go Back button to create another order or log out", preferredStyle: .alert)
            
            // You can add actions using the following code
            alert.addAction(UIAlertAction(title: NSLocalizedString("Okay", comment: "This closes alert"), style: .default, handler: { _ in
                NSLog("The \"OK\" alert occured.")
            }))
            
            // This part of code inits alert view
            self.present(alert, animated: true, completion: nil)
            txtCardNum.text=""
            txtNameOnCard.text=""
            txtDate.text=""
            txtCVV.text=""
            do{
                var data = try context.fetch(ItemList.fetchRequest())
                
                for e in data{
                    if(e.username==currentUser){
                        context.delete(e)
                    }
                }
            }catch{}
        }
    }
    
    
    
    override func viewDidAppear(_ animated: Bool) {
        txtvRecipt.text=""
        do{
            var data = try context.fetch(ItemList.fetchRequest())
            var d = try context.fetch(Item.fetchRequest())
            var totalCostOfItems:Double = 0
            for existingItem in data{
                if(currentUser==existingItem.username){
                    for e in d{
                        if(existingItem.nameOfItem==e.itemName){
                            
                            if(existingItem.weight>0){
                                
                                var cost:String = existingItem.nameOfItem!+"\n cost per item: "+String(e.price)+"$"
                                
                                var weight:String = " weight: "+String(existingItem.weight)
                                
                                var total:String = " cost of items: "+String(format: "%.2f",existingItem.weight*e.price)+"$"
                                
                                txtvRecipt.text = cost+"\n"+weight+"\n"+total+"\n\n"+txtvRecipt.text
                                
                                totalCostOfItems = (existingItem.weight*e.price) + totalCostOfItems
                            }else if(existingItem.count>0){
                                var cost:String = existingItem.nameOfItem!+"\n cost per item: "+String(e.price)+"$"
                                
                                var count:String = " count: "+String(existingItem.count)
                                
                                var total:String = " cost of items: "+String(Double(existingItem.count)*e.price)+"$"
                                
                                txtvRecipt.text = cost+"\n"+count+"\n"+total+"\n\n"+txtvRecipt.text
                                
                                totalCostOfItems = (Double(existingItem.count)*e.price) + totalCostOfItems
                            }
                        }
                    }
                }
                }
            txtvRecipt.text = txtvRecipt.text+"\ntotal cost of items: "+String(format: "%.2f", totalCostOfItems)+"$\ntotal cost of items with tax: "+String(format: "%.2f", (totalCostOfItems*1.0825))+"$"
            
        }catch{}
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
