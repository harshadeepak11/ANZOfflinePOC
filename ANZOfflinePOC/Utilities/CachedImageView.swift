//
//  CachedImageView.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//
import SwiftUI

struct CachedImageView: View {
    @StateObject private var loader = CachedImageLoader()
    let urlString: String?

    var body: some View {
        Group {
            if let image = loader.image {
                AnyView(
                    Image(uiImage: image)
                        .resizable()
                )
            } else {
                AnyView(
                    ProgressView()
                )
            }
        }
        .onAppear {
            loader.load(from: urlString)
        }
    }
}
