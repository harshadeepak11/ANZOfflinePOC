//
//  HomeViewModel.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//
import Foundation
import Combine

@MainActor
class HomeViewModel: ObservableObject {
    @Published var books: [Book] = []
    @Published var searchQuery: String = ""
    @Published var alertError: IdentifiableError?
    @Published var isOffline: Bool = false

    private let repository: BookRepositoryProtocol
    private var cancellables = Set<AnyCancellable>()

    init(repository: BookRepositoryProtocol = BookRepository()) {
        self.repository = repository

        // Monitor network status
        NetworkMonitor.shared.$isConnected
            .receive(on: DispatchQueue.main)
            .map { !$0 }
            .assign(to: &$isOffline)
    }

    var filteredBooks: [Book] {
        if searchQuery.isEmpty { return books }
        return books.filter {
            $0.title.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    func loadBooks() {
        Task {
            do {
                books = try await repository.fetchCachedBooks()
                if NetworkMonitor.shared.isConnected {
                    try await syncBooks()
                }
            } catch {
                self.alertError = IdentifiableError(error: error)
            }
        }
    }

    func syncBooks() async {
        guard NetworkMonitor.shared.isConnected else {
            self.alertError = IdentifiableError(
                error: NSError(
                    domain: "",
                    code: -1,
                    userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"]
                )
            )
            return
        }

        do {
            books = try await repository.syncBooks()
        } catch {
            self.alertError = IdentifiableError(error: error)
        }
    }
}

