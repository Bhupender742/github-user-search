//
//  ErrorResponse.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import Foundation

struct ErrorResponse: Codable, Error {
    let message: String
    let documentation_url: String?
}
