# Database Design Rationale

## Functional dependencies
- `student_id -> student_name, email, department`
- `email -> student_id, student_name, department` (UNIQUE)
- `organizer_id -> organizer_name, phone`
- `venue_id -> venue_name, seating_capacity`
- `event_id -> title, start_time, capacity, delivery_mode, organizer_id, venue_id`
- `(student_id,event_id) -> registered_at, status`

## Normalization
**1NF:** every field contains an atomic value. Event registrations are rows, not comma-separated lists.

**2NF:** single-column-key tables satisfy 2NF. In REGISTRATION, `registered_at` and `status` depend on the full composite key `(student_id,event_id)`.

**3NF:** organizer, venue and student descriptions are stored in their own tables rather than duplicated in EVENT or REGISTRATION.

## Integrity constraints
| Rule | Implementation |
|---|---|
| Unique student identity | PRIMARY KEY |
| Unique email | UNIQUE |
| Event must reference an organizer and venue | NOT NULL + FOREIGN KEY |
| Registration must reference a real student and event | FOREIGN KEYs |
| One registration row per student/event | Composite PRIMARY KEY |
| Positive capacities | CHECK |
| Allowed delivery modes/statuses | CHECK |

## Business rules beyond simple CHECK constraints
- `event.capacity <= venue.seating_capacity` compares two tables. A MySQL CHECK cannot query another table; enforce through application/transaction or a trigger.
- Active registrations must not exceed event capacity. A production workflow should use a transaction and lock the event row (e.g. `SELECT ... FOR UPDATE`) before counting and inserting, preventing concurrent overbooking.
- Venue overlap cannot be checked with only `start_time`; add `end_time` or duration.

## Assumptions
- Each event has one organizer and one venue.
- Each student has one primary email.
- Delivery modes: `lab`, `studio`, `clinic`.
- Registration statuses: `registered`, `cancelled`.
- Cancelled rows retain the composite key; re-registration updates the existing row back to `registered`.
- Target: MySQL 8.0.16+ with InnoDB.

## Index rationale
- PK/UNIQUE indexes support identity and uniqueness.
- `workshop_event(start_time)` supports chronological listings.
- `registration(event_id,status)` supports event counts.
- `registration(student_id,status)` supports student summaries.
