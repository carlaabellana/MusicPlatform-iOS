import Foundation

struct ItunesSearchResponse<T: Decodable>: Decodable {
    let resultCount: Int
    let results: [T]
}
