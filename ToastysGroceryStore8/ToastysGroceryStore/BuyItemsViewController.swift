//
//  BuyItemsViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 12/2/24.
//

import UIKit
import CoreData

var itemsBuy:[String] = []
var currentItem:String = ""
class BuyItemsViewController: UIViewController,UITableViewDataSource, UITableViewDelegate {
        
        @IBOutlet weak var tblItems: UITableView!
        
        override func viewDidLoad() {
            super.viewDidLoad()
            
            
            
            // Do any additional setup after loading the view.
        }
    
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            print(5)
            return itemsBuy.count
        }
        
        
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            
            let cell = UITableViewCell(style: UITableViewCell.CellStyle.default, reuseIdentifier: "Cell")
            
            var content = cell.defaultContentConfiguration()
            
            content.text = itemsBuy [indexPath.row]
            
            cell.contentConfiguration = content
            
            return cell
            
        }
        func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
            return
            
        }
        
        func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        //get the current row
            do{
                var data = try context.fetch(Item.fetchRequest())
                
                for existingItem in data{
                    if(existingItem.itemName == itemsBuy[indexPath.row]){
                        //itemInfo = existingItem
                        currentItem = existingItem.itemName!
                        
                    }
                }
                let mainStoryboard = UIStoryboard(name: "Main", bundle: Bundle.main)
                
                let vc : UIViewController = mainStoryboard.instantiateViewController(withIdentifier: "ViewItem") as UIViewController
                
                self.present(vc,animated: true,completion: nil)
                
                
                
            }catch{
            }
        }
        
        
        override func viewDidAppear(_ animated: Bool) {
            
            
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
                itemsBuy = tempItems
            }
            
            tblItems.reloadData()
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

