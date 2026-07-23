
USE edutrack_sa;



SELECT 
    e.enrolment_id,
    CONCAT(t.first_name, ' ', t.last_name) AS trainee_name,
    t.email AS trainee_email,
    c.course_name,
    c.duration_weeks,
    e.enrolment_date,
    e.status
FROM enrolments e
INNER JOIN trainees t ON e.trainee_id = t.trainee_id
INNER JOIN courses c  ON e.course_id = c.course_id;


SELECT 
    c.course_id,
    c.course_name,
    c.duration_weeks,
    CONCAT(f.first_name, ' ', f.last_name) AS facilitator_name,
    f.email AS facilitator_email
FROM courses c
INNER JOIN facilitators f ON c.facilitator_id = f.facilitator_id;



SELECT 
    CONCAT(t.first_name, ' ', t.last_name) AS trainee_name,
    t.province,
    c.course_name,
    e.status AS enrolment_status
FROM trainees t
LEFT JOIN enrolments e ON t.trainee_id = e.trainee_id
LEFT JOIN courses c    ON e.course_id = c.course_id;


SELECT 
    c.course_id,
    c.course_name,
    c.duration_weeks,
    CONCAT(t.first_name, ' ', t.last_name) AS trainee_name,
    e.status
FROM enrolments e
RIGHT JOIN courses c ON e.course_id = c.course_id
LEFT JOIN trainees t ON e.trainee_id = t.trainee_id;



UPDATE trainees
SET province = 'Western Cape'
WHERE email = 'keanu.p@yahoo.com';


UPDATE enrolments
SET status = 'Completed'
WHERE trainee_id = 1 AND course_id = 1;


DELETE FROM enrolments
WHERE status = 'Withdrawn'
ORDER BY enrolment_date ASC
LIMIT 1;



SELECT 
    c.course_id,
    c.course_name,
    c.duration_weeks,
    COUNT(e.enrolment_id) AS total_active_enrolments
FROM courses c
INNER JOIN enrolments e ON c.course_id = e.course_id
WHERE e.status = 'Active' 
  AND c.duration_weeks >= 8
GROUP BY c.course_id, c.course_name, c.duration_weeks
HAVING COUNT(e.enrolment_id) >= 1
ORDER BY total_active_enrolments DESC;



SELECT 
    f.facilitator_id,
    CONCAT(f.first_name, ' ', f.last_name) AS facilitator_name,
    COUNT(e.trainee_id) AS total_trainees_taught
FROM facilitators f
JOIN courses c    ON f.facilitator_id = c.facilitator_id
JOIN enrolments e ON c.course_id = e.course_id
WHERE e.status IN ('Active', 'Completed')
GROUP BY f.facilitator_id, f.first_name, f.last_name
ORDER BY total_trainees_taught DESC
LIMIT 1;


INSERT INTO facilitators (first_name, last_name, email, phone) 
VALUES ('Nandipha', 'Mthembu', 'nandipha.m@edutrack.co.za', '0819998877');


INSERT INTO courses (course_name, duration_weeks, facilitator_id) 
VALUES ('AI & Machine Learning Foundations', 10, LAST_INSERT_ID());


INSERT INTO enrolments (trainee_id, course_id, enrolment_date, status) 
VALUES 
(2, LAST_INSERT_ID(), '2026-07-01', 'Active'),
(3, LAST_INSERT_ID(), '2026-07-01', 'Active');


SELECT 
    t.trainee_id,
    CONCAT(t.first_name, ' ', t.last_name) AS trainee_name,
    t.email,
    COUNT(e.course_id) AS total_enrolled_courses
FROM trainees t
JOIN enrolments e ON t.trainee_id = e.trainee_id
GROUP BY t.trainee_id, t.first_name, t.last_name, t.email
HAVING COUNT(e.course_id) > 1;