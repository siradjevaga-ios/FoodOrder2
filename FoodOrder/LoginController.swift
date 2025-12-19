//
//  LoginController.swift
//  FoodOrder
//
//  Created by user on 17.12.25.
//

import UIKit

class LoginController: UIViewController {

    @IBOutlet weak var nameTextField: UITextField!
    
    @IBOutlet weak var emailTextField: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    

   
    @IBAction func loginButtonTapped(_ sender: Any) {
        
        
    }
    
    @IBAction func registerButtonTapped(_ sender: Any) {
        
        let vc = storyboard?.instantiateViewController(identifier: "\(RegisterController.self)") as! RegisterController
        navigationController?.show(vc, sender: nil)
    }
}
