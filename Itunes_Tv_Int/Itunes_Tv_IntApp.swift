
import SwiftUI

@main
struct Itunes_Tv_IntApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView().environment(ItunesStore())
        }
    }
}
