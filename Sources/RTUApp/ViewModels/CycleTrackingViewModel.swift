import Foundation

public enum CalendarDayState: Equatable, Sendable {
    case normal
    case recorded
    case predicted
    case selected
}

public struct CalendarDayItem: Identifiable, Equatable, Sendable {
    public let id: Date
    public var date: Date
    public var dayNumber: Int
    public var state: CalendarDayState

    public init(date: Date, dayNumber: Int, state: CalendarDayState) {
        self.id = date
        self.date = date
        self.dayNumber = dayNumber
        self.state = state
    }
}

public final class CycleTrackingViewModel: ObservableObject {
    @Published public var lastPeriodStartDate: Date
    @Published public var typicalPeriodLengthDays: Int
    @Published public var typicalCycleLengthDays: Int
    @Published public var newPeriodStartDate: Date
    @Published public var selectedCalendarDate: Date

    public let store: CycleStore

    public init(store: CycleStore, now: Date = Date()) {
        self.store = store
        let initialDate = store.calendar.startOfDay(for: now)
        self.lastPeriodStartDate = store.profile?.lastPeriodStartDate ?? initialDate
        self.typicalPeriodLengthDays = store.profile?.typicalPeriodLengthDays ?? 5
        self.typicalCycleLengthDays = store.profile?.typicalCycleLengthDays ?? 28
        self.newPeriodStartDate = initialDate
        self.selectedCalendarDate = initialDate
    }

    public var calendarEntries: [CycleCalendarEntry] {
        store.cycleCalendarEntries()
    }

    public var hasRecords: Bool {
        !store.periodRecords.isEmpty
    }

    public var visibleMonthTitle: String {
        selectedCalendarDate.formatted(.dateTime.month(.wide).year())
    }

    public var selectedCalendarDateLabel: String {
        selectedCalendarDate.formatted(.dateTime.day().month(.wide).year())
    }

    public func visibleCalendarDays() -> [CalendarDayItem] {
        let calendar = store.calendar
        guard let monthInterval = calendar.dateInterval(of: .month, for: selectedCalendarDate),
              let dayRange = calendar.range(of: .day, in: .month, for: selectedCalendarDate) else {
            return []
        }

        return dayRange.compactMap { day in
            guard let date = calendar.date(byAdding: .day, value: day - 1, to: monthInterval.start) else {
                return nil
            }

            return CalendarDayItem(
                date: date,
                dayNumber: day,
                state: calendarDayState(for: date)
            )
        }
    }

    public func selectCalendarDay(_ date: Date) {
        let startOfDay = store.calendar.startOfDay(for: date)
        selectedCalendarDate = startOfDay
        newPeriodStartDate = startOfDay
    }

    @discardableResult
    public func addPeriodRecordFromSelectedCalendarDay() -> PeriodRecord {
        newPeriodStartDate = selectedCalendarDate
        return addPeriodRecord()
    }

    public func calendarDayState(for date: Date) -> CalendarDayState {
        let calendar = store.calendar
        let day = calendar.startOfDay(for: date)

        if calendar.isDate(day, inSameDayAs: selectedCalendarDate) {
            return .selected
        }

        if store.periodRecords.contains(where: { calendar.isDate($0.startDate, inSameDayAs: day) }) {
            return .recorded
        }

        if store.cycleCalendarEntries(from: selectedCalendarDate).contains(where: { entry in
            entry.kind == .predicted &&
                day >= calendar.startOfDay(for: entry.startDate) &&
                day <= calendar.startOfDay(for: entry.endDate)
        }) {
            return .predicted
        }

        return .normal
    }

    public func saveProfile() {
        if store.profile == nil {
            store.setupProfile(
                lastPeriodStartDate: lastPeriodStartDate,
                typicalPeriodLengthDays: typicalPeriodLengthDays,
                typicalCycleLengthDays: typicalCycleLengthDays
            )
        } else {
            store.updateProfile(
                typicalPeriodLengthDays: typicalPeriodLengthDays,
                typicalCycleLengthDays: typicalCycleLengthDays
            )
        }
    }

    @discardableResult
    public func addPeriodRecord() -> PeriodRecord {
        store.addPeriodRecord(startDate: newPeriodStartDate)
    }

    public func editPeriodRecord(id: UUID, startDate: Date) {
        store.editPeriodRecord(id: id, startDate: startDate)
    }

    public func removePeriodRecords(at offsets: IndexSet) {
        for index in offsets {
            let record = store.periodRecords[index]
            store.removePeriodRecord(id: record.id)
        }
    }
}
