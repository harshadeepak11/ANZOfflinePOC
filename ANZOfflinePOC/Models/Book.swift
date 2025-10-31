//
//  Book.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//

struct Book: Identifiable, Codable {
    var id: Int { number }
    let number: Int
    let title: String
    let originalTitle: String
    let releaseDate: String
    let description: String
    let pages: Int
    let cover: String
    let index: Int
}

