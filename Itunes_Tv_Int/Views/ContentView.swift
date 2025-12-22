import SwiftUI

struct ContentView: View {
    
    @Environment(ItunesStore.self) private var store: ItunesStore
    @AppStorage("darkModeEnabled") private var darkModeEnabled: Bool = false
    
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
            
        }.tint(.pink).preferredColorScheme(darkModeEnabled ? .dark : .light)
    }
}

#Preview {
    ContentView().environment(ItunesStore())
}
