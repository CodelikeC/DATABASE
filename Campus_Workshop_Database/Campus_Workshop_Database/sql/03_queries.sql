USE campus_workshop;

-- Q1: Events with organizer and venue.
SELECT e.event_id,e.title,e.start_time,o.organizer_name,v.venue_name,e.delivery_mode
FROM workshop_event e
JOIN organizer o ON o.organizer_id=e.organizer_id
JOIN venue v ON v.venue_id=e.venue_id
ORDER BY e.start_time;

-- Q2: Active registration count per student, including zero.
SELECT s.student_id,s.student_name,
       COUNT(CASE WHEN r.status='registered' THEN 1 END) AS active_count
FROM student s LEFT JOIN registration r ON r.student_id=s.student_id
GROUP BY s.student_id,s.student_name
ORDER BY s.student_id;

-- Q3: Events without active registrations.
SELECT e.event_id,e.title
FROM workshop_event e
WHERE NOT EXISTS (
  SELECT 1 FROM registration r
  WHERE r.event_id=e.event_id AND r.status='registered'
);

-- Q4: Events with more than three active registrations.
SELECT e.event_id,e.title,COUNT(*) AS active_count
FROM workshop_event e JOIN registration r ON r.event_id=e.event_id
WHERE r.status='registered'
GROUP BY e.event_id,e.title
HAVING COUNT(*)>3;

-- Q5: Students registered in an active event run by organizer 1.
SET @organizer_id=1;
SELECT DISTINCT s.student_id,s.student_name
FROM student s
JOIN registration r ON r.student_id=s.student_id
JOIN workshop_event e ON e.event_id=r.event_id
WHERE e.organizer_id=@organizer_id AND r.status='registered';

-- Q6: Students above average active registrations, counting zero-activity students.
WITH student_counts AS (
  SELECT s.student_id,s.student_name,
         COUNT(CASE WHEN r.status='registered' THEN 1 END) AS active_count
  FROM student s LEFT JOIN registration r ON r.student_id=s.student_id
  GROUP BY s.student_id,s.student_name
)
SELECT student_id,student_name,active_count
FROM student_counts
WHERE active_count>(SELECT AVG(active_count) FROM student_counts);

-- Q7: Number of events and total event capacity by delivery mode.
SELECT delivery_mode,COUNT(*) AS event_count,SUM(capacity) AS total_capacity
FROM workshop_event
GROUP BY delivery_mode;

-- Q8: Cancel a registration but preserve the row; rollback demo restores it.
START TRANSACTION;
UPDATE registration SET status='cancelled'
WHERE student_id=1001 AND event_id=201;
SELECT * FROM registration WHERE student_id=1001 AND event_id=201;
ROLLBACK;
