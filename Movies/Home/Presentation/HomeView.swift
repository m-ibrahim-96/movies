import SwiftUI

struct HomeView: View {
    @StateObject var viewModel: HomeViewModel

    init(viewModel: HomeViewModel = HomeViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    private let columns = [
        GridItem(.flexible(), spacing: 16, alignment: .top),
        GridItem(.flexible(), spacing: 16, alignment: .top),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                SearchBar(text: $viewModel.searchText)
                    .padding(.horizontal)

                Text("Watch New Movies")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(.yellow)
                    .padding(.horizontal)

                genreChipsSection

                movieGrid
            }
            .padding(.vertical)
        }
        .background(.black)
    }

    private var genreChipsSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(viewModel.genres) { genre in
                    GenreChip(
                        title: genre.name,
                        isSelected: viewModel.selectedGenreID == genre.id
                    ) {
                        viewModel.selectGenre(genre.id)
                    }
                }
            }
            .padding(.horizontal)
        }
    }

    private var movieGrid: some View {
        LazyVGrid(columns: columns, spacing: 20) {
            ForEach(viewModel.filteredMovies) { movie in
                MovieCard(movie: movie)
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    HomeView(viewModel: .preview)
        .preferredColorScheme(.dark)
}
