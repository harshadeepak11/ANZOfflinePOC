import Foundation
@testable import ANZOfflinePOC

class MockBookRepository: BookRepositoryProtocol {
    var cachedBooks: [Book] = []
    var syncedBooks: [Book] = []
    var shouldThrowError = false

    func fetchCachedBooks() async throws -> [Book] {
        if shouldThrowError {
            throw NSError(domain: "Test", code: 1, userInfo: [NSLocalizedDescriptionKey: "Fetch failed"])
        }
        return cachedBooks
    }

    func syncBooks() async throws -> [Book] {
        if shouldThrowError {
            throw NSError(domain: "Test", code: 2, userInfo: [NSLocalizedDescriptionKey: "Sync failed"])
        }
        return syncedBooks
    }
}

