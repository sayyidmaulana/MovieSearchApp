//
//  MovieSearchViewModel.swift
//  MovieSearchApp
//
//  Created by sayyid.maulana.yakin on 16/12/24.
//

import Foundation
import Combine

class MovieSearchViewModel: ObservableObject {
    @Published var searchTerm: String = "Old"
    @Published var movies: [Movie] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private var cancellables = Set<AnyCancellable>()
    private let networkService = NetworkService()
    private let debounceDelay = 0.5
    
    init() {
        $searchTerm
            .debounce(for: .seconds(debounceDelay), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] term in
                self?.searchMovies(term: term)
            }
            .store(in: &cancellables)
    }
    
    func searchMovies(term: String) {
        guard !term.isEmpty else {
            movies = []
            return
        }
        isLoading = true
        errorMessage = nil
        
        networkService.fetchMovies(searchTerm: term) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let movies):
                    self?.movies = movies
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
