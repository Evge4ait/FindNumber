//
//  YellowViewController.swift
//  FindNumber
//
//  Created by evg on 7/26/25.
//

import UIKit

class YellowViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        print ("YellowViewController viewDidLoad")
    /*
     вызывается 1 раз
     */
        
    }
   
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        print("YellowViewController viewWillAppear")
      /*
       вызывается каждый раз при обновление экрана
       */
        
    }
     
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        print("YellowViewController viewDidAppear")
        
        /*
         вызывается когда обновился экран  ф и для обновления анимации
         */
    }
    
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        print("YellowViewController viewWllDisappear")
        
        /*
         вызывается когда экрна еще оторбражется но вот вот будет уже скрыт
         */
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        print("YellowViewController viewDidDisappear")
        
        /*
        экран будет уничтожен из памяти если к нему не ведут никакие ссылки
         */
    }
    
    deinit {
        print ("YellowViewController deinit")
    }
    
        /*
         данный экземпляр будет уничтожен
         */
    
         
    @IBAction func goToBlueController(_ sender: Any) {
        performSegue(withIdentifier: "goToBlue", sender: nil)    }
}
