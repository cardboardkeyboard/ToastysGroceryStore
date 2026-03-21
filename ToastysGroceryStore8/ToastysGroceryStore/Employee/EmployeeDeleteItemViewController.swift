//
//  EmployeeDeleteItemViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 11/25/24.
//

import UIKit

class EmployeeDeleteItemViewController: UIViewController {

    @IBOutlet weak var txtvItemName: UITextView!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func deleteItem(_ sender: UIButton) {
       var count = 0
        for i in itemsEntityHolder{
            print(i.itemName!)
            if(i.itemName==txtvItemName.text){
                
                context.delete(i)
                //items.remove(at: count)
                var names = [String]()
                
                var data = [Item]()

                do{
                    data = try context.fetch(Item.fetchRequest())
                    
                    for existingItem in data{
                        
                            names.append(existingItem.itemName!)
                        
                    }
                }catch{}
                let itemsObject = names
                        
                        if let tempItems = itemsObject as? [String]{
                            items = tempItems
                        }
                do{
                    var data = try context.fetch(ItemList.fetchRequest())
                    for existingItem in data{
                        if(existingItem.nameOfItem==i.itemName){
                            context.delete(existingItem)
                        }
                                 
                                }
                            
                        
                }catch{}
            }
            count+=1
        }
        
        appDelegate.saveContext()
    }
    
    @IBAction func btnGoBackToEmployeeTableView(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "ViewOfAllGroceryItems")
        
        self.present(vc, animated: true, completion: nil)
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
