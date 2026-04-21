//
//  MockNetworkService.swift
//  RickAndMortyTests
//
//  Created by Nihal Tahta on 18.04.2026.
//

import Foundation
import Core
import Network

final class MockNetworkService: NetworkServiceProtocol {
    func fetch<T: Decodable>(_ type: T.Type, from endpoint: Endpoint) async throws -> T {
        switch endpoint {
        case .characters:
            let json = """
                        {
                            "results": [
                                {"id": 1, "name": "Rick Sanchez", "status": "Alive", "species": "Human", "image": ""},
                                {"id": 2, "name": "Morty Smith", "status": "Alive", "species": "Human", "image": ""}
                            ]
                        }
                        """.data(using: .utf8)!
                        return try JSONDecoder().decode(T.self, from: json)

        case .characterDetail(let id):
            let mock = Character(id: id, name: "Rick Sanchez", status: "Alive",
                                 species: "Human", image: "")
            return mock as! T
        }
    }
}
