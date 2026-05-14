## 1. Calendar State

- [x] 1.1 Add selected calendar date state to `CycleTrackingViewModel`
- [x] 1.2 Add a method that selects a calendar day and syncs it to the new period record date
- [x] 1.3 Add a method that creates a period record from the selected calendar day

## 2. Calendar UI

- [x] 2.1 Replace the passive calendar list section with an opening-page monthly calendar grid
- [x] 2.2 Make each visible calendar day tappable
- [x] 2.3 Show the selected day in the record add confirmation area
- [x] 2.4 Add a confirmation control that creates a record for the selected day

## 3. Day State Presentation

- [x] 3.1 Mark days that already have period records as recorded
- [x] 3.2 Mark predicted upcoming period days as predicted
- [x] 3.3 Mark the currently selected day distinctly from recorded and predicted states
- [x] 3.4 Preserve the empty-state prompt when the user has no records

## 4. Verification

- [x] 4.1 Add tests for selecting a calendar day and syncing the new record date
- [x] 4.2 Add tests for creating a period record from the selected calendar day
- [x] 4.3 Add tests for recorded, predicted, and selected day state calculation
- [x] 4.4 Run Swift test runner and iOS simulator build
