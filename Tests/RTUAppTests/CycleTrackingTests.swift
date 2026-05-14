import RTUApp

struct CycleTrackingTests {
    static func runAll() throws {
        try testCycleProfileSetupAndPredictionRecalculation()
        try testPeriodRecordCreateEditAndDelete()
        try testCalendarEntriesDistinguishRecordedAndPredictedDates()
        try testSelectingCalendarDaySyncsNewRecordDate()
        try testCreatingPeriodRecordFromSelectedCalendarDay()
        try testCalendarDayStateCalculation()
    }

    private static func testCycleProfileSetupAndPredictionRecalculation() throws {
        let store = CycleStore(calendar: TestDates.calendar)
        let startDate = TestDates.date(2026, 5, 1)

        store.setupProfile(
            lastPeriodStartDate: startDate,
            typicalPeriodLengthDays: 5,
            typicalCycleLengthDays: 28
        )

        try expect(store.profile?.lastPeriodStartDate == startDate, "profile stores last period start date")
        try expect(store.profile?.typicalPeriodLengthDays == 5, "profile stores period length")
        try expect(store.profile?.typicalCycleLengthDays == 28, "profile stores cycle length")

        let initialWindow = store.predictedUpcomingPeriodWindow(from: TestDates.date(2026, 5, 2))
        try expect(initialWindow?.start == TestDates.date(2026, 5, 29), "initial prediction start is recalculated")
        try expect(initialWindow?.end == TestDates.date(2026, 6, 2), "initial prediction end is recalculated")

        store.updateProfile(typicalPeriodLengthDays: 4, typicalCycleLengthDays: 30)

        let updatedWindow = store.predictedUpcomingPeriodWindow(from: TestDates.date(2026, 5, 2))
        try expect(updatedWindow?.start == TestDates.date(2026, 5, 31), "updated cycle length changes prediction start")
        try expect(updatedWindow?.end == TestDates.date(2026, 6, 3), "updated period length changes prediction end")
    }

    private static func testPeriodRecordCreateEditAndDelete() throws {
        let store = CycleStore(calendar: TestDates.calendar)
        store.setupProfile(
            lastPeriodStartDate: TestDates.date(2026, 5, 1),
            typicalPeriodLengthDays: 5,
            typicalCycleLengthDays: 28
        )

        let record = store.addPeriodRecord(startDate: TestDates.date(2026, 6, 1))
        try expect(store.periodRecords.contains(where: { $0.id == record.id }), "record is added")

        store.editPeriodRecord(id: record.id, startDate: TestDates.date(2026, 6, 2))
        try expect(
            store.periodRecords.first(where: { $0.id == record.id })?.startDate == TestDates.date(2026, 6, 2),
            "record is edited"
        )

        store.removePeriodRecord(id: record.id)
        try expect(!store.periodRecords.contains(where: { $0.id == record.id }), "record is deleted")
    }

    private static func testCalendarEntriesDistinguishRecordedAndPredictedDates() throws {
        let store = CycleStore(calendar: TestDates.calendar)
        store.setupProfile(
            lastPeriodStartDate: TestDates.date(2026, 5, 1),
            typicalPeriodLengthDays: 5,
            typicalCycleLengthDays: 28
        )

        let entries = store.cycleCalendarEntries(from: TestDates.date(2026, 5, 2))

        try expect(entries.contains(where: { $0.kind == .recorded }), "calendar includes recorded entry")
        try expect(entries.contains(where: { $0.kind == .predicted }), "calendar includes predicted entry")
    }

    private static func testSelectingCalendarDaySyncsNewRecordDate() throws {
        let store = CycleStore(calendar: TestDates.calendar)
        let viewModel = CycleTrackingViewModel(store: store, now: TestDates.date(2026, 5, 1))
        let selectedDate = TestDates.date(2026, 5, 14)

        viewModel.selectCalendarDay(selectedDate)

        try expect(viewModel.selectedCalendarDate == selectedDate, "selected calendar date is stored")
        try expect(viewModel.newPeriodStartDate == selectedDate, "new record date syncs to selected calendar date")
    }

    private static func testCreatingPeriodRecordFromSelectedCalendarDay() throws {
        let store = CycleStore(calendar: TestDates.calendar)
        let viewModel = CycleTrackingViewModel(store: store, now: TestDates.date(2026, 5, 1))
        let selectedDate = TestDates.date(2026, 5, 14)

        viewModel.selectCalendarDay(selectedDate)
        let record = viewModel.addPeriodRecordFromSelectedCalendarDay()

        try expect(record.startDate == selectedDate, "record uses selected calendar date")
        try expect(store.periodRecords.contains(where: { $0.startDate == selectedDate }), "store contains selected date record")
    }

    private static func testCalendarDayStateCalculation() throws {
        let store = CycleStore(calendar: TestDates.calendar)
        store.setupProfile(
            lastPeriodStartDate: TestDates.date(2026, 5, 1),
            typicalPeriodLengthDays: 5,
            typicalCycleLengthDays: 28
        )

        let viewModel = CycleTrackingViewModel(store: store, now: TestDates.date(2026, 5, 10))
        try expect(viewModel.calendarDayState(for: TestDates.date(2026, 5, 1)) == .recorded, "recorded day is marked")
        try expect(viewModel.calendarDayState(for: TestDates.date(2026, 5, 29)) == .predicted, "predicted day is marked")

        viewModel.selectCalendarDay(TestDates.date(2026, 5, 14))
        try expect(viewModel.calendarDayState(for: TestDates.date(2026, 5, 14)) == .selected, "selected day is marked")
    }
}
