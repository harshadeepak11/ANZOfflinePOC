//
//  NetworkMonitor.swift
//  ANZOfflinePOC
//
//  Created by Harsha on 30/10/25.
//
import Network
import Combine
import SwiftUI

class NetworkMonitor: ObservableObject {
    static let shared = NetworkMonitor()
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitor")

    @Published var isConnected: Bool = true

    private init() {
        monitor.pathUpdateHandler = { path in
            DispatchQueue.main.async {
                self.isConnected = path.status == .satisfied
            }
        }
        monitor.start(queue: queue)
    }
}



struct IdentifiableError: Identifiable {
    let id = UUID()
    let error: Error

    var message: String {
        error.localizedDescription
    }
}
