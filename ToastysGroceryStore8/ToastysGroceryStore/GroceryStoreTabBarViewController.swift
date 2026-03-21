//
//  GroceryStoreTabBarViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 12/6/24.
//

import UIKit
//var instanceOfTabBar:GroceryStoreTabBarViewController = GroceryStoreTabBarViewController()
class GroceryStoreTabBarViewController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
 //       instanceOfTabBar = self
        
    }
    public func changeSelectedIndex(num: Int){
        self.selectedIndex = num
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
