import SwiftUI

struct SongDetailView: View {
    let song: Song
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
                        AsyncImage(url: URL(string: song.artworkUrl100 ?? "")) { image in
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
                            Text(song.trackName)
                                .font(.title2.bold())
                                .foregroundStyle(Color("Rosa_0"))
                                .multilineTextAlignment(.center)

                            Text(song.artistName)
                                .font(.headline)
                                .foregroundStyle(Color("Rosa_1"))
                                .multilineTextAlignment(.center)
                        }
                        
                        Button(action: toggleFavourite) {
                            Image(systemName: isFav ? "star.fill" : "star")
                                .foregroundColor(isFav ? .yellow : .gray)
                                .font(.title2)
                        }

                        // Chips
                        HStack(spacing: 10) {
                            chip(text: song.primaryGenreName, systemImage: "music.note")
                            chip(text: formatDate(song.releaseDate), systemImage: "calendar")
                        }

                        // Info adicional
                        VStack(spacing: 8) {

                            if let album = song.collectionName {
                                infoRow(title: "Album", value: album)
                            }
                            
                            if let duration = song.trackTimeMillis {
                                   infoRow(title: "Duration", value: formattedDuration(from: duration))
                               }

                            if let price = song.trackPrice {
                                infoRow(
                                    title: "Price",
                                    value: price.formatted(.currency(code: "USD"))
                                )
                            }
                        }
                        .padding(.top, 8)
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
        .navigationTitle("Song")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            // Botón volver atrás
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
        isFav = store.favouriteSongs.contains {
            $0.trackId == song.trackId
        }
    }
    
    private func toggleFavourite() {
        store.addToFavouriteSong(song: song)
        isFav.toggle()
    }
    private func formattedDuration(from milliseconds: Int) -> String {
        let totalSeconds = milliseconds / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    private func formatDate(_ isoDate: String) -> String {
        let formatter = ISO8601DateFormatter()

        guard let date = formatter.date(from: isoDate) else {
            return isoDate
        }

        let output = DateFormatter()
        output.dateFormat = "yyyy-MM-dd"

        return output.string(from: date)
    }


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

    private func infoRow(title: String, value: String) -> some View {
        HStack {
            Text(title + ":")
                .font(.subheadline.bold())
                .foregroundStyle(Color("Rosa_0"))
            Spacer()
            Text(value)
                .font(.subheadline)
                .foregroundStyle(Color("Rosa_5"))
        }
        .padding(.horizontal, 6)
    }
}

#Preview {
    NavigationStack {
        SongDetailView(
            song: Song(
                trackId: 1,
                trackName: "Test Song",
                artistName: "Test Artist",
                releaseDate: "2024-01-01",
                primaryGenreName: "Pop",
                artworkUrl100: nil,
                collectionName: "Test Album",
                trackTimeMillis: 200000,
                trackPrice: 1.29
            )
        ).environment(ItunesStore())
    }
}
