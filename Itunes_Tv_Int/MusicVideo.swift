import Foundation

struct MusicVideo: Decodable, Identifiable, Equatable {
    let trackId: Int
    let trackName: String
    let artistName: String
    let releaseDate: String
    let primaryGenreName: String
    let artworkUrl100: String?
    let previewUrl: String?

    var id: Int { trackId }
}
