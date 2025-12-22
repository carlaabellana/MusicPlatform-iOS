import SwiftUI

struct MusicVideosRowView: View {
    let musicVideo: MusicVideo

    var body: some View {
        HStack(spacing: 12) {

            // Imagen del music video
            AsyncImage(url: URL(string: musicVideo.artworkUrl100 ?? "")) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Color("Rosa_2").opacity(0.5)
            }
            .frame(width: 70, height: 70)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Textos
            VStack(alignment: .leading, spacing: 4) {
                Text(musicVideo.trackName)
                    .font(.headline)
                    .foregroundStyle(Color("Negro_bonito"))
                    .lineLimit(1)

                Text(musicVideo.artistName)
                    .font(.subheadline)
                    .foregroundStyle(Color("Negro_bonito"))
                    .lineLimit(1)
            }

            Spacer()
            
            // (Opcional futuro) estrella de favoritos
            // Image(systemName: "star")
            //
            
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.85))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color("Rosa_0").opacity(0.35), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
        .padding(.vertical, 6)
        .padding(.horizontal, 15)
    }
}

#Preview {
    MusicVideosRowView(
        musicVideo: MusicVideo(
            trackId: 1,
            trackName: "BESO",
            artistName: "ROSALÍA",
            releaseDate: "2023-03-24",
            primaryGenreName: "Pop",
            artworkUrl100: "https://is1-ssl.mzstatic.com/image/thumb/Video126/v4/7c/63/4c/7c634c8a-5d6f-6f88-5a5b-5a9b4c4b3a9e/Jobb1f3b5a-6b78-4b9c-bec4-ef6b98b8d4d0-PreviewImage_preview_image_11822_video_sdr-Time1679676966620.png/100x100bb.jpg",
            previewUrl: nil
        )
    )
}
