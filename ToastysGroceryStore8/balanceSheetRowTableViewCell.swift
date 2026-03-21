//
//  balanceSheetRowTableViewCell.swift
//  ToastysGroceryStore
//
//  Created by Ben Ilkenhans on 12/5/24.
//

import UIKit

class balanceSheetRowTableViewCell: UITableViewCell {
    
    @IBOutlet weak var name: UILabel!
    
    @IBOutlet weak var cost: UILabel!
    
    @IBOutlet weak var weightOrCount: UILabel!
    
    @IBOutlet weak var txtInputForWorC: UITextField!
    
    
    @IBAction func txtInputUpdateDatabase(_ sender: UITextField) {
        do{
            
            var d = try context.fetch(ItemList.fetchRequest())
            
                for eItem in d{
                    if(name.text == eItem.nameOfItem && eItem.username==currentUser){
                        if(weightOrCount.text=="normal: "){
                            eItem.count = Int16(txtInputForWorC.text!)!
                        }else{
                            eItem.weight = Double(txtInputForWorC.text!)!
                        }
                }
            }
        }catch{}
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
