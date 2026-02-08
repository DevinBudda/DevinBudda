import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = VPNViewModel()

    var body: some View {
        TabView {
            HomeView(viewModel: viewModel)
                .tabItem {
                    Label("Home", systemImage: "shield")
                }

            LocationListView(viewModel: viewModel)
                .tabItem {
                    Label("Locations", systemImage: "location")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(SettingsViewModel())
}
