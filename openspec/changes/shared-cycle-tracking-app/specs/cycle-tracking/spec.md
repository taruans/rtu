## ADDED Requirements

### Requirement: Cycle profile setup
The system SHALL allow a user to set up cycle tracking with a last period start date, typical period length, and typical cycle length.

#### Scenario: User creates cycle profile
- **WHEN** a user submits a last period start date, typical period length, and typical cycle length
- **THEN** the system stores the user's cycle tracking profile

#### Scenario: User updates cycle profile
- **WHEN** a user changes the typical period length or typical cycle length
- **THEN** the system uses the updated values for future cycle predictions

### Requirement: Period record management
The system SHALL allow a user to add, edit, and remove their own period records.

#### Scenario: User adds period start
- **WHEN** a user records a new period start date
- **THEN** the system adds the date to the user's cycle history

#### Scenario: User edits period record
- **WHEN** a user changes an existing period record
- **THEN** the system updates the cycle history and recalculates affected predictions

#### Scenario: User removes period record
- **WHEN** a user deletes an existing period record
- **THEN** the system removes that record from the user's cycle history

### Requirement: Cycle calendar visibility
The system SHALL show the user their recorded period dates and predicted upcoming period window in a calendar-oriented view.

#### Scenario: User views own cycle calendar
- **WHEN** a user opens their cycle calendar
- **THEN** the system displays recorded period dates and the predicted upcoming period window

#### Scenario: User has no records
- **WHEN** a user opens the cycle calendar without any period records
- **THEN** the system prompts the user to add an initial period start date

### Requirement: Prediction labeling
The system SHALL distinguish predicted dates from user-recorded dates.

#### Scenario: Calendar includes predictions
- **WHEN** the system displays an upcoming period window based on cycle length
- **THEN** the window is labeled as predicted rather than recorded

#### Scenario: User records predicted period
- **WHEN** a user confirms or replaces a predicted period date with an actual record
- **THEN** the system treats the resulting date as user-recorded data
