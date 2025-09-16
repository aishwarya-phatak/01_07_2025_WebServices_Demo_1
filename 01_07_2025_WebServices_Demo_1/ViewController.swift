//
//  ViewController.swift
//  01_07_2025_WebServices_Demo_1
//
//  Created by Vishal Jagtap on 09/09/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet var usersTableView: UITableView!
    
    var url : URL?
    var urlRequest : URLRequest?
    var urlSession : URLSession?
    var users : [User] = []
    var reuseIdentifierForUserTableViewCell = "UserTableViewCell"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initalizeTableViewAndRegister()
        jsonParsing()
    }
    
    func initalizeTableViewAndRegister(){
        usersTableView.dataSource = self
        usersTableView.delegate = self
        
        let uiNib = UINib(nibName: reuseIdentifierForUserTableViewCell, bundle: nil)
        self.usersTableView.register(uiNib, forCellReuseIdentifier: reuseIdentifierForUserTableViewCell)
    }
    
    func jsonParsing(){
        url = URL(string: Constants.url)
        urlRequest = URLRequest(url: url!)
        urlRequest?.httpMethod = "GET"
        
        urlSession = URLSession(configuration: .default)
        
        let dataTask = urlSession?.dataTask(with: urlRequest!) { data, res, err in
            print(data)
            print(res)
            print(err)
            
            let apiResponse = try! JSONSerialization.jsonObject(with: data!) as! [[String : Any]]
            for eachObject in apiResponse{
                let userObject = eachObject as! [String : Any]
                let eachUserId = userObject["userId"] as! Int
                let eachId = userObject["id"] as! Int
                let eachTitle = userObject["title"] as! String
                let eachCompleted = userObject["completed"] as! Bool
                
                self.users.append(User(userId: eachUserId,
                                       id: eachId,
                                       title: eachTitle,
                                       completed: eachCompleted))
                print(self.users)
            }
            
            DispatchQueue.main.async {
                self.usersTableView.reloadData()
            }
        }
        dataTask?.resume()
    }
}

extension ViewController : UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let userTableViewCell = self.usersTableView.dequeueReusableCell(withIdentifier: reuseIdentifierForUserTableViewCell, for: indexPath) as! UserTableViewCell
        
        userTableViewCell.userIdLabel.text = "\(self.users[indexPath.row].id)"
        userTableViewCell.idLabel.text = "\(self.users[indexPath.row].id)"
        userTableViewCell.titleLabel.text = self.users[indexPath.row].title
        userTableViewCell.completedLabel.text = "\(self.users[indexPath.row].completed)"
        
        return userTableViewCell
    }
}

extension ViewController : UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 130.0
    }
}
