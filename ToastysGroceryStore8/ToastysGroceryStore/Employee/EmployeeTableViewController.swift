//
//  EmployeeTableViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 11/25/24.
//

import UIKit

import UIKit
import CoreData


var items:[String] = []
var currentName:String!
var itemsEntityHolder = [Item]()

class EmployeeTableViewController: UIViewController,UITableViewDataSource, UITableViewDelegate  {

    
    @IBOutlet weak var tblNames: UITableView!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        var createStarterData:Bool = true
        do{
            var data = try context.fetch(Item.fetchRequest())
        
            for i in data{
                if(i.itemName=="Apple"){
                    createStarterData = false
                }
                }
            }
        catch{}
        if(createStarterData){
            let newItem1 = Item(context: context)
            newItem1.category = "Fruits and Veggies"
            newItem1.itemDescription = "A heathly green vegetable"
            newItem1.itemName = "Spinach"
            newItem1.picture = UIImage(named: "Spinach")?.pngData()
            newItem1.price = 3.89
            //normal
            newItem1.typeOfPrice = true
            
            let newItem2 = Item(context: context)
            newItem2.category = "Fruits and Veggies"
            newItem2.itemDescription = "A yellow fruit"
            newItem2.itemName = "Banana"
            newItem2.picture = UIImage(named: "banana")?.pngData()
            newItem2.price = 1.09
            //normal
            newItem2.typeOfPrice = false
            
            let newItem3 = Item(context: context)
            newItem3.category = "Fruits and Veggies"
            newItem3.itemDescription = "A heathly red fruit"
            newItem3.itemName = "Apple"
            newItem3.picture = UIImage(named: "Apple")?.pngData()
            newItem3.price = 0.99
            //normal
            newItem3.typeOfPrice = true
            
            let newItem4 = Item(context: context)
            newItem4.category = "Meat and Seafood"
            newItem4.itemDescription = "A heathly lean type of meat"
            newItem4.itemName = "Chicken Breast"
            newItem4.picture = UIImage(named: "ChickenBreast")?.pngData()
            newItem4.price = 3.89
            //normal
            newItem4.typeOfPrice = true
            
            let newItem5 = Item(context: context)
            newItem5.category = "Meat and Seafood"
            newItem5.itemDescription = "A lean type of fish"
            newItem5.itemName = "Salmon"
            newItem5.picture = UIImage(named: "Salmon")?.pngData()
            newItem5.price = 3.89
            //normal
            newItem5.typeOfPrice = false
            
            let newItem6 = Item(context: context)
            newItem6.category = "Meat and Seafood"
            newItem6.itemDescription = "A meaty meat from a cow"
            newItem6.itemName = "Ground beef"
            newItem6.picture = UIImage(named: "GroundBeef")?.pngData()
            newItem6.price = 2.89
            //normal
            newItem6.typeOfPrice = true
            
            let newItem7 = Item(context: context)
            newItem7.category = "Bakery and Bread"
            newItem7.itemDescription = "A starchy food made from wheat"
            newItem7.itemName = "bread"
            newItem7.picture = UIImage(named: "bread")?.pngData()
            newItem7.price = 1.99
            //normal
            newItem7.typeOfPrice = true
            
            let newItem8 = Item(context: context)
            newItem8.category = "Dairy and eggs"
            newItem8.itemDescription = "Eggs that are laid by chickens"
            newItem8.itemName = "Eggs"
            newItem8.picture = UIImage(named: "Eggs")?.pngData()
            newItem8.price = 1.79
            //normal
            newItem8.typeOfPrice = true
            
            let newItem9 = Item(context: context)
            newItem9.category = "pantry"
            newItem9.itemDescription = "A snack made from potatoes which be really salty"
            newItem9.itemName = "Potato Chips"
            newItem9.picture = UIImage(named: "PotatoChips")?.pngData()
            newItem9.price = 2.89
            //normal
            newItem9.typeOfPrice = true
            
            let newItem10 = Item(context: context)
            newItem10.category = "frozen foods"
            newItem10.itemDescription = "A cold sweet treat"
            newItem10.itemName = "Icecream"
            newItem10.picture = UIImage(named: "icecream")?.pngData()
            newItem10.price = 1.89
            //normal
            newItem10.typeOfPrice = true
            
            let newItem11 = Item(context: context)
            newItem11.category = "Beverages"
            newItem11.itemDescription = "A fizzling drink"
            newItem11.itemName = "Sparkling Water"
            newItem11.picture = UIImage(named: "sparklingWater")?.pngData()
            newItem11.price = 2.50
            //normal
            newItem11.typeOfPrice = true
            

            appDelegate.saveContext()
        }
        
        
        
        do{
            var data = try context.fetch(Item.fetchRequest())
            
            for existingItem in data{
                itemsEntityHolder.append(existingItem)
                }
            }
        catch{}
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }
    
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
                
                let cell = UITableViewCell(style: UITableViewCell.CellStyle.default, reuseIdentifier: "Cell")
                
                var content = cell.defaultContentConfiguration()
                
            
                content.text = items[indexPath.row]
                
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
                    if(existingItem.itemName == items[indexPath.row]){
                        //itemInfo = existingItem
                        currentName = existingItem.itemName!
                    }
                }
                
                let mainStoryboard = UIStoryboard(name: "Main", bundle: Bundle.main)
                
                let vc : UIViewController = mainStoryboard.instantiateViewController(withIdentifier: "UpdateOrViewEmployee") as UIViewController
            
            self.present(vc,animated: true,completion: nil)
            
        }catch{}
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        
        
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
        
        tblNames.reloadData()
    }
    @IBAction func addItem(_ sender: Any) {
        let mainStoryboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        
        let vc : UIViewController = mainStoryboard.instantiateViewController(withIdentifier: "addItemView") as UIViewController
    
    self.present(vc,animated: true,completion: nil)
    }
    
    @IBAction func btnDeleteItemView(_ sender: Any) {
        let mainStoryboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        
        let vc : UIViewController = mainStoryboard.instantiateViewController(withIdentifier: "deleteItemView") as UIViewController
    
    self.present(vc,animated: true,completion: nil)
    }
    
    @IBAction func btnGoBackToHomeLogIn(_ sender: UIButton) {
        let mainStoryboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        
        let vc : UIViewController = mainStoryboard.instantiateViewController(withIdentifier: "UserLogIn") as UIViewController
    
    self.present(vc,animated: true,completion: nil)
    }
    
    
}
