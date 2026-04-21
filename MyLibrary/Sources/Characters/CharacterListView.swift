
import SwiftUI
import Core

public struct CharacterListView: View {
    
    @StateObject private var viewModel = CharacterListViewModel()
    
    public init() {}
    
    public var body: some View {
        NavigationStack{
                List(viewModel.characters) { character in
                    NavigationLink(destination: DetailPage(characterId: character.id)) {
                        HStack {
                            AsyncImage(url: URL(string: character.image)) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 60, height: 60)
                            .clipShape(Circle())
                            
                            VStack(alignment: .leading) {
                                Text(character.name)
                                    .font(.headline)
                                Text(character.status)
                                    .font(.subheadline)
                                    .foregroundStyle(character.status == "Alive" ? .green : .red)
                            }//: VStack
                        }
                    }//: HStack
                }//:List
                .navigationTitle("Characters")
                .navigationBarTitleDisplayMode(.inline)
                .task {
                    await viewModel.fetchCharacters()
                }
           
        }//:NavigationStack
    }
}

#Preview {
    CharacterListView()
}
