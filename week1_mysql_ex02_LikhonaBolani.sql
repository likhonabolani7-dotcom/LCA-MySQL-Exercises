
SELECT 
    trainee_id, 
    first_name, 
    last_name, 
    email, 
    province 
FROM trainees
ORDER BY last_name ASC;


SELECT 
    course_id, 
    course_name, 
    duration_weeks, 
    facilitator_id 
FROM courses
ORDER BY duration_weeks DESC;


SELECT 
    enrolment_id, 
    trainee_id, 
    course_id, 
    enrolment_date, 
    status 
FROM enrolments
ORDER BY enrolment_date DESC
LIMIT 3;


SELECT 
    trainee_id, 
    first_name, 
    last_name, 
    email, 
    province 
FROM trainees
WHERE province = 'Gauteng';


SELECT 
    trainee_id, 
    first_name, 
    last_name, 
    email, 
    province 
FROM trainees
WHERE first_name LIKE 'L%';

SELECT 
    course_id, 
    course_name, 
    duration_weeks 
FROM courses
WHERE duration_weeks >= 8;


SELECT 
    enrolment_id, 
    trainee_id, 
    course_id, 
    enrolment_date, 
    status 
FROM enrolments
WHERE status = 'Active';



SELECT 
    COUNT(*) AS total_trainees 
FROM trainees;

-- Task 3.2: Calculate the average duration (in weeks) of all available courses
SELECT 
    ROUND(AVG(duration_weeks), 2) AS average_course_duration_weeks 
FROM courses;


SELECT 
    MAX(duration_weeks) AS longest_course_weeks,
    MIN(duration_weeks) AS shortest_course_weeks 
FROM courses;


SELECT 
    course_id, 
    COUNT(*) AS total_enrolments 
FROM enrolments
GROUP BY course_id;



SELECT 
    province, 
    COUNT(trainee_id) AS trainee_count 
FROM trainees
GROUP BY province;


SELECT 
    province, 
    COUNT(trainee_id) AS trainee_count 
FROM trainees
GROUP BY province
HAVING COUNT(trainee_id) > 1;


SELECT 
    status, 
    COUNT(enrolment_id) AS total_count 
FROM enrolments
GROUP BY status;