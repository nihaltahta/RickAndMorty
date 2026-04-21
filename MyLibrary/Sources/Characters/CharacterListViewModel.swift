import Foundation
import Core
import Network

@MainActor
public class CharacterListViewModel : ObservableObject {
    
    @Published public var characters : [Character] = []
    @Published public var isLoading = false
    @Published public var errorMessage : String?
    
    private let networkService: NetworkServiceProtocol
    
    public init(networkService: NetworkServiceProtocol = NetworkService.shared) {
           self.networkService = networkService
       }
    
    public func fetchCharacters() async {
        isLoading = true
        
        do {
            let response = try await networkService.fetch(
                CharacterResponse.self,
                from: .characters
            )
            characters = response.results
            print("The characters have arrived: \(characters.count)")
        } catch(let error){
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
