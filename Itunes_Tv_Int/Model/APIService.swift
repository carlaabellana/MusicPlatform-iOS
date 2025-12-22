/*import Foundation

struct APIService{

    static func fetchData(stringURL:String) async throws -> Data{
        guard let url = URL(string: stringURL) else{
            throw APIError.invalidURL
        }
        
        do{
            let (datas, response) =  try await URLSession.shared.data(from: url)
            guard let responseHttp = response as? HTTPURLResponse, (200...299).contains(responseHttp.statusCode) else{
                throw APIError.invalidResponse
            }
            return try JSONDecoder().decode(Data.self, from: datas)
            
        }catch let error as DecodingError{
            throw APIError.decoding(error)
        }catch{
            throw APIError.networkError(error)
        }
        
    }

}*/

import Foundation

struct APIService {

    // SONGS
    static func fetchSongs(searchText: String, limit: Int, offset: Int) async throws -> [Song] {

        let encoded = searchText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? searchText

        let urlString="https://itunes.apple.com/search?term=\(encoded)&media=music&limit=\(limit)&offset=\(offset)"


        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let responseHttp = response as? HTTPURLResponse,
                  (200...299).contains(responseHttp.statusCode) else {
                throw APIError.invalidResponse
            }

            let decoded: ItunesSearchResponse<Song> =
                try JSONDecoder().decode(ItunesSearchResponse<Song>.self, from: data)

            return decoded.results

        } catch let error as DecodingError {
            throw APIError.decoding(error)
        } catch {
            throw APIError.networkError(error)
        }
    }
}

// MUSIC VIDEOS
extension APIService {

    static func fetchMusicVideos(searchText: String, limit: Int, offset: Int) async throws -> [MusicVideo] {
        
        let encoded = searchText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? searchText
        let urlString =
            "https://itunes.apple.com/search?term=\(encoded)&media=musicVideo&limit=\(limit)&offset=\(offset)"

        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let responseHttp = response as? HTTPURLResponse,
                  (200...299).contains(responseHttp.statusCode) else {
                throw APIError.invalidResponse
            }

            let decoded: ItunesSearchResponse<MusicVideo> = try JSONDecoder().decode(ItunesSearchResponse<MusicVideo>.self, from: data)

            return decoded.results

        } catch let error as DecodingError {
            throw APIError.decoding(error)
        } catch {
            throw APIError.networkError(error)
        }
    }
}
