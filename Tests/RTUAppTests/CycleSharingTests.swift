import Foundation
import RTUApp

struct CycleSharingTests {
    static func runAll() throws {
        try testNewFriendHasNoAutomaticSharingAccess()
        try testSharingCanOnlyBeEnabledForAcceptedFriends()
        try testRevokingSharingImmediatelyRemovesAccess()
        try testUnauthorizedUsersCannotAccessSharedSummary()
        try testSharedSummaryDoesNotExposeFullHistoryToFriend()
    }

    private static func testNewFriendHasNoAutomaticSharingAccess() throws {
        let ownerID = UUID()
        let friendUserID = UUID()
        let store = CycleStore(currentUserID: ownerID)

        store.addFriend(
            Friend(
                userID: friendUserID,
                displayName: "Ayse",
                status: .accepted
            )
        )

        try expect(!store.canAccessSharedSummary(requesterUserID: friendUserID), "new friend has no automatic access")
        try expect(store.activeSharedFriends().isEmpty, "new friend is not listed as active share")
    }

    private static func testSharingCanOnlyBeEnabledForAcceptedFriends() throws {
        let ownerID = UUID()
        let acceptedFriendID = UUID()
        let pendingFriendID = UUID()
        let strangerID = UUID()
        let store = CycleStore(currentUserID: ownerID)

        store.addFriend(Friend(userID: acceptedFriendID, displayName: "Ece", status: .accepted))
        store.addFriend(Friend(userID: pendingFriendID, displayName: "Mina", status: .pending))

        try expect(store.enableSharing(with: acceptedFriendID), "accepted friend can be shared with")
        try expect(!store.enableSharing(with: pendingFriendID), "pending friend cannot be shared with")
        try expect(!store.enableSharing(with: strangerID), "stranger cannot be shared with")

        try expect(store.canAccessSharedSummary(requesterUserID: acceptedFriendID), "accepted friend gets access")
        try expect(!store.canAccessSharedSummary(requesterUserID: pendingFriendID), "pending friend has no access")
        try expect(!store.canAccessSharedSummary(requesterUserID: strangerID), "stranger has no access")
    }

    private static func testRevokingSharingImmediatelyRemovesAccess() throws {
        let ownerID = UUID()
        let friendUserID = UUID()
        let store = CycleStore(currentUserID: ownerID)

        store.addFriend(Friend(userID: friendUserID, displayName: "Deniz", status: .accepted))
        try expect(store.enableSharing(with: friendUserID), "sharing is enabled")
        try expect(store.canAccessSharedSummary(requesterUserID: friendUserID), "friend has access before revoke")

        store.revokeSharing(with: friendUserID)

        try expect(!store.canAccessSharedSummary(requesterUserID: friendUserID), "friend loses access after revoke")
        try expect(store.activeSharedFriends().isEmpty, "revoked friend leaves active shares")
    }

    private static func testUnauthorizedUsersCannotAccessSharedSummary() throws {
        let ownerID = UUID()
        let friendUserID = UUID()
        let store = CycleStore(currentUserID: ownerID, calendar: TestDates.calendar)
        store.setupProfile(
            lastPeriodStartDate: TestDates.date(2026, 5, 1),
            typicalPeriodLengthDays: 5,
            typicalCycleLengthDays: 28
        )

        try expect(
            store.sharedCycleSummary(for: friendUserID, from: TestDates.date(2026, 5, 2)) == nil,
            "unauthorized requester gets no summary"
        )
    }

    private static func testSharedSummaryDoesNotExposeFullHistoryToFriend() throws {
        let ownerID = UUID()
        let friendUserID = UUID()
        let store = CycleStore(currentUserID: ownerID, calendar: TestDates.calendar)

        store.setupProfile(
            lastPeriodStartDate: TestDates.date(2026, 5, 1),
            typicalPeriodLengthDays: 5,
            typicalCycleLengthDays: 28
        )
        store.addPeriodRecord(startDate: TestDates.date(2026, 4, 3))
        store.addFriend(Friend(userID: friendUserID, displayName: "Lara", status: .accepted))
        try expect(store.enableSharing(with: friendUserID), "sharing is enabled for accepted friend")

        let summary = store.sharedCycleSummary(for: friendUserID, from: TestDates.date(2026, 5, 2))
        try expect(summary?.ownerUserID == ownerID, "summary belongs to owner")
        try expect(summary?.nextPeriodStartDate == TestDates.date(2026, 5, 29), "summary includes upcoming period timing")
        try expect(store.fullHistory(for: friendUserID).isEmpty, "friend cannot view full history")
        try expect(store.fullHistory(for: ownerID).count == 2, "owner can view full history")
    }
}
