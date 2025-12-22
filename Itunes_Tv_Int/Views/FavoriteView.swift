//
//  FavoriteView.swift
//  Itunes_Tv_Int
//
//  Created by Júlia Salom Colombás on 19/12/25.
//

import SwiftUI

struct FavoriteView: View {
    //https://adictosaltrabajo.com/2020/05/26/listas-con-paginacion-en-swiftui/
    @Environment(ItunesStore.self) private var store:ItunesStore
    
    
    var body: some View {
        VStack(spacing: 12) {
            List(store.favouriteVideos) { video in
                MusicVideosRowView(musicVideo: video)
                //Text(video.trackName)
            }
            List(store.favouriteSongs) { song in
                SongsRowView(song: song)
                //Text(song.trackName)
            }
        }
    }
}

#Preview {
    FavoriteView().environment(ItunesStore())
}
