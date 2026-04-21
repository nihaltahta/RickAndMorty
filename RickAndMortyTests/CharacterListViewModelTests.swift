//
//  RickAndMortyTests.swift
//  RickAndMortyTests
//
//  Created by Nihal Tahta on 15.04.2026.
//

import XCTest

@testable import Characters

final class CharacterListViewModelTests: XCTestCase {
    
    var viewModel: CharacterListViewModel!
    
    @MainActor
    override func setUp() {
        viewModel = CharacterListViewModel(networkService: MockNetworkService())
    }
    
    override func tearDown() {
        viewModel = nil
    }
    
    @MainActor
    func test_fetchCharacters_returnsCharacters() async {
        await viewModel.fetchCharacters()
        XCTAssertFalse(viewModel.characters.isEmpty)
    }
    
    @MainActor
    func test_fetchCharacters_isLoadingFalse() async {
        await viewModel.fetchCharacters()
        XCTAssertFalse(viewModel.isLoading)
    }
    
    @MainActor
    func test_fetchCharacters_firstCharacterIsRick() async {
        await viewModel.fetchCharacters()
        XCTAssertEqual(viewModel.characters.first?.name, "Rick Sanchez")
    }

}
