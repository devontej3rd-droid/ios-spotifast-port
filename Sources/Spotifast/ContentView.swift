import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(0)
            SearchView()
                .tabItem { Label("Search", systemImage: "magnifyingglass") }
                .tag(1)
            LibraryView()
                .tabItem { Label("Your Library", systemImage: "books.vertical") }
                .tag(2)
        }
        .tint(Color(red: 0.30, green: 0.85, blue: 0.48))
    }
}

private struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                Text("Spotifast")
                    .font(.largeTitle.bold())
                Text("Your music, in a focused native iOS client.")
                    .foregroundStyle(.secondary)
                ContentUnavailableView(
                    "Connect Spotify",
                    systemImage: "music.note",
                    description: Text("Spotify account sign-in and supported playback integration are the next implementation step.")
                )
                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}

private struct SearchView: View {
    @State private var query = ""

    var body: some View {
        NavigationStack {
            VStack {
                TextField("Artists, tracks, albums", text: $query)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                ContentUnavailableView.search(text: query)
                Spacer()
            }
            .navigationTitle("Search")
        }
    }
}

private struct LibraryView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Your Library",
                systemImage: "music.note.list",
                description: Text("Your saved music will appear here after Spotify sign-in is implemented.")
            )
            .navigationTitle("Your Library")
        }
    }
}

#Preview {
    ContentView()
}
