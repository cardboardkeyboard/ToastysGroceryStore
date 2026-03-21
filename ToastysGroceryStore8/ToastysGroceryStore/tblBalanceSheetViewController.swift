//
//  tblBalanceSheetViewController.swift
//  ToastysGroceryStore
//
//  Created by Ben Ilkenhans on 12/5/24.
//

import UIKit
var itemsBalance:[String] = []
class tblBalanceSheetViewController: UIViewController,UITableViewDataSource, UITableViewDelegate {

    @IBAction func btnGoToCheckout(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "checkOut")
        self.present(vc, animated: true, completion: nil)
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        var names = [String]()
        
        var data = [ItemList]()
        
        do{
            data = try context.fetch(ItemList.fetchRequest())
            
            for existingItem in data{
                if(existingItem.username == currentUser && (existingItem.count>0 || existingItem.weight>0)){
                    names.append(existingItem.nameOfItem!)
                }
                
            }
        }catch{}
        let itemsObject = names
        
        if let tempItems = itemsObject as? [String]{
            itemsBalance = tempItems
        }
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return itemsBalance.count
    }
    
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! balanceSheetRowTableViewCell

        do{
            var data = try context.fetch(ItemList.fetchRequest())
            
            for existingItem in data{
                if(existingItem.nameOfItem == itemsBalance[indexPath.row] && currentUser==existingItem.username ){
                    //itemInfo = existingItem
                    cell.name.text =  existingItem.nameOfItem
                    var d = try context.fetch(Item.fetchRequest())
                    for itemFood in d{
                        if(itemFood.itemName==existingItem.nameOfItem){
                            if(itemFood.typeOfPrice){
                                cell.weightOrCount.text = "normal: "
                                cell.txtInputForWorC.text = String(existingItem.count)
                            }else{
                                cell.weightOrCount.text = "per pound: "
                                cell.txtInputForWorC.text = String(existingItem.weight)
                            }
                            cell.cost.text = "cost per item:  "+String(itemFood.price)
                        }
                        
                    }
                    //cell.cost.text = existingItem.
                    
                }
            }
        }catch{}
        //cell.customLabel.text = String(indexPath.row)
                
        /*if(cell.name.text=="Label"){
            return nil
        }else{
            
            
        }*/
        return cell
        
        
    }
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        return
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        return
    }
    
    
    override func viewDidAppear(_ animated: Bool) {
        
        
        var names = [String]()
        
        var data = [ItemList]()
        
        do{
            data = try context.fetch(ItemList.fetchRequest())
            
            for existingItem in data{
                if(existingItem.username == currentUser && (existingItem.count>0 || existingItem.weight>0)){
                    names.append(existingItem.nameOfItem!)
                }
            }
        }catch{}
        let itemsObject = names
        
        if let tempItems = itemsObject as? [String]{
            itemsBalance = tempItems
        }
        
    }
}
