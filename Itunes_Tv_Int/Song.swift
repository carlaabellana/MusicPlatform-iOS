import Foundation

struct Song: Decodable, Identifiable, Equatable {
    let trackId: Int
    let trackName: String
    let artistName: String
    let releaseDate: String
    let primaryGenreName: String
    let artworkUrl100: String?

    let collectionName: String?
    let trackTimeMillis: Int?
    let trackPrice: Double?

    var id: Int { trackId }
}
