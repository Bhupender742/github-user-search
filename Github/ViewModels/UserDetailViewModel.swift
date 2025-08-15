//
//  UserDetailViewModel.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import Foundation
import SwiftData

@MainActor
class UserDetailViewModel: ObservableObject {
    @Published var repositories: [Repository] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let service: GitHubServiceProtocol
    private var currentPage = 1
    private var hasMore = true
    private var username = ""
    
    private var modelContext: ModelContext?
    
    init(service: GitHubServiceProtocol = GitHubService()) {
        self.service = service
    }
    
    func loadInitialRepositories(for username: String) async {
        self.username = username
        currentPage = 1
        hasMore = true
        repositories.removeAll()
        await fetchMoreRepositories()
    }

    func updateModelContext(_ modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func fetchMoreRepositories() async {
        guard !isLoading, hasMore else { return }
        isLoading = true
        defer { isLoading = false }
        
        do {
            let newRepos = try await service.fetchRepositories(username: username, page: currentPage, perPage: 20)
            if newRepos.isEmpty {
                hasMore = false
            } else {
                repositories.append(contentsOf: newRepos)
                currentPage += 1
                await saveRepositoriesToCache(newRepos)
            }
        } catch {
            let cached = await fetchRepositoriesFromCache(for: username)
            if !cached.isEmpty {
                repositories = cached
            } else {
                errorMessage = "Failed to load repositories."
            }
        }
    }
    
    private func saveRepositoriesToCache(_ repos: [Repository]) async {
        for repo in repos {
            let cachedRepo = CachedRepository(
                id: repo.id,
                name: repo.name,
                repoDescription: repo.description,
                stars: repo.stargazers_count,
                forks: repo.forks_count,
                username: username)
            modelContext?.insert(cachedRepo)
        }
        do {
            try modelContext?.save()
        } catch {
            print("Error saving repositories: \(error)")
        }
    }

    private func fetchRepositoriesFromCache(for username: String) async -> [Repository] {
        guard let modelContext else { return [] }
        let predicate = #Predicate<CachedRepository> { $0.username == username }
        let fetchDescriptor = FetchDescriptor<CachedRepository>(predicate: predicate)
        
        do {
            let cachedRepos = try modelContext.fetch(fetchDescriptor)
            return cachedRepos.map {
                Repository(
                    id: $0.id,
                    name: $0.name,
                    description: $0.repoDescription,
                    stargazers_count: $0.stars,
                    forks_count: $0.forks)
            }
        } catch {
            print("Error fetching cached repositories: \(error)")
            return []
        }
    }
}
