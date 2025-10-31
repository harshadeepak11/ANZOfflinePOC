//
//  BookEntity.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//
extension BookEntity {
    func toModel() -> Book {
        Book(
            number: Int(self.number),
            title: self.title ?? "",
            originalTitle: self.originalTitle ?? "",
            releaseDate: self.releaseDate ?? "",
            description: self.bookDescription ?? "",
            pages: Int(self.pages),
            cover: self.cover ?? "",
            index: Int(self.index)
        )
    }

    func update(from book: Book) {
        self.number = Int16(book.number)
        self.title = book.title
        self.originalTitle = book.originalTitle
        self.releaseDate = book.releaseDate
        self.bookDescription = book.description
        self.pages = Int16(book.pages)
        self.cover = book.cover
        self.index = Int16(book.index)
    }
}

