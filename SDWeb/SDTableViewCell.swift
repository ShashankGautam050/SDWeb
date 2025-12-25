//
//  SDTableViewCell.swift
//  SDWeb
//
//  Created by Shashank Gautam on 25/12/25.
//

import UIKit

class SDTableViewCell: UITableViewCell {

    
    
    @IBOutlet weak var sdImage: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
