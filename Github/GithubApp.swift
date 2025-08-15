//
//  GithubApp.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import SwiftUI
import SwiftData

@main
struct GithubApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                NavigationView {
                    SearchView()
                }
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
                
                NavigationView {
                    FavoritesView()
                }
                .tabItem {
                    Label("Favorites", systemImage: "star.fill")
                }
            }
            .accentColor(Theme.accent)
            .modelContainer(for: [CachedRepository.self])
        }
    }
}
