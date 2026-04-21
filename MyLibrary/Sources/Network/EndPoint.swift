
import Foundation

public enum Endpoint {
    case characters
    case characterDetail(id: Int)
    
    public var url: URL? {
        switch self {
        case .characters:
            return URL(string: "https://rickandmortyapi.com/api/character")
        case .characterDetail(let id):
            return URL(string: "https://rickandmortyapi.com/api/character/\(id)")
        }
    }
}
