import Foundation

struct Data:Decodable{
    var resultCount: Int
    var results: [Result]
}

struct Result:Identifiable, Decodable, Equatable{
    var id = UUID()
    var trackId: Int
    var artworkUrl100: String
    var trackName: String
    var artistName: String
    var releaseDate: String
    var primaryGenreName: String
    var collectionName: String?
    var trackTimeMillis: Int?
    var trackPrice: Double?
    var previewUrl: String?
}
