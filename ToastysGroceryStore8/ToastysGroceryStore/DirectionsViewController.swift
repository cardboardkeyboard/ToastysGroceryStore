//
//  DirectionsViewController.swift
//  ToastysGroceryStore
//
//  Created by Turing on 12/7/24.
//

import UIKit
import MapKit
import CoreLocation

class DirectionsViewController: UIViewController, CLLocationManagerDelegate, MKMapViewDelegate{

    @IBOutlet weak var txtAddress: UITextField!
    
    @IBOutlet weak var btnOutletGetDirections: UIButton!
    
    @IBOutlet weak var map: MKMapView!
    
    @IBOutlet weak var lblTotalDistance: UILabel!
    
    var locationMananger = CLLocationManager()
    
    @IBAction func btnGetDirections(_ sender: Any) {
        getAddress()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        locationMananger.delegate = self
        locationMananger.desiredAccuracy = kCLLocationAccuracyBest
        locationMananger.requestAlwaysAuthorization()
        locationMananger.requestWhenInUseAuthorization()
        locationMananger.startUpdatingLocation()
        // Do any additional setup after loading the view.
        
        map.delegate = self
    }
    
    func getAddress(){
        let geoCoder = CLGeocoder()
       // print(txtAddress.text!)
        geoCoder.geocodeAddressString(txtAddress.text!){ (placemarks,error)
            in guard let placemarks=placemarks, let location = placemarks.first?.location
            else{
                print("No Location Found")
                return
            }
            print(location)
            self.mapThis(destinationCord: location.coordinate)
        }
    }
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        print(locations)
    }
    func mapThis(destinationCord: CLLocationCoordinate2D){
        //let sourceCordinate = (locationMananger.location?.coordinate)!
        let startCord = CLLocationCoordinate2D(latitude: 30.231760, longitude: -97.758911)
        //let sourcePlaceMark = MKPlacemark(coordinate: sourceCordinate)
        let sourcePlaceMark = MKPlacemark(coordinate: startCord)
        let destPlaceMark = MKPlacemark(coordinate: destinationCord)
        
        let sourceItem = MKMapItem(placemark: sourcePlaceMark)
        let destItem = MKMapItem(placemark: destPlaceMark)
        
        let destinationRequest = MKDirections.Request()
        destinationRequest.source = sourceItem
        destinationRequest.destination = destItem
        destinationRequest.transportType = .automobile
        destinationRequest.requestsAlternateRoutes = true
        
        let directions = MKDirections(request: destinationRequest)
        directions.calculate{ (response, error) in guard let response = response else{
            if let error = error{
                print("Something is wrong")
        }
            return
        }
            let route = response.routes[0]
            self.lblTotalDistance.text = "Total Distance: "+String(format: "%.5f",route.distance*0.000621371)+" miles\nTotal Expected Time: "+String(format: "%.2f",route.expectedTravelTime/60.0)+" mins"
            self.map.addOverlay(route.polyline)
            self.map.setVisibleMapRect(route.polyline.boundingMapRect, animated: true)
        }
        
    }
    func mapView(_ mapView: MKMapView, rendererFor overlay: any MKOverlay) -> MKOverlayRenderer {
        let render = MKPolylineRenderer(overlay: overlay as! MKPolyline)
        render.strokeColor = .brown
        return render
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
