# Campus Skills Workshop Registration

MySQL database course project. Requires MySQL 8.0.16+ and InnoDB.

## Run order
1. `sql/01_schema.sql`
2. `sql/02_seed.sql`
3. `sql/03_queries.sql`
4. `sql/04_validation.sql`

**Warning:** `01_schema.sql` drops and recreates `campus_workshop`.

## Tables
`student`, `organizer`, `venue`, `workshop_event` (conceptual EVENT), `registration`.

The REGISTRATION table uses `(student_id, event_id)` as a composite primary key. Cancellation updates `status`; it does not delete history.

Cross-table rules such as event capacity <= venue seating capacity, and active registration count <= event capacity, need transaction/application logic; a simple CHECK cannot query another table. Venue-overlap checks also need an `end_time` or duration.
