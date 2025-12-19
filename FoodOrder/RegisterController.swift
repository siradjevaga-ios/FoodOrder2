//
//  RegisterController.swift
//  FoodOrder
//
//  Created by user on 17.12.25.
//

import UIKit

class RegisterController: UIViewController {
    
    
    
    
    @IBOutlet weak var nameTextField: UITextField!
    
    @IBOutlet weak var emailTextField: UITextField!
    
    var users = [User]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadDataFromFile()
    }
    
    private func getUrl() -> URL {
        let urls = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        let url = urls[0].appendingPathComponent("User.json")
        return url
        
    }
    
    private func loadDataFromFile() {
        do {
            let data = try Data(contentsOf: getUrl())
            users = try JSONDecoder().decode([User].self, from: data)
        } catch {
            print(error.localizedDescription)
        }
    }
    
    
    
    
    private func getData() {
        do {
            let data = try JSONEncoder().encode(users)
            try data.write(to: getUrl())
        } catch {
            print(error.localizedDescription)
        }
    }
   
   
    
    
    @IBAction func registerButtonTapped(_ sender: Any) {
        guard let name = nameTextField.text, !name.isEmpty,
              let email = emailTextField.text, !email.isEmpty else { return }
        
        let user = User(name: name, email: email)
        users.append(user)
        getData()
    }
    
    
}
    





