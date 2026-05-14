## ADDED Requirements

### Requirement: Friend-only cycle sharing
The system SHALL allow a user to share cycle information only with accepted friends selected by that user.

#### Scenario: User shares with selected friend
- **WHEN** a user selects an accepted friend and enables cycle sharing
- **THEN** the system grants that friend access to the user's shared cycle summary

#### Scenario: User tries to share with non-friend
- **WHEN** a user attempts to share cycle information with someone who is not an accepted friend
- **THEN** the system prevents the share from being created

### Requirement: Explicit sharing consent
The system SHALL keep cycle sharing disabled unless the user explicitly enables it for a selected friend.

#### Scenario: New friend has no automatic access
- **WHEN** a user adds or accepts a friend
- **THEN** the system does not share cycle information with that friend by default

#### Scenario: User enables sharing intentionally
- **WHEN** a user confirms sharing for a selected friend
- **THEN** the system records an active sharing permission for that friend

### Requirement: Shared cycle summary
The system SHALL show friends only a limited shared cycle summary containing current or upcoming period timing, not the owner's full cycle history.

#### Scenario: Friend views shared cycle
- **WHEN** an authorized friend opens the shared cycle view
- **THEN** the system displays the owner's current or upcoming period timing summary

#### Scenario: Friend requests full history
- **WHEN** an authorized friend attempts to view the owner's full cycle history
- **THEN** the system does not expose full cycle history through the sharing capability

### Requirement: Sharing permission management
The system SHALL allow a user to view and revoke active cycle sharing permissions.

#### Scenario: User views active shares
- **WHEN** a user opens sharing settings
- **THEN** the system lists friends who currently have access to the user's shared cycle summary

#### Scenario: User revokes sharing
- **WHEN** a user revokes sharing for a friend
- **THEN** the system immediately removes that friend's access to the shared cycle summary

### Requirement: Unauthorized access protection
The system SHALL deny shared cycle access to users without an active sharing permission.

#### Scenario: Friend without permission opens shared view
- **WHEN** a friend without active sharing permission requests the user's shared cycle summary
- **THEN** the system denies access

#### Scenario: Formerly authorized friend opens shared view after revocation
- **WHEN** a friend requests the shared cycle summary after sharing has been revoked
- **THEN** the system denies access
