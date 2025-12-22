import SwiftUI
import AVKit

struct MusicVideoDetailView: View {
    let musicVideo: MusicVideo
    @Environment(ItunesStore.self) private var store:ItunesStore
    @Environment(\.dismiss) private var dismiss
    @State private var isFav: Bool = false
    
    var body: some View {
        
        ZStack {

            // Fondo rosita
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

            ScrollView {
                VStack {

                    // CAJITA PRINCIPAL
                    VStack(alignment: .center, spacing: 18) {
                        
                        // Imagen
                        AsyncImage(url: URL(string: musicVideo.artworkUrl100 ?? "")) { image in
                            image
                                .resizable()
                                .scaledToFit()
                        } placeholder: {
                            Color("Rosa_2").opacity(0.5)
                        }
                        .frame(maxHeight: 170)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
                        
                        // Título y artista
                        VStack(spacing: 6) {
                            Text(musicVideo.trackName)
                                .font(.title2.bold())
                                .foregroundStyle(Color("Rosa_0"))
                                .multilineTextAlignment(.center)
                            
                            Text(musicVideo.artistName)
                                .font(.headline)
                                .foregroundStyle(Color("Rosa_1"))
                                .multilineTextAlignment(.center)
                        }
                        //Text("test")
                    
                        
                        Button(action: toggleFavourite) {
                            Image(systemName: isFav ? "star.fill" : "star")
                                .foregroundColor(isFav ? .yellow : .gray)
                                .font(.title2)
                        }
                        
                        // Chips
                        HStack(spacing: 10) {
                            chip(text: musicVideo.primaryGenreName, systemImage: "music.note")
                            chip(text: musicVideo.releaseDate, systemImage: "calendar")
                        }

                        // Preview centrado
                        Text("Preview")
                            .font(.headline)
                            .foregroundStyle(Color("Rosa_0"))
                            .frame(maxWidth: .infinity)
                            .multilineTextAlignment(.center)
                            .padding(.top, 4)

                        // Video preview
                        if let previewUrl = musicVideo.previewUrl,
                           let url = URL(string: previewUrl) {

                            VideoPlayer(player: AVPlayer(url: url))
                                .frame(height: 220)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color("Rosa_4").opacity(0.35), lineWidth: 1)
                                )
                        } else {
                            Text("No preview available")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color.white.opacity(0.92))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(Color("Rosa_0").opacity(0.25), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 20)
                }
            }
        }
        .navigationTitle("Music Video")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true) // quita el botón gris
        .toolbar {
            // Botón volver atrás personalizado
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(Color("Rosa_0"))
                }
            }
        }
        .onAppear(perform: loadFavouriteState)
    }
    
    private func loadFavouriteState() {
        isFav = store.favouriteVideos.contains {
            $0.trackId == musicVideo.trackId
        }
    }
    
    private func toggleFavourite() {
        store.addToFavouriteVideo(musicVideo: musicVideo)
        isFav.toggle()
    }

    // Chip reutilizable (solo UI)
    private func chip(text: String, systemImage: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: systemImage)
            Text(text)
        }
        .font(.subheadline)
        .foregroundStyle(Color("Rosa_5"))
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(Color("Rosa_2").opacity(0.45))
        .clipShape(Capsule())
        .overlay(
            Capsule().stroke(Color("Rosa_4").opacity(0.35), lineWidth: 1)
        )
    }
}

#Preview {
    NavigationStack {
        MusicVideoDetailView(
            musicVideo: MusicVideo(
                trackId: 1,
                trackName: "BESO",
                artistName: "ROSALÍA",
                releaseDate: "2023-03-24",
                primaryGenreName: "Pop",
                artworkUrl100: "https://is1-ssl.mzstatic.com/image/thumb/Video126/v4/7c/63/4c/7c634c8a-5d6f-6f88-5a5b-5a9b4c4b3a9e/Jobb1f3b5a-6b78-4b9c-bec4-ef6b98b8d4d0-PreviewImage_preview_image_11822_video_sdr-Time1679676966620.png/100x100bb.jpg",
                previewUrl: "https://video-ssl.itunes.apple.com/itunes-assets/Video126/v4/14/6f/df/146fdf8c-71db-f3ec-8d32-a701ef0d9188/mzvf_14737780223319816006.1920w.h264lc.U.p.m4v"
            )
        ).environment(ItunesStore())
    }
    
}

