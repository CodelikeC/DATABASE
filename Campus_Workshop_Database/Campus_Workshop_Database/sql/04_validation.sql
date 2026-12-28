USE campus_workshop;

-- A: Expected table counts: 24 students, 4 organizers, 4 venues, 8 events, 40 registrations.
SELECT 'student' table_name,COUNT(*) row_count FROM student
UNION ALL SELECT 'organizer',COUNT(*) FROM organizer
UNION ALL SELECT 'venue',COUNT(*) FROM venue
UNION ALL SELECT 'workshop_event',COUNT(*) FROM workshop_event
UNION ALL SELECT 'registration',COUNT(*) FROM registration;

-- B: Active and historical registrations per event.
SELECT e.event_id,e.title,e.capacity,
       COUNT(CASE WHEN r.status='registered' THEN 1 END) active_count,
       COUNT(r.student_id) history_rows
FROM workshop_event e LEFT JOIN registration r ON r.event_id=e.event_id
GROUP BY e.event_id,e.title,e.capacity ORDER BY e.event_id;

-- C: Expected zero rows: event capacity must fit venue seating.
SELECT e.event_id,e.capacity,v.venue_name,v.seating_capacity
FROM workshop_event e JOIN venue v ON v.venue_id=e.venue_id
WHERE e.capacity>v.seating_capacity;

-- D: Expected student 1024, with no registration history.
SELECT s.student_id,s.student_name
FROM student s LEFT JOIN registration r ON r.student_id=s.student_id
WHERE r.student_id IS NULL;

-- E: Expected event 208, with no registration history.
SELECT e.event_id,e.title
FROM workshop_event e LEFT JOIN registration r ON r.event_id=e.event_id
WHERE r.event_id IS NULL;

-- F: Expected five cancelled rows retained in history.
SELECT * FROM registration WHERE status='cancelled';

-- G: Expected zero rows: duplicate student-event pairs.
SELECT student_id,event_id,COUNT(*) duplicate_count
FROM registration GROUP BY student_id,event_id HAVING COUNT(*)>1;

-- H: Expected zero rows: active registration count exceeds event capacity.
SELECT e.event_id,e.capacity,
       COUNT(CASE WHEN r.status='registered' THEN 1 END) active_count
FROM workshop_event e LEFT JOIN registration r ON r.event_id=e.event_id
GROUP BY e.event_id,e.capacity
HAVING active_count>e.capacity;

-- I: List all constraints in the selected database.
SELECT TABLE_NAME,CONSTRAINT_NAME,CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA=DATABASE()
ORDER BY TABLE_NAME,CONSTRAINT_TYPE;
