//
//  File.swift
//  MyLibrary
//
//  Created by Nihal Tahta on 18.04.2026.
//

import Foundation

public protocol NetworkServiceProtocol: Sendable {
    func fetch<T: Decodable>(_ type: T.Type, from endpoint: Endpoint) async throws -> T
}

extension NetworkService: NetworkServiceProtocol {}
