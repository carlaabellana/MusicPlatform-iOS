import SwiftUI

struct ContentView: View {
    
    @Environment(ItunesStore.self) private var store: ItunesStore
    
    var body: some View {
        TabView {
            SongsView ().tabItem {
                Label("Songs", systemImage: "music.note")
            }
            
            MusicVideosView().tabItem {
                Label("Music Videos", systemImage: "video")
            }
            
            FavoriteView().tabItem {
                Label("Favorites", systemImage: "star.fill")
            }
            
            UserView().tabItem {
                Label("Profile", systemImage: "person")
            }
            
        }.tint(.pink)
    }
}

#Preview {
    ContentView().environment(ItunesStore())
}
