//
//  BookLocalStore.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//
import CoreData

class BookLocalStore {
    private let context = CoreDataStack.shared.context

    func loadBooks() async throws -> [Book] {
        let request = BookEntity.fetchRequest()
        let entities = try context.fetch(request)
        return entities.map { $0.toModel() }
    }

    func saveBooks(_ books: [Book]) async throws {
        // Optional: clear existing cache
        let request = BookEntity.fetchRequest()
        let existing = try context.fetch(request)
        existing.forEach { context.delete($0) }

        books.forEach { book in
            let entity = BookEntity(context: context)
            entity.number = Int16(book.number)
            entity.title = book.title
            entity.originalTitle = book.originalTitle
            entity.releaseDate = book.releaseDate
            entity.bookDescription = book.description
            entity.pages = Int16(book.pages)
            entity.cover = book.cover
            entity.index = Int16(book.index)
        }

        try context.save()
    }
}

