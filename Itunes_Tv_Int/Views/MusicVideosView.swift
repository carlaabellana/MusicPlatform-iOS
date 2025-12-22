import SwiftUI

struct MusicVideosView: View {

    @Environment(ItunesStore.self) private var store: ItunesStore
    @State private var searchText: String = ""

    var body: some View {
        //https://adictosaltrabajo.com/2020/05/26/listas-con-paginacion-en-swiftui/
        NavigationStack {
            ZStack {

                // Fondo rosita (MISMO que SongsView)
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

                    // TÍTULO CENTRADO
                    HStack {
                        Spacer()
                        Text("Music Videos")
                            .font(.largeTitle.bold())
                            .foregroundStyle(Color("Rosa_0"))
                        Spacer()
                    }

                    // SEARCH BAR
                    HStack(spacing: 10) {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(Color("Rosa_1"))

                        TextField("Search music videos…", text: $searchText)
                            .foregroundColor(Color("Rosa_0"))
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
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
                        switch store.videosState {

                        case .idle:
                            if !searchText.isEmpty {
                                Text("Start typing to search music videos")
                                    .foregroundStyle(.secondary)
                            }

                        case .loading:
                            HStack(spacing: 10) {
                                ProgressView()
                                Text("Loading…")
                                    .foregroundStyle(.secondary)
                            }

                        case .loaded(let videos):
                            List(videos) { video in
                                NavigationLink {
                                    MusicVideoDetailView(musicVideo: video)
                                } label: {
                                    MusicVideosRowView(musicVideo: video)
                                        .task {
                                                        store.loadMoreVideosIfNeeded(currentVideo: video)
                                                    }                                }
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
        .onChange(of: searchText) { _ in
            if searchText.count >= 4 {
                store.searchMusicVideos(searchText: searchText)
            }
        }
    }
}

#Preview {
    MusicVideosView()
        .environment(ItunesStore())
}
