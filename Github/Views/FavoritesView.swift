//
//  FavoritesView.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import SwiftUI

struct FavoritesView: View {
    @ObservedObject var favorites = FavoritesManager.shared
    
    var body: some View {
        List {
            ForEach(favorites.favorites) { user in
                NavigationLink(destination: UserDetailView(user: user)) {
                    HStack {
                        AsyncImage(url: URL(string: user.avatar_url)) { image in
                            image.resizable().scaledToFill()
                        } placeholder: {
                            Color.gray.opacity(0.3)
                        }
                        .frame(width: 40, height: 40)
                        .clipShape(Circle())
                        
                        Text(user.login)
                            .font(.headline)
                            .foregroundColor(Theme.primaryText)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Favorites")
        .background(Theme.background.ignoresSafeArea())
    }
}
