//
//  ContentView.swift
//  RickAndMorty
//
//  Created by Nihal Tahta on 15.04.2026.
//

import SwiftUI
import Core
import Characters

struct ContentView: View {
    var body: some View {
        TabView{
            CharacterListView().tabItem {
                Label("Characters", systemImage: "person.2.fill")
            }
            Settings().tabItem {
                Label("Settings", systemImage: "gear")
            }
        }
    }
}

#Preview {
    ContentView()
}
