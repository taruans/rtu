import SwiftUI

public struct SharingSettingsView: View {
    @StateObject private var viewModel: CycleSharingViewModel

    public init(viewModel: CycleSharingViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    public var body: some View {
        NavigationStack {
            List {
                Section("Arkadaslar") {
                    if viewModel.acceptedFriends.isEmpty {
                        Text("Kabul edilmis arkadas yok.")
                            .foregroundStyle(.secondary)
                    }

                    ForEach(viewModel.acceptedFriends) { friend in
                        Toggle(
                            friend.displayName,
                            isOn: Binding(
                                get: { viewModel.isSharingEnabled(for: friend) },
                                set: { viewModel.setSharingEnabled($0, for: friend) }
                            )
                        )
                    }
                }

                Section("Aktif paylasimlar") {
                    if viewModel.activeSharedFriends.isEmpty {
                        Text("Dongu bilgisi paylastiginiz arkadas yok.")
                            .foregroundStyle(.secondary)
                    }

                    ForEach(viewModel.activeSharedFriends) { friend in
                        HStack {
                            Text(friend.displayName)
                            Spacer()
                            Button("Kaldir") {
                                viewModel.setSharingEnabled(false, for: friend)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Paylasim")
        }
    }
}
