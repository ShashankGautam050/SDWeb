//
//  APIManager.swift
//  SDWeb
//
//  Created by Shashank Gautam on 25/12/25.
//
import Foundation
final class APIManager {
    
    func imageData(isLoading : @escaping(Bool) -> Void, completion : @escaping(Result<[ImageModel],Error>) -> Void){
        isLoading(true)
        guard let url = URL(string: "https://fakestoreapi.com/products") else {
            isLoading(false)
            completion(.failure(URLError(.badURL)))
            return
        }
        
        URLSession.shared.dataTask(with: url){data,response,error in
            isLoading(false)
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let response = response as? HTTPURLResponse,response.statusCode == 200 else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            
            guard let data = data else {
                completion(.failure(URLError(.cannotDecodeContentData)))
                return
            }
            
            do {
                let decodedResponse = try JSONDecoder().decode([ImageModel].self, from: data)
                completion(.success(decodedResponse))
            } catch {
                    completion(.failure(error))
            }
        }.resume()
    }
}
