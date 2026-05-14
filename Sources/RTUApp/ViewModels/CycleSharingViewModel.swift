import Foundation

public final class CycleSharingViewModel: ObservableObject {
    public let store: CycleStore

    public init(store: CycleStore) {
        self.store = store
    }

    public var acceptedFriends: [Friend] {
        store.friends.filter { $0.status == .accepted }
    }

    public var activeSharedFriends: [Friend] {
        store.activeSharedFriends()
    }

    public func isSharingEnabled(for friend: Friend) -> Bool {
        activeSharedFriends.contains(where: { $0.userID == friend.userID })
    }

    public func setSharingEnabled(_ isEnabled: Bool, for friend: Friend) {
        if isEnabled {
            _ = store.enableSharing(with: friend.userID)
        } else {
            store.revokeSharing(with: friend.userID)
        }
    }

    public func summary(for friendUserID: UUID) -> SharedCycleSummary? {
        store.sharedCycleSummary(for: friendUserID)
    }

    public func fullHistoryVisibleToFriend(_ friendUserID: UUID) -> [PeriodRecord] {
        store.fullHistory(for: friendUserID)
    }
}
