//
//  BookRemoteDataSource.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//

import Foundation
class BookRemoteDataSource {
    func fetchBooks() async throws -> [Book] {
        guard let url = URL(string: "https://potterapi-fedeperin.vercel.app/en/books") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        print("Fetched remote data: \(String(data: data, encoding: .utf8) ?? "")")
        return try JSONDecoder().decode([Book].self, from: data)
    }

}

