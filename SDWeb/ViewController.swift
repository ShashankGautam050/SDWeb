//
//  ViewController.swift
//  SDWeb
//
//  Created by Shashank Gautam on 25/12/25.
//

import UIKit
import SDWebImage

class ViewController: UIViewController {

    @IBOutlet weak var imageTabelView: UITableView!
    let viewModel: SDWebViewModel
    let apiManager: APIManager
    init(viewModel: SDWebViewModel, apiManager: APIManager) {
        self.apiManager = apiManager
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        // Provide default instances when initialized from storyboard/nib
        self.apiManager = APIManager()
        self.viewModel = SDWebViewModel(apiManager: self.apiManager)
        super.init(coder: coder)
    }
    var images : [ImageModel] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        imageTabelView.delegate = self
        imageTabelView.dataSource = self
        fetchResponse()
        // Do any additional setup after loading the view.
    }
func fetchResponse(){
    viewModel.fetchData(isLoading: { loading in
        loading ? print("Loading") : print("Not Loading")
    }, completion: { response in
        switch response {
        case .success(let data):
            DispatchQueue.main.async {
                print("Images count:", data.count)
                           self.images = data
                           self.imageTabelView.reloadData()
                       }
        case .failure(let error):
            print(error)
        }
    })
    }

}
extension ViewController : UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        images.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "sdcell", for: indexPath) as! SDTableViewCell
        
        let imageUrl = URL(string: images[indexPath.row].image)
        cell.sdImage.sd_imageIndicator = SDWebImageActivityIndicator.gray
        cell.sdImage.sd_setImage(with: imageUrl)
        
        return cell
    }

    
    
}

