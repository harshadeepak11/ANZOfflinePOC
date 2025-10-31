//
//  BookRepository.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//

protocol BookRepositoryProtocol {
    func fetchCachedBooks() async throws -> [Book]
    func syncBooks() async throws -> [Book]
}

class BookRepository: BookRepositoryProtocol {
    private let localStore = BookLocalStore()
    private let remoteSource = BookRemoteDataSource()

    func fetchCachedBooks() async throws -> [Book] {
        return try await localStore.loadBooks()
    }

    func syncBooks() async throws -> [Book] {
        let remoteBooks = try await remoteSource.fetchBooks()
        try await localStore.saveBooks(remoteBooks)
        return remoteBooks
    }
}

