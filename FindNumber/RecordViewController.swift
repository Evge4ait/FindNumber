//
//  RecordViewController.swift
//  FindNumber
//
//  Created by evg on 8/2/25.
//

import UIKit

class RecordViewController: UIViewController {

    @IBOutlet weak var recordLable: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let record = UserDefaults.standard.integer(
            forKey: KeysUserDefaults.recordGame
        )
        if record != 0 {
            recordLable.text = "Ваш рекорд: \(record)"
        } else {
            recordLable.text = "Рекорд не установлен"
        }
    }
    
    @IBAction func CloseVC(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }


}
