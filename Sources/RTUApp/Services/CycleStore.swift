import Foundation

public final class CycleStore: ObservableObject {
    public let currentUserID: UUID
    public var calendar: Calendar

    @Published public private(set) var profile: CycleProfile?
    @Published public private(set) var periodRecords: [PeriodRecord]
    @Published public private(set) var friends: [Friend]
    @Published public private(set) var sharingPermissions: [CycleSharingPermission]

    public init(
        currentUserID: UUID = UUID(),
        calendar: Calendar = .current,
        profile: CycleProfile? = nil,
        periodRecords: [PeriodRecord] = [],
        friends: [Friend] = [],
        sharingPermissions: [CycleSharingPermission] = []
    ) {
        self.currentUserID = currentUserID
        self.calendar = calendar
        self.profile = profile
        self.periodRecords = periodRecords.sorted { $0.startDate < $1.startDate }
        self.friends = friends
        self.sharingPermissions = sharingPermissions
    }

    public func setupProfile(
        lastPeriodStartDate: Date,
        typicalPeriodLengthDays: Int,
        typicalCycleLengthDays: Int
    ) {
        profile = CycleProfile(
            lastPeriodStartDate: lastPeriodStartDate,
            typicalPeriodLengthDays: typicalPeriodLengthDays,
            typicalCycleLengthDays: typicalCycleLengthDays
        )

        if periodRecords.isEmpty {
            addPeriodRecord(startDate: lastPeriodStartDate)
        }
    }

    public func updateProfile(
        typicalPeriodLengthDays: Int,
        typicalCycleLengthDays: Int
    ) {
        guard var profile else { return }
        profile.typicalPeriodLengthDays = typicalPeriodLengthDays
        profile.typicalCycleLengthDays = typicalCycleLengthDays
        self.profile = profile
    }

    @discardableResult
    public func addPeriodRecord(id: UUID = UUID(), startDate: Date) -> PeriodRecord {
        let record = PeriodRecord(id: id, startDate: startDate)
        periodRecords.append(record)
        periodRecords.sort { $0.startDate < $1.startDate }

        if profile == nil {
            profile = CycleProfile(
                lastPeriodStartDate: startDate,
                typicalPeriodLengthDays: 5,
                typicalCycleLengthDays: 28
            )
        }

        return record
    }

    public func editPeriodRecord(id: UUID, startDate: Date) {
        guard let index = periodRecords.firstIndex(where: { $0.id == id }) else { return }
        periodRecords[index].startDate = startDate
        periodRecords.sort { $0.startDate < $1.startDate }
    }

    public func removePeriodRecord(id: UUID) {
        periodRecords.removeAll { $0.id == id }
    }

    public func predictedUpcomingPeriodWindow(from referenceDate: Date = Date()) -> DateInterval? {
        guard let profile else { return nil }
        let latestStartDate = periodRecords.last?.startDate ?? profile.lastPeriodStartDate
        var predictedStart = latestStartDate

        while predictedStart < startOfDay(referenceDate) {
            guard let nextDate = calendar.date(
                byAdding: .day,
                value: profile.typicalCycleLengthDays,
                to: predictedStart
            ) else {
                return nil
            }
            predictedStart = nextDate
        }

        guard let predictedEnd = calendar.date(
            byAdding: .day,
            value: max(profile.typicalPeriodLengthDays - 1, 0),
            to: predictedStart
        ) else {
            return nil
        }

        return DateInterval(start: startOfDay(predictedStart), end: startOfDay(predictedEnd))
    }

    public func cycleCalendarEntries(from referenceDate: Date = Date()) -> [CycleCalendarEntry] {
        let recordedEntries = periodRecords.map { record in
            CycleCalendarEntry(
                startDate: startOfDay(record.startDate),
                endDate: endDate(forPeriodStarting: record.startDate),
                kind: .recorded
            )
        }

        guard let predictedWindow = predictedUpcomingPeriodWindow(from: referenceDate) else {
            return recordedEntries
        }

        return recordedEntries + [
            CycleCalendarEntry(
                startDate: predictedWindow.start,
                endDate: predictedWindow.end,
                kind: .predicted
            )
        ]
    }

    public func addFriend(_ friend: Friend) {
        friends.append(friend)
    }

    @discardableResult
    public func enableSharing(with friendUserID: UUID) -> Bool {
        guard friends.contains(where: { $0.userID == friendUserID && $0.status == .accepted }) else {
            return false
        }

        if let index = sharingPermissions.firstIndex(where: {
            $0.ownerUserID == currentUserID && $0.friendUserID == friendUserID
        }) {
            sharingPermissions[index].isActive = true
        } else {
            sharingPermissions.append(
                CycleSharingPermission(
                    ownerUserID: currentUserID,
                    friendUserID: friendUserID,
                    isActive: true
                )
            )
        }

        return true
    }

    public func revokeSharing(with friendUserID: UUID) {
        if let index = sharingPermissions.firstIndex(where: {
            $0.ownerUserID == currentUserID && $0.friendUserID == friendUserID
        }) {
            sharingPermissions[index].isActive = false
        }
    }

    public func activeSharedFriends() -> [Friend] {
        friends.filter { friend in
            sharingPermissions.contains {
                $0.ownerUserID == currentUserID &&
                    $0.friendUserID == friend.userID &&
                    $0.isActive
            }
        }
    }

    public func canOwnerAccess(userID: UUID) -> Bool {
        userID == currentUserID
    }

    public func canAccessSharedSummary(requesterUserID: UUID) -> Bool {
        sharingPermissions.contains {
            $0.ownerUserID == currentUserID &&
                $0.friendUserID == requesterUserID &&
                $0.isActive
        }
    }

    public func sharedCycleSummary(for requesterUserID: UUID, from referenceDate: Date = Date()) -> SharedCycleSummary? {
        guard canAccessSharedSummary(requesterUserID: requesterUserID),
              let predictedWindow = predictedUpcomingPeriodWindow(from: referenceDate) else {
            return nil
        }

        return SharedCycleSummary(
            ownerUserID: currentUserID,
            nextPeriodStartDate: predictedWindow.start,
            nextPeriodEndDate: predictedWindow.end,
            isPredicted: true
        )
    }

    public func fullHistory(for requesterUserID: UUID) -> [PeriodRecord] {
        guard canOwnerAccess(userID: requesterUserID) else {
            return []
        }

        return periodRecords
    }

    private func endDate(forPeriodStarting startDate: Date) -> Date {
        let length = max(profile?.typicalPeriodLengthDays ?? 1, 1)
        return calendar.date(byAdding: .day, value: length - 1, to: startOfDay(startDate)) ?? startOfDay(startDate)
    }

    private func startOfDay(_ date: Date) -> Date {
        calendar.startOfDay(for: date)
    }
}
