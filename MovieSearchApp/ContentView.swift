//
//  ContentView.swift
//  MovieSearchApp
//
//  Created by sayyid.maulana.yakin on 16/12/24.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = MovieSearchViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                SearchBar(searchTerm: $viewModel.searchTerm)
                
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .padding()
                } else if let errorMessage = viewModel.errorMessage {
                    Text("Error: \(errorMessage)")
                        .foregroundColor(.red)
                        .padding()
                } else if viewModel.movies.isEmpty {
                    Text("No results found.")
                        .padding()
                } else {
                    List(viewModel.movies) { movie in
                        MovieRowView(movie: movie)
                    }
                }
            }
            .navigationTitle("Movie Search")
        }
    }
}

struct SearchBar: View {
    @Binding var searchTerm: String
    
    var body: some View {
        HStack {
            TextField("Search movies...", text: $searchTerm)
                .padding(8)
                .background(Color(.systemGray))
                .cornerRadius(8)
            
            if !searchTerm.isEmpty {
                Button(action: { searchTerm = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
    }
}

