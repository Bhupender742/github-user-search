//
//  UserDetailView.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import SwiftUI
import SwiftData

struct UserDetailView: View {
    let user: User
    @Environment(\.modelContext) private var modelContext
    @StateObject private var repoViewModel = UserDetailViewModel()
    @ObservedObject private var favorites = FavoritesManager.shared
    
    var body: some View {
        VStack {
            VStack(spacing: 10) {
                AsyncImage(url: URL(string: user.avatar_url)) { img in
                    img.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 100, height: 100)
                .clipShape(Circle())
                
                HStack {
                    Text(user.login).font(.title).bold()
                    Button {
                        favorites.toggleFavorite(user)
                    } label: {
                        Image(systemName: favorites.isFavorite(user) ? "star.fill" : "star")
                            .foregroundColor(.yellow)
                    }
                }
                
                if let bio = user.bio {
                    Text(bio)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                HStack {
                    Text("Followers: \(user.followers ?? 0)")
                    Text("Following: \(user.following ?? 0)")
                }.font(.subheadline)
                
                if let joined = user.created_at {
                    Text("Joined: \(joined.formatted(date: .abbreviated, time: .omitted))")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
            
            Divider()
            
            List {
                ForEach(repoViewModel.repositories) { repo in
                    VStack(alignment: .leading) {
                        Text(repo.name)
                            .font(.headline)
                            .foregroundColor(Theme.primaryText)
                        Text(repo.description ?? "No description")
                            .font(.subheadline)
                            .foregroundColor(Theme.secondaryText)
                        HStack {
                            Text("⭐️ \(repo.stargazers_count)")
                            Text("🍴 \(repo.forks_count)")
                        }
                        .font(.footnote)
                        .foregroundColor(.secondary)
                    }
                    .onAppear {
                        if repo == repoViewModel.repositories.last {
                            Task { await repoViewModel.fetchMoreRepositories() }
                        }
                    }
                }
                
                if repoViewModel.isLoading {
                    HStack { Spacer(); ProgressView(); Spacer() }
                }

                if !repoViewModel.isLoading && repoViewModel.repositories.isEmpty {
                    Text("No repositories found.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .listStyle(.insetGrouped)
            .refreshable {
                await repoViewModel.loadInitialRepositories(for: user.login)
            }
            .task {
                await repoViewModel.loadInitialRepositories(for: user.login)
            }
        }
        .onAppear {
            repoViewModel.updateModelContext(modelContext)
        }
        .background(Theme.background.ignoresSafeArea())
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .environment(\.modelContext, modelContext) // pass context to ViewModel
    }
}
