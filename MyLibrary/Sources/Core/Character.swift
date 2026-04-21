
import Foundation

public struct Character : Codable, Identifiable, Sendable{
    public let id : Int
    public let name : String
    public let status : String
    public let species : String
    public let image : String
    
    public init(id: Int, name: String, status: String, species: String, image: String) {
           self.id = id
           self.name = name
           self.status = status
           self.species = species
           self.image = image
       }
}

public struct CharacterResponse : Codable, Sendable{
    public let results : [Character]
}
