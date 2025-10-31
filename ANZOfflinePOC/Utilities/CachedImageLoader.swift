//
//  CachedImageLoader.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//

import SwiftUI
import Combine

class CachedImageLoader: ObservableObject {
    @Published var image: UIImage?

    private var cancellable: AnyCancellable?

    func load(from urlString: String?) {
        guard let urlString = urlString, let url = URL(string: urlString) else {
            image = UIImage(systemName: "photo")
            return
        }

        let cacheKey = DiskImageCache.shared.key(for: url)

        if let cached = DiskImageCache.shared.image(forKey: cacheKey) {
            self.image = cached
            return
        }

        guard NetworkMonitor.shared.isConnected else {
            self.image = UIImage(systemName: "photo")
            return
        }

        cancellable = URLSession.shared.dataTaskPublisher(for: url)
            .map { UIImage(data: $0.data) }
            .replaceError(with: UIImage(systemName: "photo"))
            .receive(on: DispatchQueue.main)
            .sink { [weak self] in
                self?.image = $0
                if let image = $0 {
                    DiskImageCache.shared.save(image, forKey: cacheKey)
                }
            }
    }

    func cancel() {
        cancellable?.cancel()
    }
}

