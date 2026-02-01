import SwiftUI

struct UserView: View {
    @Environment(ItunesStore.self) private var store: ItunesStore
    @State private var showLogoutAlert = false

    
    var body: some View {
        NavigationStack {
            ZStack {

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
                    VStack(spacing: 24) {

                        VStack(spacing: 12) {

                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 120, height: 120)
                                .foregroundStyle(Color("Rosa_0"))
                                .background(
                                    Circle()
                                        .fill(Color.white.opacity(0.9))
                                )
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.1), radius: 6)

                            Text("Paula Prieto")
                                .font(.title.bold())
                                .foregroundStyle(Color("Rosa_0"))

                            Text("@paula.prieto09")
                                .font(.subheadline)
                                .foregroundStyle(Color("Rosa_5"))
                        }
                        .padding(.top, 20)
                        
                        HStack(spacing: 20) {
                            profileStat(
                                title: "Songs",
                                value: "\(store.favouriteSongs.count)"
                            )

                            profileStat(
                                title: "Videos",
                                value: "\(store.favouriteVideos.count)"
                            )
                            profileStat(
                                title: "Favorites",
                                value: "\(store.favouriteSongs.count + store.favouriteVideos.count)"
                            )
                        }

                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white.opacity(0.9))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color("Rosa_0").opacity(0.25), lineWidth: 1)
                        )
                        .shadow(color: .black.opacity(0.08), radius: 8)
                        .padding(.horizontal, 16)

                        VStack(spacing: 14) {
                            NavigationLink {
                                FavoriteView()
                            } label: {
                                profileRow(icon: "star.fill", title: "My Favorites")
                            }
                            Button {
                                showLogoutAlert = true
                            } label: {
                                profileRow(
                                    icon: "arrow.right.square",
                                    title: "Log out",
                                    isDestructive: true
                                )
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
                        .shadow(color: .black.opacity(0.08), radius: 8)
                        .padding(.horizontal, 16)

                        Spacer(minLength: 30)
                    }
                    .padding(.bottom, 30)
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Log out", isPresented: $showLogoutAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Log out", role: .destructive) {
                    store.clearFavorites()
                }

            } message: {
                Text("Your favorites will be cleared.")
            }
        }
    }
    private func profileStat(title: String, value: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title3.bold())
                .foregroundStyle(Color("Rosa_0"))
            Text(title)
                .font(.caption)
                .foregroundStyle(Color("Rosa_5"))
        }
        .frame(maxWidth: .infinity)
    }

    private func profileRow(
        icon: String,
        title: String,
        isDestructive: Bool = false
    ) -> some View {
        HStack(spacing: 12) {

            Image(systemName: icon)
                .frame(width: 28)
                .foregroundStyle(
                    isDestructive ? .red : Color("Rosa_0")
                )

            Text(title)
                .font(.headline)
                .foregroundStyle(
                    isDestructive ? .red : Color("Rosa_0")
                )

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(Color("Rosa_4"))
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color("Rosa_2").opacity(0.35))
        )
    }
}

#Preview {
    UserView().environment(ItunesStore())
}
