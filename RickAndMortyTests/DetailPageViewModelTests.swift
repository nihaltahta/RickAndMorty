//
//  DetailPageViewModelTests.swift
//  RickAndMortyTests
//
//  Created by Nihal Tahta on 15.04.2026.
//

import XCTest

@testable import Characters
@testable import Core
@testable import Network

final class DetailPageViewModelTests: XCTestCase {

    var viewModel : DetailPageViewModel!
    
    @MainActor
    override func setUp() {
        viewModel = DetailPageViewModel()
    }

    override func tearDown() {
        viewModel = nil
    }
    
    @MainActor
    func test_fetchCharacter_returnsCharacter() async {
        await viewModel.fetchCharacters(id: 1)
        XCTAssertNotNil(viewModel.character)
    }
    
    @MainActor
    func test_fetchCharacter_firstCharacterIsRick() async {
        await viewModel.fetchCharacters(id: 1)
        XCTAssertEqual(viewModel.character?.name, "Rick Sanchez")
    }
    
    @MainActor
    func test_fetchCharacter_isLoadingFalseAfterFetch() async {
        await viewModel.fetchCharacters(id: 1)
        XCTAssertFalse(viewModel.isLoading)
    }
    
    @MainActor
    func test_fetchCharacter_noErrorOnSuccess() async {
        await viewModel.fetchCharacters(id: 1)
        XCTAssertNil(viewModel.errorMessage)
    }
}
