//
//  UserTableViewCell.swift
//  01_07_2025_WebServices_Demo_1
//
//  Created by Vishal Jagtap on 16/09/25.
//

import UIKit

class UserTableViewCell: UITableViewCell {

    @IBOutlet var userIdLabel: UILabel!
    @IBOutlet var idLabel: UILabel!
    @IBOutlet var titleLabel: UILabel!
    @IBOutlet var completedLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
}
