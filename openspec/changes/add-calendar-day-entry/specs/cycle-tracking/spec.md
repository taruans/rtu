## ADDED Requirements

### Requirement: Opening calendar day entry
The system SHALL show an interactive calendar area on the opening cycle tracking page that allows the user to select a day for a new period record.

#### Scenario: User sees calendar on opening page
- **WHEN** a user opens the cycle tracking page
- **THEN** the system displays a calendar area as part of the opening page content

#### Scenario: User selects a calendar day
- **WHEN** a user taps a day in the calendar area
- **THEN** the system marks that day as selected for new period entry

#### Scenario: User creates record from selected day
- **WHEN** a user confirms adding a period record after selecting a calendar day
- **THEN** the system creates a period record using the selected calendar day as the start date

### Requirement: Calendar day state visibility
The system SHALL visually distinguish recorded, predicted, and selected days in the opening calendar area.

#### Scenario: Calendar contains recorded day
- **WHEN** the calendar area includes a day with an existing period record
- **THEN** the system marks that day as recorded

#### Scenario: Calendar contains predicted day
- **WHEN** the calendar area includes a predicted upcoming period day
- **THEN** the system marks that day as predicted

#### Scenario: Calendar contains selected day
- **WHEN** the user selects a day in the calendar area
- **THEN** the system marks that day as selected
