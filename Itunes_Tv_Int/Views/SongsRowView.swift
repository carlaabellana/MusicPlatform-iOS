import SwiftUI

struct SongsRowView: View {
    let song: Song

    var body: some View {
        HStack(spacing: 12) {

            // Imagen del song
            AsyncImage(url: URL(string: song.artworkUrl100 ?? "")) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Color("Rosa_2").opacity(0.5)
            }
            .frame(width: 70, height: 70)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Textos
            VStack(alignment: .leading, spacing: 4) {
                Text(song.trackName)
                    .font(.headline)
                    .foregroundStyle(Color("Negro_bonito"))
                    .lineLimit(1)

                Text(song.artistName)
                    .font(.subheadline)
                    .foregroundStyle(Color("Negro_bonito"))
                    .lineLimit(1)
            }

            Spacer()

            // (Opcional futuro) estrella de favoritos
            // Image(systemName: "star")
            //     .foregroundStyle(Color("Rosa_4"))
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color("Rosa_4"))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color("Rosa_0").opacity(0.35), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
        .padding(.vertical, 2)
        .padding(.horizontal, 15)
    }
}
