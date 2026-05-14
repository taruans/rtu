import Foundation

public struct CycleProfile: Equatable, Sendable {
    public var lastPeriodStartDate: Date
    public var typicalPeriodLengthDays: Int
    public var typicalCycleLengthDays: Int

    public init(
        lastPeriodStartDate: Date,
        typicalPeriodLengthDays: Int,
        typicalCycleLengthDays: Int
    ) {
        self.lastPeriodStartDate = lastPeriodStartDate
        self.typicalPeriodLengthDays = typicalPeriodLengthDays
        self.typicalCycleLengthDays = typicalCycleLengthDays
    }
}

public struct PeriodRecord: Identifiable, Equatable, Sendable {
    public let id: UUID
    public var startDate: Date

    public init(id: UUID = UUID(), startDate: Date) {
        self.id = id
        self.startDate = startDate
    }
}

public enum CycleEntryKind: String, Equatable, Sendable {
    case recorded
    case predicted
}

public struct CycleCalendarEntry: Identifiable, Equatable, Sendable {
    public let id: UUID
    public var startDate: Date
    public var endDate: Date
    public var kind: CycleEntryKind

    public init(
        id: UUID = UUID(),
        startDate: Date,
        endDate: Date,
        kind: CycleEntryKind
    ) {
        self.id = id
        self.startDate = startDate
        self.endDate = endDate
        self.kind = kind
    }
}

public struct SharedCycleSummary: Equatable, Sendable {
    public var ownerUserID: UUID
    public var nextPeriodStartDate: Date
    public var nextPeriodEndDate: Date
    public var isPredicted: Bool

    public init(
        ownerUserID: UUID,
        nextPeriodStartDate: Date,
        nextPeriodEndDate: Date,
        isPredicted: Bool
    ) {
        self.ownerUserID = ownerUserID
        self.nextPeriodStartDate = nextPeriodStartDate
        self.nextPeriodEndDate = nextPeriodEndDate
        self.isPredicted = isPredicted
    }
}
