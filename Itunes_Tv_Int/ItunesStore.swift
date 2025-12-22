/*import SwiftUI
import Observation

@Observable
class ItunesStore {
    // private(set) var musicVideos: Array<MusicVideo> = []
    // private(set) var songs: Array<Song> = []
    private(set) var state = APIState.idle
    private(set) var datadummy = dummyMusicVideos
    func search(searchText: String, type: String){
        //SEARCH IN API
        print("search: \(searchText), type: \(type)")

        // si el estado no es idle quiere decir que esta procesando una peticion
        // para evitar que se hagan varias peticiones a la vez se continua solo 
        // solo si el estado es idle
        guard self.state == APIState.idle else {return}

        // mientras no devuelva la peticion el estado sera loading
        self.state = .loading
        
        // como es una funcion asincrona se usa Task
        Task{
            do {
                let data = try await APIService.fetchData(stringURL: "https://itunes.apple.com/search?term=\(searchText)&media=\(type)")
                self.state = .loaded(data.results)
            } catch {
                self.state = .error(error.localizedDescription)
            }
        }
    }*/

import SwiftUI
import Observation

@Observable
class ItunesStore {
    
    private(set) var songsState: APIState<[Song]> = .idle
    private(set) var videosState: APIState<[MusicVideo]> = .idle
    private(set) var favouriteSongs: [Song] = []
    private(set) var favouriteVideos: [MusicVideo] = []
    private(set) var country: String = ""
    
    // PAGINATION
    private var songsPagination = PaginationState()
    private var videosPagination = PaginationState()

    // SONGS
    func searchSongs(searchText: String) {
        let cleaned = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleaned.isEmpty else {
            songsState = .idle
            return
        }

        songsPagination.reset(searchText: cleaned)
        songsState = .loading

        loadSongsPage(reset: true)
    }
    
    private func loadSongsPage(reset: Bool = false) {
        guard !songsPagination.isLoading,
              songsPagination.canLoadMore else { return }

        songsPagination.isLoading = true

        Task {
            do {
                let newSongs = try await APIService.fetchSongs(
                    searchText: songsPagination.searchText,
                    limit: songsPagination.limit,
                    offset: songsPagination.offset
                )

                songsPagination.advance(by: newSongs.count)

                let currentSongs: [Song]
                if case .loaded(let existing) = songsState, !reset {
                    currentSongs = existing
                } else {
                    currentSongs = []
                }

                songsState = .loaded(currentSongs + newSongs)

            } catch {
                songsState = .error(error.localizedDescription)
            }

            songsPagination.isLoading = false
        }
    }


    // MUSIC VIDEOS
    func searchMusicVideos(searchText: String) {

        let cleaned = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleaned.isEmpty else {
            videosState = .idle
            return
        }

        videosPagination.reset(searchText: cleaned)
        videosState = .loading

        loadVideosPage(reset: true)
    }
    
    private func loadVideosPage(reset: Bool = false) {

        guard !videosPagination.isLoading,
              videosPagination.canLoadMore else { return }

        videosPagination.isLoading = true

        Task {
            do {
                let newVideos = try await APIService.fetchMusicVideos(
                    searchText: videosPagination.searchText,
                    limit: videosPagination.limit,
                    offset: videosPagination.offset
                )

                videosPagination.advance(by: newVideos.count)

                let currentVideos: [MusicVideo]
                if case .loaded(let existing) = videosState, !reset {
                    currentVideos = existing
                } else {
                    currentVideos = []
                }

                videosState = .loaded(currentVideos + newVideos)

            } catch {
                videosState = .error(error.localizedDescription)
            }

            videosPagination.isLoading = false
        }
    }
    
    func loadMoreVideosIfNeeded(currentVideo: MusicVideo) {

        guard case .loaded(let videos) = videosState,
              currentVideo.id == videos.last?.id else { return }

        loadVideosPage()
    }
    
    func addToFavouriteSong(song: Song) {
        let isFav = self.favouriteSongs.contains { songex in
            songex.trackId == song.trackId
        }
        isFav ? self.favouriteSongs.removeAll(where: {$0.id == song.id}) : self.favouriteSongs.append(song)
    }
    
    func addToFavouriteVideo(musicVideo: MusicVideo) {
        let isFav = self.favouriteVideos.contains { video in
            video.trackId == musicVideo.trackId
        }
        isFav ? self.favouriteVideos.removeAll(where: {$0.id == musicVideo.id}) : self.favouriteVideos.append(musicVideo)
    }
    func loadMoreSongsIfNeeded(currentSong: Song) {
        guard case .loaded(let songs) = songsState,
              currentSong.id == songs.last?.id else { return }

        loadSongsPage()
    }
}

