
import SwiftUI
import Core

public struct DetailPage: View {
    public let characterId: Int
    
    @StateObject public var viewModel = DetailPageViewModel()
    
    public init(characterId: Int) {
        self.characterId = characterId
    }
    
    public var body: some View {
        NavigationStack{
            VStack{
                if viewModel.isLoading{
                    ProgressView()
                }else if let character = viewModel.character {
                    AsyncImage(url: URL(string: character.image)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 200, height: 200)
                    Text(character.name)
                        .font(.headline)
                    Text(character.status)
                        .font(.subheadline)
                        .foregroundStyle(character.status == "Alive" ? .green : .red)
                }else if let error = viewModel.errorMessage {
                    Text(error)
                }
            }
            .task {
                await viewModel.fetchCharacters(id: characterId)
            }
        }
    }
}

#Preview {
    DetailPage(characterId: 1)
}
