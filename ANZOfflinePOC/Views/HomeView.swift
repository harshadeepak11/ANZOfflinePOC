//
//  HomeView.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//
import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var showOfflineAlert = false

    var body: some View {
        NavigationView {
            VStack {
                SearchBar(text: $viewModel.searchQuery)

                List(viewModel.filteredBooks) { book in
                    HStack(alignment: .top) {
                        CachedImageView(urlString: book.cover)
                            .frame(width: 60, height: 90)
                            .cornerRadius(8)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(book.title).font(.headline)
                            Text("Released: \(book.releaseDate)").font(.subheadline)
                            Text("Pages: \(book.pages)").font(.caption)
                            Text(book.description).font(.caption).lineLimit(3)
                        }
                    }
                }
                .refreshable {
                    if viewModel.isOffline {
                        showOfflineAlert = true
                    } else {
                        await viewModel.syncBooks()
                    }
                }
            }
            .navigationTitle("Books POC")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack {
                        Text("Books POC")
                            .font(.headline)
                        Spacer()
                        HStack(spacing: 4) {
                            Image(systemName: viewModel.isOffline ? "wifi.slash" : "wifi")
                                .foregroundColor(viewModel.isOffline ? .red : .green)
                            Text(viewModel.isOffline ? "Offline" : "Online")
                                .font(.headline)
                                .foregroundColor(viewModel.isOffline ? .red : .green)
                        }
                    }
                }
            }

            .alert(isPresented: $showOfflineAlert) {
                Alert(
                    title: Text("Offline"),
                    message: Text("You are currently offline. Please connect to the internet to sync."),
                    dismissButton: .default(Text("OK"))
                )
            }
            .alert(item: $viewModel.alertError) { identifiable in
                Alert(
                    title: Text("Error"),
                    message: Text(identifiable.message),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
        .onAppear {
            viewModel.loadBooks()
        }
    }
}

#Preview {
    HomeView()
}

