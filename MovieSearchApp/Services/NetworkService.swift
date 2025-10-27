//
//  NetworkService.swift
//  MovieSearchApp
//
//  Created by sayyid.maulana.yakin on 16/12/24.
//

import Foundation

class NetworkService {
    private let apiKey = "656e3517"
    private let baseURL = "http://www.omdbapi.com/"
    
    func fetchMovies(searchTerm: String, completion: @escaping (Result<[Movie], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)?s=\(searchTerm)&apikey=\(apiKey)") else {
            completion(.failure(NetworkError.invalidURL))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else {
                completion(.failure(NetworkError.noData))
                return
            }
            do {
                let searchResult = try JSONDecoder().decode(SearchResult.self, from: data)
                completion(.success(searchResult.search))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    enum NetworkError: Error {
        case invalidURL
        case noData
    }
}

