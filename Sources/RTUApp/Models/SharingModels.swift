import Foundation

public enum FriendStatus: String, Equatable, Sendable {
    case pending
    case accepted
}

public struct Friend: Identifiable, Equatable, Sendable {
    public let id: UUID
    public var userID: UUID
    public var displayName: String
    public var status: FriendStatus

    public init(
        id: UUID = UUID(),
        userID: UUID,
        displayName: String,
        status: FriendStatus
    ) {
        self.id = id
        self.userID = userID
        self.displayName = displayName
        self.status = status
    }
}

public struct CycleSharingPermission: Identifiable, Equatable, Sendable {
    public let id: UUID
    public var ownerUserID: UUID
    public var friendUserID: UUID
    public var isActive: Bool

    public init(
        id: UUID = UUID(),
        ownerUserID: UUID,
        friendUserID: UUID,
        isActive: Bool
    ) {
        self.id = id
        self.ownerUserID = ownerUserID
        self.friendUserID = friendUserID
        self.isActive = isActive
    }
}
