import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    @Published var movies: [Movie] = []
    @Published var genres: [Genre] = []
    @Published var searchText: String = ""
    @Published var selectedGenreID: Int?

    var filteredMovies: [Movie] {
        var result = movies

        if let selectedGenreID {
            result = result.filter { $0.genreIDs.contains(selectedGenreID) }
        }

        if !searchText.isEmpty {
            result = result.filter {
                $0.title.localizedCaseInsensitiveContains(searchText)
            }
        }

        return result
    }

    func genreName(for id: Int) -> String? {
        genres.first(where: { $0.id == id })?.name
    }

    func selectGenre(_ id: Int) {
        if selectedGenreID == id {
            selectedGenreID = nil
        } else {
            selectedGenreID = id
        }
    }

    static var preview: HomeViewModel {
        let vm = HomeViewModel()
        vm.movies = MockData.movies
        vm.genres = MockData.genres
        return vm
    }
}
