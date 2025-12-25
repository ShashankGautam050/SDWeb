//
//  SDWebViewModel.swift
//  SDWeb
//
//  Created by Shashank Gautam on 25/12/25.
//
import Foundation
final class SDWebViewModel {
    let apiManager : APIManager
    init(apiManager: APIManager) {
        self.apiManager = apiManager
    }
    func fetchData(isLoading : @escaping(Bool) -> Void, completion: @escaping(Result<[ImageModel], Error>) -> Void) {
        apiManager.imageData(isLoading: isLoading, completion: completion)
    }
}
