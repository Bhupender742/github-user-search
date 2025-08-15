//
//  CachedRepository.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import SwiftData

@Model
final class CachedRepository {
    @Attribute(.unique) var id: Int
    var name: String
    var repoDescription: String?
    var stars: Int
    var forks: Int
    var username: String
    
    init(id: Int, name: String, repoDescription: String?, stars: Int, forks: Int, username: String) {
        self.id = id
        self.name = name
        self.repoDescription = repoDescription
        self.stars = stars
        self.forks = forks
        self.username = username
    }
}
