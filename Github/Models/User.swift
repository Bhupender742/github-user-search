//
//  User.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let login: String
    let avatar_url: String
    let bio: String?
    let followers: Int?
    let following: Int?
    let public_repos: Int?
    let created_at: Date?
}
