# Entity–Relationship Design

## Entities
- STUDENT: a person who can register for workshops.
- ORGANIZER: staff/coordinator responsible for events.
- VENUE: physical room or space.
- EVENT: scheduled workshop; SQL table name is `workshop_event`.
- REGISTRATION: associative entity storing student-event registration and status.

## Relationships
| Relationship | Cardinality | Meaning |
|---|---|---|
| ORGANIZER–EVENT | 1:N | One organizer may organize many events; each event has one organizer. |
| VENUE–EVENT | 1:N | One venue may host many events over time; each event uses one venue. |
| STUDENT–REGISTRATION | 1:N | A student may have zero or many registrations; each row belongs to one student. |
| EVENT–REGISTRATION | 1:N | An event may have zero or many registrations; each row belongs to one event. |

STUDENT and EVENT are M:N, resolved through REGISTRATION.

## Relational mapping
| Relation | Primary key | Other constraints |
|---|---|---|
| STUDENT(student_id, student_name, email, department) | student_id | email UNIQUE |
| ORGANIZER(organizer_id, organizer_name, phone) | organizer_id | — |
| VENUE(venue_id, venue_name, seating_capacity) | venue_id | seating_capacity > 0 |
| EVENT(event_id, title, start_time, capacity, delivery_mode, organizer_id, venue_id) | event_id | organizer_id FK; venue_id FK; capacity > 0 |
| REGISTRATION(student_id, event_id, registered_at, status) | (student_id,event_id) | both columns are FKs |

```mermaid
erDiagram
  ORGANIZER ||--o{ WORKSHOP_EVENT : organizes
  VENUE ||--o{ WORKSHOP_EVENT : hosts
  STUDENT ||--o{ REGISTRATION : makes
  WORKSHOP_EVENT ||--o{ REGISTRATION : receives
```

## Modeling notes
- Composite key `(student_id,event_id)` permits one history row per student per event.
- Cancellation updates status; it does not delete the registration.
- Event `capacity` and venue `seating_capacity` are distinct constraints.
- The model has `start_time` but no `end_time`; reliable venue-overlap detection needs an end time or duration.
