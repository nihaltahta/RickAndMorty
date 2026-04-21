
import Foundation
import Core

public final class NetworkService: @unchecked Sendable {
    
    public static let shared = NetworkService()
    
    private init() {}
    
    public func fetch<T: Decodable>(_ type: T.Type, from endpoint: Endpoint) async throws -> T {
        guard let url = endpoint.url else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            do {
                let error = try JSONDecoder().decode(ErrorResponse.self, from: data)
               throw NetworkError.serverError(error.message)
            } catch {
                throw NetworkError.decodingError
            }
            
        }
        
        do {
            let response = try JSONDecoder().decode(T.self, from: data)
            return response
        } catch {
            throw NetworkError.decodingError
        }
    }
}
struct ErrorResponse: Decodable {
    let message: String
}
