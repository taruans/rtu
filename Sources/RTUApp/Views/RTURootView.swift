import SwiftUI

public struct RTURootView: View {
    @StateObject private var store: CycleStore

    public init(store: CycleStore = CycleStore()) {
        _store = StateObject(wrappedValue: store)
    }

    public var body: some View {
        TabView {
            CycleHomeView(viewModel: CycleTrackingViewModel(store: store))
                .tabItem {
                    Label("Dongu", systemImage: "calendar")
                }

            SharingSettingsView(viewModel: CycleSharingViewModel(store: store))
                .tabItem {
                    Label("Paylasim", systemImage: "person.2")
                }
        }
    }
}
