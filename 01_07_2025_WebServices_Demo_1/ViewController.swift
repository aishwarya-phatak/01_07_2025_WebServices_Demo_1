//
//  ViewController.swift
//  01_07_2025_WebServices_Demo_1
//
//  Created by Vishal Jagtap on 09/09/25.
//

import UIKit

class ViewController: UIViewController {
    
    var url : URL?
    var urlRequest : URLRequest?
    var urlSession : URLSession?
    var users : [User] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        jsonParsing()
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
        }
        dataTask?.resume()
    }
}
