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
        }
        dataTask?.resume()
    }
}
