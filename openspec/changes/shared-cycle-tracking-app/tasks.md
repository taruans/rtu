## 1. Data Model and Foundations

- [x] 1.1 Create native iOS project structure for a Swift/SwiftUI application
- [x] 1.2 Define user cycle profile fields for last period start date, typical period length, and typical cycle length
- [x] 1.3 Define period record storage for adding, editing, and removing user-owned period dates
- [x] 1.4 Define friend relationship and cycle sharing permission records
- [x] 1.5 Add authorization checks that separate owner access from shared friend access

## 2. Cycle Tracking

- [x] 2.1 Build native SwiftUI cycle profile setup and update flow
- [x] 2.2 Build native SwiftUI period record add, edit, and delete flow
- [x] 2.3 Implement predicted upcoming period calculation from recorded dates and cycle length
- [x] 2.4 Build iOS calendar-oriented view for recorded and predicted cycle dates
- [x] 2.5 Label predicted dates distinctly from user-recorded dates

## 3. Cycle Sharing

- [x] 3.1 Build native SwiftUI friend-only sharing selection flow
- [x] 3.2 Ensure new friends do not receive automatic cycle access
- [x] 3.3 Build active sharing permissions list in sharing settings
- [x] 3.4 Build revoke flow that immediately removes friend access
- [x] 3.5 Build native SwiftUI shared cycle summary view for authorized friends
- [x] 3.6 Prevent shared access to full cycle history

## 4. Verification

- [x] 4.1 Add iOS unit tests for cycle profile setup, updates, and prediction recalculation
- [x] 4.2 Add tests for period record create, edit, and delete behavior
- [x] 4.3 Add tests for friend-only sharing permission creation and revocation
- [x] 4.4 Add tests that unauthorized users cannot access shared cycle summaries
- [x] 4.5 Add iOS UI tests that shared views expose only the limited cycle summary
