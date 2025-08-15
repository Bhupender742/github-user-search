//
//  FavoritesManager.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import Foundation

@MainActor
class FavoritesManager: ObservableObject {
    static let shared = FavoritesManager()
    
    @Published private(set) var favorites: [User] = []
    private let storageKey = "favoriteUsers"
    
    private init() { loadFavorites() }
    
    func toggleFavorite(_ user: User) {
        if let index = favorites.firstIndex(where: { $0.id == user.id }) {
            favorites.remove(at: index)
        } else {
            favorites.append(user)
        }
        saveFavorites()
    }
    
    func isFavorite(_ user: User) -> Bool {
        favorites.contains { $0.id == user.id }
    }
    
    private func saveFavorites() {
        if let data = try? JSONEncoder().encode(favorites) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
    
    private func loadFavorites() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([User].self, from: data) else { return }
        favorites = decoded
    }
}

