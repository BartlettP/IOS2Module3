//
//  CharacterModel.swift
//  IOS2Module3
//
//  Created by Bartlett Powell on 4/4/26.
//

import Foundation
 
struct APIResponse: Codable {
    let results: [Character]
}
 
struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let origin: Origin
    let location: Location
    let image: String
}
 
struct Origin: Codable {
    let name: String
}
 
struct Location: Codable {
    let name: String
}
 
