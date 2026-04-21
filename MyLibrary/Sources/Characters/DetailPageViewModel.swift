//
//  DetailPageViewModel.swift
//  MyLibrary
//
//  Created by Nihal Tahta on 15.04.2026.
//

import Foundation
import Core
import Network

@MainActor
public class DetailPageViewModel: ObservableObject {
    
    @Published public var character: Character?
    @Published public var isLoading = false
    @Published public var errorMessage : String?
    
    public init() {}
    
    public func fetchCharacters(id: Int) async {
        isLoading = true
        do {
            let character = try await NetworkService.shared.fetch(
                Character.self,
                from: .characterDetail(id: id)
            )
            self.character = character
        } catch let error {
            if let error = error as? NetworkError{
                switch error {
                case .invalidURL:
                    errorMessage = "Invalid URL"
                case .noData:
                    errorMessage = "No data received"
                case .decodingError:
                    errorMessage = "Failed to decode response"
                case .serverError(let message):
                    errorMessage = message
                }
            }else{
                errorMessage = "An error occurred: \(error.localizedDescription)"
                print("Error: \(error)")
            }
            
        }
        
        isLoading = false
        
    }
}
