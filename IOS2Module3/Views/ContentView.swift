//
//  ContentView.swift
//  IOS2Module3
//
//  Created by Bartlett Powell on 4/4/26.
//


import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CharacterViewModel()
 
    var body: some View {
        NavigationStack {
            List(viewModel.characters) { character in
                NavigationLink(destination: CharacterDetailView(character: character)) {
                    HStack {
                        AsyncImage(url: URL(string: character.image)) { image in
                            image.resizable()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 60, height: 60)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
 
                        VStack(alignment: .leading) {
                            Text(character.name)
                                .font(.headline)
                            Text(character.status + " - " + character.species)
                                .font(.subheadline)
                                .foregroundStyle(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Rick & Morty")
            .onAppear {
                viewModel.fetchCharacters()
            }
        }
    }
}
 
struct CharacterDetailView: View {
    let character: Character
 
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                AsyncImage(url: URL(string: character.image)) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 200, height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 12))
 
                Text(character.name)
                    .font(.largeTitle)
                    .bold()
 
                VStack(alignment: .leading, spacing: 12) {
                    DetailRow(label: "Status", value: character.status)
                    DetailRow(label: "Species", value: character.species)
                    DetailRow(label: "Gender", value: character.gender)
                    DetailRow(label: "Origin", value: character.origin.name)
                    DetailRow(label: "Location", value: character.location.name)
                }
                .padding()
            }
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
 
struct DetailRow: View {
    let label: String
    let value: String
 
    var body: some View {
        HStack {
            Text(label + ":")
                .bold()
            Spacer()
            Text(value)
                .foregroundStyle(.gray)
        }
    }
}
 
#Preview {
    ContentView()
}
