//
//  ViewController.swift
//  TestApp
//
//  Created by Zain Ali on 6/17/22.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var collectionView: UICollectionView!
    
    var numStrArray:[String] = [String]()
    
    var numberOfCells = 6
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
//        let array:[Double] = [450000000.0, 1500000.0, 2000.0, 30000.0, 18000000000.0]
//
//        for nbr in array
//        {
//            convertNumber(num: nbr)
//        }
        
//        print("Numbers Arrays: \(numStrArray)")
        
        let circle = Circle(with: CGRect(x: 200, y: 90, width: 200, height: 200), numberOfSegments: 6, ringWidth: 80.0, icons: [UIImage(named: "image")!, UIImage(named: "image")!, UIImage(named: "image")!, UIImage(named: "image")!, UIImage(named: "image")!, UIImage(named: "image")!])
                // Set dataSource and delegate
                circle.dataSource = self
                circle.delegate = self
                
                // Position and customize
                circle.center = view.center
                
                // Create overlay with circle
//                let overlay = CircleOverlayView(with: circle)
                
                // Add to view
                self.view.addSubview(circle)
//                self.view.addSubview(overlay!)
        
        let k = "K"
        let b = "B"
        let m = "M"
        let t = "T"
        
        var kilosArry:[String] = [String]()
        var milliesArry:[String] = [String]()
        var billiesArry:[String] = [String]()
        var trilliesArry:[String] = [String]()
        
        for nbrStr in numStrArray
        {
            if nbrStr.contains(k)
            {
                kilosArry.append(nbrStr)
            }
            else if nbrStr.contains(m)
            {
                milliesArry.append(nbrStr)
            }
            else if nbrStr.contains(b)
            {
                billiesArry.append(nbrStr)
            }
            else if nbrStr.contains(t)
            {
                trilliesArry.append(nbrStr)
            }
        }
        
        numStrArray = []
        numStrArray.append(contentsOf: kilosArry)
        numStrArray.append(contentsOf: milliesArry)
        numStrArray.append(contentsOf: billiesArry)
        numStrArray.append(contentsOf: trilliesArry)
    }

    func convertNumber(num: Double)
    {
        var nbrStr = ""
        
        let kilos:Double = 1000.0
        let millies:Double = 1000000.0
        let billies:Double = 100000000.0
        let trillies:Double = 10000000000.0
        
        if num > trillies
        {
            nbrStr = "\((Double(num)/trillies)) T"
        }
        else if num < trillies && num > billies
        {
            nbrStr = "\((Double(num)/billies)) B"
        }
        else if num < billies && num > millies
        {
            nbrStr = "\((Double(num)/millies)) M"
        }
        else if num < millies && num > kilos
        {
            nbrStr = "\((Double(num)/kilos)) K"
        }
        
        numStrArray.append(nbrStr)
    }
}

extension ViewController: CircleDelegate, CircleDataSource {
    
    func circle(_ circle: Circle, didMoveTo segment: Int, thumb: CircleThumb) {
        print("segment: \(segment)")
    }
    
    func circle(_ circle: Circle, iconForThumbAt row: Int) -> UIImage {
        return UIImage(named: "icon_arrow_up")!
    }
    
}
