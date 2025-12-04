//
//  BlueViewController.swift
//  FindNumber
//
//  Created by evg on 7/27/25.
//

import UIKit

class BlueViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

     
    }
    
    @IBAction func goToGreenController(_ sender: Any) {
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "greenVC")
        vc.title = "Голубой"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
