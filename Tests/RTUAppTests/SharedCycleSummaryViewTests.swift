import SwiftUI
import RTUApp

struct SharedCycleSummaryViewTests {
    @MainActor
    static func runAll() throws {
        try testSharedCycleSummaryViewCanRenderLimitedSummaryModel()
        try testSharedCycleSummaryViewCanRenderNoAccessState()
    }

    @MainActor
    private static func testSharedCycleSummaryViewCanRenderLimitedSummaryModel() throws {
        let summary = SharedCycleSummary(
            ownerUserID: UUID(),
            nextPeriodStartDate: TestDates.date(2026, 5, 29),
            nextPeriodEndDate: TestDates.date(2026, 6, 2),
            isPredicted: true
        )

        let view = SharedCycleSummaryView(friendName: "Ece", summary: summary)

        try expect(view.summary == summary, "view holds limited summary")
        try expect(summary.nextPeriodStartDate == TestDates.date(2026, 5, 29), "summary exposes timing")
        try expect(summary.isPredicted, "summary labels prediction state")
    }

    @MainActor
    private static func testSharedCycleSummaryViewCanRenderNoAccessState() throws {
        let view = SharedCycleSummaryView(friendName: "Ece", summary: nil)

        try expect(view.summary == nil, "view supports no-access state")
    }
}
