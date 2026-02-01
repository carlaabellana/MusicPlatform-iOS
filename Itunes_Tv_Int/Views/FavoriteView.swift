
import SwiftUI

enum FavoriteType {
    case songs
    case musicVideos
}

struct FavoriteView: View {

    @State private var selectedType: FavoriteType = .songs
    @Environment(ItunesStore.self) private var store:ItunesStore
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color("Rosa_1"),
                        Color("Rosa_2"),
                        Color("Rosa_3"),
                        Color("Rosa_4")
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 12) {

                    Text("Favorites")
                        .font(.title.bold())
                        .padding(.top, 8)

                    Picker("Favorites", selection: $selectedType) {
                        Text("Songs").tag(FavoriteType.songs)
                        Text("Music Videos").tag(FavoriteType.musicVideos)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    if selectedType == .songs {
                        if store.favouriteSongs.isEmpty {
                            FavoritesEmptyView(
                                text: "Your favorite songs will live here...",
                                systemImage: "music.note.list"
                            )
                        } else {
                            List(store.favouriteSongs) { song in
                                SongsRowView(song: song)
                            }
                            .scrollContentBackground(.hidden)
                            .listStyle(.plain)
                        }

                    } else {

                        if store.favouriteVideos.isEmpty {
                            FavoritesEmptyView(
                                text: "A place for the music videos you love.",
                                systemImage: "play.rectangle"
                            )
                        } else {
                            List(store.favouriteVideos) { video in
                                MusicVideosRowView(musicVideo: video)
                            }
                            .scrollContentBackground(.hidden)
                            .listStyle(.plain)
                        }
                    }

                }
            }
        }
    }
}

struct FavoritesEmptyView: View {
    let text: String
    let systemImage: String

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: systemImage)
                .font(.system(size: 48))
                .foregroundStyle(Color("Rosa_3"))

            Text(text)
                .font(.headline)
                .foregroundStyle(Color("Black_Text"))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
        }
        .padding(.top, 60)
    }
}
#Preview {
    FavoriteView().environment(ItunesStore())
}
