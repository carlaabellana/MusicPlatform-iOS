import SwiftUI

struct SongsView: View {

    @Environment(ItunesStore.self) private var store: ItunesStore
    @State private var searchText: String = ""

    var body: some View {

        NavigationStack {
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

                VStack(spacing: 16) {

                    // Spacer superior SOLO cuando no se escribe
                    if searchText.isEmpty {
                        Spacer()
                    }

                    // ⭐ TÍTULO CENTRADO
                    HStack {
                        Spacer()
                        Text("Songs")
                            .font(.largeTitle.bold())
                            .foregroundStyle(Color("Rosa_0"))
                        Spacer()
                    }

                    // SEARCH BAR
                    HStack(spacing: 10) {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(Color("Rosa_1"))

                        TextField("Search songs…", text: $searchText)
                            .foregroundColor(Color("Rosa_0"))
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .submitLabel(.search)
                    }
                    .padding(12)
                    .background(Color.white.opacity(0.85))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color("Rosa_4").opacity(0.35), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)

                    // CONTENIDO
                    Group {
                        switch store.songsState {

                        case .idle:
                            if !searchText.isEmpty {
                                Text("Start typing to search songs")
                                    .foregroundStyle(.secondary)
                            }

                        case .loading:
                            HStack(spacing: 10) {
                                ProgressView()
                                Text("Loading…")
                                    .foregroundStyle(.secondary)
                            }

                        case .loaded(let results):
                            List(results) { song in
                                NavigationLink {
                                        SongDetailView(song: song)
                                } label: {
                                    SongsRowView(song: song)
                                        .task {
                                            store.loadMoreSongsIfNeeded(currentSong: song)
                                        }
                                }
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                            }
                            .listStyle(.plain)
                            .scrollContentBackground(.hidden)

                        case .error(let message):
                            Text("Algo ha fallado: \(message)")
                                .foregroundStyle(.red)
                        }
                    }

                    // Spacer inferior SOLO cuando no se escribe
                    if searchText.isEmpty {
                        Spacer()
                    }
                }
                .padding()
                .animation(.easeInOut(duration: 0.3), value: searchText.isEmpty)
            }
            .navigationBarTitleDisplayMode(.inline)
        }
        .onSubmit {
            let trimmedText = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

            if trimmedText.count >= 3 {
                store.searchSongs(searchText: trimmedText)
            }
        }
    }
}

#Preview {
    SongsView()
        .environment(ItunesStore())
}
