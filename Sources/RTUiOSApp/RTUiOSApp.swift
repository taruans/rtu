import SwiftUI

@main
struct RTUiOSApp: App {
    var body: some Scene {
        WindowGroup {
            RTURootView(store: previewStore)
        }
    }

    private var previewStore: CycleStore {
        let ownerID = UUID()
        let friendID = UUID()
        let calendar = Calendar.current
        let store = CycleStore(currentUserID: ownerID, calendar: calendar)
        let startDate = calendar.date(byAdding: .day, value: -7, to: Date()) ?? Date()

        store.setupProfile(
            lastPeriodStartDate: startDate,
            typicalPeriodLengthDays: 5,
            typicalCycleLengthDays: 28
        )
        store.addFriend(
            Friend(
                userID: friendID,
                displayName: "Ayse",
                status: .accepted
            )
        )

        return store
    }
}
