//
//  CharacterViewModel.swift
//  IOS2Module3
//
//  Created by Bartlett Powell on 4/4/26.
//


import Foundation
import SwiftUI
import Combine

class CharacterViewModel: ObservableObject {
    @Published var characters: [Character] = []
 
    func fetchCharacters() {
        guard let url = URL(string: "https://rickandmortyapi.com/api/character") else { return }
 
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
 
            if let decoded = try? JSONDecoder().decode(APIResponse.self, from: data) {
                DispatchQueue.main.async {
                    self.characters = decoded.results
                }
            }
        }.resume()
    }
}
 
