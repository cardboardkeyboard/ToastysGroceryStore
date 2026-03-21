//
//  EmployeeAddItemViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 11/25/24.
//

import UIKit
import PhotosUI
import CoreData

class EmployeeAddItemViewController: UIViewController,UIImagePickerControllerDelegate, UINavigationControllerDelegate, PHPickerViewControllerDelegate {
    let dataSourceCategory = ["Fruits and Veggies", "Meat and Seafood", "Bakery and Bread", "Dairy and eggs", "pantry", "frozen foods", "Beverages"]
    
    let dataSourceTypePrice = ["normal", "per pound"]
    
    var category:String = "Fruits and Veggies"
    var typePrice:String = "normal"
    
    @IBOutlet weak var btnCategory: UIButton!
    
    @IBOutlet weak var btnTypePrice: UIButton!
    
    @IBOutlet weak var imgItem: UIImageView!
    
    @IBOutlet weak var txtvItemName: UITextView!
    
    @IBOutlet weak var txtvDescription: UITextView!
    
    @IBOutlet weak var txtPrice: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        

            let actionClosureCategory = { (action: UIAction) in
                print(action.title)
                self.category = action.title
            }

            var menuChildrenCategory: [UIMenuElement] = []
            for item in dataSourceCategory {
                menuChildrenCategory.append(UIAction(title: item, handler: actionClosureCategory))
            }
            
            btnCategory.menu = UIMenu(options: .displayInline, children: menuChildrenCategory)
            
            btnCategory.showsMenuAsPrimaryAction = true
            btnCategory.changesSelectionAsPrimaryAction = true
            
        let actionClosureTypePrice = { (action: UIAction) in
            print(action.title)
            self.typePrice = action.title
        }

        var menuChildrenTypePrice: [UIMenuElement] = []
        for item in dataSourceTypePrice {
            menuChildrenTypePrice.append(UIAction(title: item, handler: actionClosureTypePrice))
        }
        
        btnTypePrice.menu = UIMenu(options: .displayInline, children: menuChildrenTypePrice)
        
        btnTypePrice.showsMenuAsPrimaryAction = true
        btnTypePrice.changesSelectionAsPrimaryAction = true
            
    }
    
    
    
    @IBAction func btnGoBackToTable(_ sender: UIButton) {
        
        let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "ViewOfAllGroceryItems")
        
        self.present(vc, animated: true, completion: nil)
    }
    
    
    @IBAction func btnAddItem(_ sender: UIButton) {
        let newItem = Item(context: context)
        newItem.category = category
        newItem.itemDescription = txtvDescription.text
        newItem.itemName = txtvItemName.text
        newItem.picture = imgItem.image?.pngData()
        if let price = Double(txtPrice.text!){
            newItem.price = price
        }else{
            print("cant be converted"+txtPrice.text!)
        }
        if(typePrice=="normal"){
            newItem.typeOfPrice = true
        }else{
            newItem.typeOfPrice = false
        }
        
        itemsEntityHolder.append(newItem)
        

        appDelegate.saveContext()
    }
    
    
    @IBAction func btnTakePicture(_ sender: UIButton) {
        
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = self
        
        //check if camera is available
        /*if  UIImagePickerController.isSourceTypeAvailable(.camera){
         imagePicker.sourceType = .camera
         
         if UIImagePickerController.isCameraDeviceAvailable(.front){
         
         imagePicker.cameraDevice = .front
         }else{
         imagePicker.cameraDevice = .rear
         }
         self.present(imagePicker,animated: true, completion: nil)
         }//end of camera if available
         */
        //if camera is not available then use  photoalbum
        if true{
            var configuration = PHPickerConfiguration()
            configuration.filter = .images
            configuration.selectionLimit = 1
            
            
            let pickerViewController = PHPickerViewController(configuration: configuration)
            
            pickerViewController.delegate = self
            
            present(pickerViewController,animated: true,completion: nil)
        }
    }
    
    
    //this func is called automatically when an image is picked from camera
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        imgItem.image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage
        
        self.dismiss(animated: true,completion: nil)
    }
    
    //this func is called automatically when an image is picked from photoalbum
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true,completion: nil)
        if let itemProvider = results.first?.itemProvider{
            if itemProvider.canLoadObject(ofClass: UIImage.self){
                itemProvider.loadObject(ofClass: UIImage.self){ image ,
                    error in
                    if let error{
                        print(error)
                    }
                    
                    if let selectedImage = image as? UIImage{
                        DispatchQueue.main.sync{
                            self.imgItem.image = selectedImage
                        }
                    }
                }
            }
            
        }
    }
    
    
    
}

