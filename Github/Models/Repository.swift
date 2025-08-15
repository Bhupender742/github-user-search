//
//  Repository.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import Foundation

struct Repository: Codable, Identifiable, Equatable {
    let id: Int
    let name: String
    let description: String?
    let stargazers_count: Int
    let forks_count: Int
}
