//
//  SearchViewModel.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import Foundation

@MainActor
class SearchViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var user: User?
    @Published var errorMessage: String?
    @Published var isLoading = false
    
    private let service: GitHubServiceProtocol
    
    init(service: GitHubServiceProtocol = GitHubService()) {
        self.service = service
    }
    
    func searchUser() async {
        guard !username.isEmpty else { return }
        isLoading = true
        errorMessage = nil
        
        do {
            user = try await service.fetchUser(username: username)
        } catch let error as ErrorResponse {
            user = nil
            errorMessage = error.message
        } catch let error {
            user = nil
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
