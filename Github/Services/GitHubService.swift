//
//  GitHubService.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import Foundation

protocol GitHubServiceProtocol {
    func fetchUser(username: String) async throws -> User
    func fetchRepositories(username: String, page: Int, perPage: Int) async throws -> [Repository]
}

class GitHubService: GitHubServiceProtocol {
    private let baseURL = "https://api.github.com"
    
    private var decoder: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }
    
    func fetchUser(username: String) async throws -> User {
        guard let url = URL(string: "\(baseURL)/users/\(username)") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        if httpResponse.statusCode != 200 {
            if let apiError = try? decoder.decode(ErrorResponse.self, from: data) {
                throw apiError
            } else {
                throw URLError(.badServerResponse)
            }
        }

        return try decoder.decode(User.self, from: data)
    }
    
    func fetchRepositories(username: String, page: Int = 1, perPage: Int = 20) async throws -> [Repository] {
        guard let url = URL(string: "\(baseURL)/users/\(username)/repos?page=\(page)&per_page=\(perPage)") else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return try decoder.decode([Repository].self, from: data)
    }
}
