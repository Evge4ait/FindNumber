//
//  SettingsTableViewController.swift
//  FindNumber
//
//  Created by evg on 7/30/25.
//

import UIKit

class SettingsTableViewController: UITableViewController {

    @IBOutlet weak var timeGameLabel: UILabel!
    @IBOutlet weak var switchTimer: UISwitch!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated:Bool) {
        super.viewWillAppear(animated)
        loadSettings()
    }
    
    @IBAction func changeTimerState(_ sender: UISwitch) {
        Settings.shared.currentSettings.timerState = switchTimer.isOn
    }
    
    func loadSettings() {
        switchTimer.isOn = Settings.shared.currentSettings.timerState
        timeGameLabel.text = "\(Settings.shared.currentSettings.timeForGame) сек"
    }
    
    @IBAction func resetSettings(_ sender: Any) {
        Settings.shared.resetSettings()
        loadSettings()
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        switch segue.identifier {
        case "selectTimeVC":
            if let vc = segue.destination as? SelectTimeViewController {
            vc.data = [30,45,60,90,120]
            }
        default:
            break
        }
    }
}
