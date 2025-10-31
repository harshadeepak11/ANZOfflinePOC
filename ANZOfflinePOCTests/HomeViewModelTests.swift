import XCTest
@testable import ANZOfflinePOC

final class HomeViewModelTests: XCTestCase {

    func testLoadBooks_successfulFetchAndSync() async {
        let mockRepo = MockBookRepository()
        mockRepo.cachedBooks = [
            Book(number: 1, title: "Test Book", originalTitle: "Test Book", releaseDate: "Jan 1, 2000", description: "Desc", pages: 100, cover: "", index: 0)
        ]
        mockRepo.syncedBooks = [
            Book(number: 2, title: "Synced Book", originalTitle: "Synced Book", releaseDate: "Feb 2, 2001", description: "Desc", pages: 200, cover: "", index: 1)
        ]

        NetworkMonitor.shared.isConnected = true

        let viewModel = await HomeViewModel(repository: mockRepo)
        await viewModel.loadBooks()
        await MainActor.run {
            XCTAssertEqual(viewModel.books.count, 1)
            XCTAssertEqual(viewModel.books.first?.title, "Synced Book")
            XCTAssertNil(viewModel.alertError)
        }
    }

    func testLoadBooks_offlineLoadsOnlyCached() async {
        let mockRepo = MockBookRepository()
        mockRepo.cachedBooks = [
            Book(number: 1, title: "Offline Book", originalTitle: "Offline Book", releaseDate: "Jan 1, 2000", description: "Desc", pages: 100, cover: "", index: 0)
        ]

        NetworkMonitor.shared.isConnected = false

        let viewModel = await HomeViewModel(repository: mockRepo)
        await viewModel.loadBooks()
        await MainActor.run {
            XCTAssertEqual(viewModel.books.count, 1)
            XCTAssertEqual(viewModel.books.first?.title, "Offline Book")
            XCTAssertNil(viewModel.alertError)
        }
    }

    func testSyncBooks_whenOffline_setsError() async {
        let mockRepo = MockBookRepository()
        NetworkMonitor.shared.isConnected = false
        
        let viewModel = await HomeViewModel(repository: mockRepo)
            await viewModel.syncBooks()
        await MainActor.run {
            XCTAssertNotNil(viewModel.alertError)
            XCTAssertEqual(viewModel.alertError?.message, "No Internet Connection")
        }
    }

    func testLoadBooks_fetchError_setsAlertError() async {
        let mockRepo = MockBookRepository()
        mockRepo.shouldThrowError = true
        NetworkMonitor.shared.isConnected = true

        let viewModel = await HomeViewModel(repository: mockRepo)
        await viewModel.loadBooks()
        await MainActor.run {
            XCTAssertNotNil(viewModel.alertError)
            XCTAssertEqual(viewModel.alertError?.message, "Fetch failed")
        }
    }
}

