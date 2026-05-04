import Foundation

enum MockData {
    static let genres: [Genre] = [
        Genre(id: 28, name: "Action"),
        Genre(id: 12, name: "Adventure"),
        Genre(id: 16, name: "Animation"),
        Genre(id: 35, name: "Comedy"),
        Genre(id: 80, name: "Crime"),
        Genre(id: 18, name: "Drama"),
        Genre(id: 14, name: "Fantasy"),
        Genre(id: 27, name: "Horror"),
        Genre(id: 878, name: "Science Fiction"),
        Genre(id: 53, name: "Thriller"),
    ]

    static let movies: [Movie] = [
        Movie(
            id: 2062,
            title: "Ratatouille",
            overview: "A rat named Remy dreams of becoming a great French chef.",
            posterPath: "/npHNjldbeTHdKKw28bJKs7lzqzj.jpg",
            releaseDate: "2007-06-28",
            genreIDs: [16, 35, 14],
            voteAverage: 7.8
        ),
        Movie(
            id: 862,
            title: "Toy Story",
            overview: "A cowboy doll is threatened by a new spaceman figure.",
            posterPath: "/uXDfjJbdP4ijW5hWSBrPrlKpxab.jpg",
            releaseDate: "1995-10-30",
            genreIDs: [16, 35, 14],
            voteAverage: 8.3
        ),
        Movie(
            id: 459151,
            title: "The Boss Baby: Family Business",
            overview: "The Templeton brothers have become adults and drifted away from each other.",
            posterPath: "/kv2Qk9MKFFQo4WQPaYta6bEYO0B.jpg",
            releaseDate: "2021-07-01",
            genreIDs: [16, 35, 12],
            voteAverage: 7.2
        ),
        Movie(
            id: 38757,
            title: "Tangled",
            overview: "The magically long-haired Rapunzel has spent her entire life in a tower.",
            posterPath: "/ym7T4xIkYMBpOHcNjqGbMNcFMEp.jpg",
            releaseDate: "2010-11-24",
            genreIDs: [16, 14, 12],
            voteAverage: 7.6
        ),
        Movie(
            id: 408,
            title: "Shrek 2",
            overview: "Shrek and Fiona travel to the Kingdom of Far Far Away.",
            posterPath: "/2yYP0PQjG8zVqturh1BAqu2Tixl.jpg",
            releaseDate: "2004-05-19",
            genreIDs: [16, 35, 14],
            voteAverage: 7.3
        ),
        Movie(
            id: 568124,
            title: "Encanto",
            overview: "The tale of an extraordinary family, the Madrigals.",
            posterPath: "/4j0PNHkMr5ax3IA8tjtxcmPU3QT.jpg",
            releaseDate: "2021-11-24",
            genreIDs: [16, 35, 14, 18],
            voteAverage: 7.2
        ),
    ]
}
