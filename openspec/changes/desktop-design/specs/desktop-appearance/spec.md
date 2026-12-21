## ADDED Requirements

### Requirement: Cross-platform desktop foundations
The design system SHALL share light and dark semantic colors and grid metrics between its CSS and native SwiftUI outputs.

#### Scenario: Update a semantic token
- **WHEN** a contributor changes a source token
- **THEN** the consistency check requires a matching update to the generated Swift file

#### Scenario: Adopt the system on macOS
- **WHEN** a desktop app uses the grid, panels or action style
- **THEN** those components follow the window appearance and use native SwiftUI interaction
