//
//  ItemPageViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 12/4/24.
//

import UIKit

class ItemPageViewController: UIViewController {

    var price:Double = 0
    
    var itemConvertListItem : Item! = nil
    
    @IBOutlet weak var imgItem: UIImageView!
    
    @IBOutlet weak var lblName: UILabel!
    
    @IBOutlet weak var lblDescription: UILabel!
    
    
    @IBOutlet weak var lblPrice: UILabel!
    
    @IBOutlet weak var lblCountOrWeight: UILabel!
    
    @IBOutlet weak var txtInputForCorW: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        do{
            var data = try context.fetch(Item.fetchRequest())
            var d = try context.fetch(ItemList.fetchRequest())
            
            for existingItem in data{
                if(existingItem.itemName == currentItem){
                    itemConvertListItem = existingItem
                    imgItem.image = UIImage(data: existingItem.picture!)
                    lblName.text = existingItem.itemName
                    lblDescription.text = existingItem.itemDescription
                    if(existingItem.typeOfPrice){
                        //normal is true
                        lblCountOrWeight.text = "normal"
                    }else{
                        lblCountOrWeight.text = "per pound"
                    }
                    
                    price = existingItem.price
                    for eItem in d{
                        if(eItem.username==currentUser && eItem.nameOfItem==existingItem.itemName){
                            if(lblCountOrWeight.text=="normal"){
                                txtInputForCorW.text = String(eItem.count)
                                lblPrice.text = "Price: "+String(format: "%.2f", (price*Double(txtInputForCorW.text!)!))+"$"
                            }else{
                                txtInputForCorW.text = String(eItem.weight)
                                lblPrice.text = "Price: "+String(format: "%.2f", (price*Double(txtInputForCorW.text!)!))+"$"
                            }
                        }
                    }
                }
            }
        }catch{}
    }
    
    
    @IBAction func txtChangePriceField(_ sender: Any) {
        print("hello")
    }
    
    @IBAction func txtTest(_ sender: UITextField) {
        if(txtInputForCorW.text==""){
            lblPrice.text = "Price: "+String(format: "%.2f", (price*0))
        }else{
            lblPrice.text = "Price: "+String(format: "%.2f", (price*Double(txtInputForCorW.text!)!))+"$"
        }
    }
    
    @IBAction func btntest(_ sender: Any) {
        var isAlreadyMade=false
        var strAlreadyMade = ""
        
        do{
            var data = try context.fetch(ItemList.fetchRequest())
            var d = try context.fetch(Item.fetchRequest())
            
            
            //for existingItem in data{
                for eItem in data{
                    if(eItem.username==currentUser){
                        print(eItem.nameOfItem!)
                    }
                    if(itemConvertListItem.itemName == eItem.nameOfItem && eItem.username==currentUser){
                        isAlreadyMade=true
                        strAlreadyMade = eItem.nameOfItem!
                        
                        break
                    }
                }
          //  }
        }catch{}
        if(isAlreadyMade){
            do{
                var data = try context.fetch(ItemList.fetchRequest())
                
                
                for existingItem in data{
                    
                        if(existingItem.nameOfItem == strAlreadyMade && existingItem.username==currentUser){
                            if let text = txtInputForCorW.text  {
                                if(lblCountOrWeight.text=="normal"){
                                    if let isIntNil=Int16(txtInputForCorW.text!){
                                        existingItem.count = Int16(txtInputForCorW.text!)!
                                    }
                                    }else if(lblCountOrWeight.text=="per pound"){
                                        if let isIntNil=Double(txtInputForCorW.text!){
                                            existingItem.weight = Double(txtInputForCorW.text!)!
                                        }
                                }
                            }
                            
                                
                            

                    }
                }
            }catch{}
        }else{
            let newItemList = ItemList(context: context)
            newItemList.nameOfItem = itemConvertListItem.itemName
            newItemList.username=currentUser
            if(lblCountOrWeight.text=="normal"){
                if let isIntNil=Int16(txtInputForCorW.text!){
                    newItemList.count = Int16(txtInputForCorW.text!)!
                }
            }else{
                if let isIntNil=Double(txtInputForCorW.text!){
                    newItemList.weight = Double(txtInputForCorW.text!)!
                    }
                
            }
            
        }
        
        appDelegate.saveContext()
        
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "tabBarController")
        self.present(vc, animated: true, completion: nil)
    }
    
}
