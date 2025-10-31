//
//  ImageLoader.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//
import SwiftUI
import Combine

class ImageLoader: ObservableObject {
    @Published var image: UIImage?

    private var cancellable: AnyCancellable?

    func load(from urlString: String?) {
        guard let urlString = urlString,
              let url = URL(string: urlString) else {
            self.image = UIImage(named: "placeholder")
            return
        }

        if let cached = ImageCache.shared.get(forKey: urlString) {
            self.image = cached
            return
        }

        cancellable = URLSession.shared.dataTaskPublisher(for: url)
            .map { UIImage(data: $0.data) }
            .replaceError(with: UIImage(named: "placeholder"))
            .receive(on: DispatchQueue.main)
            .sink { [weak self] in
                self?.image = $0
                if let image = $0 {
                    ImageCache.shared.set(image, forKey: urlString)
                }
            }
    }

    func cancel() {
        cancellable?.cancel()
    }
}

class ImageCache {
    static let shared = ImageCache()
    private init() {}

    private var cache = NSCache<NSString, UIImage>()

    func get(forKey key: String) -> UIImage? {
        cache.object(forKey: key as NSString)
    }

    func set(_ image: UIImage, forKey key: String) {
        cache.setObject(image, forKey: key as NSString)
    }
}

