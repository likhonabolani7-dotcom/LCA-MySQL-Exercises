

CREATE DATABASE IF NOT EXISTS edutrack_sa;
USE edutrack_sa;


DROP TABLE IF EXISTS enrolments;
DROP TABLE IF EXISTS trainees;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS facilitators;



CREATE TABLE facilitators (
    facilitator_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name     VARCHAR(50) NOT NULL,
    last_name      VARCHAR(50) NOT NULL,
    email          VARCHAR(100) UNIQUE NOT NULL,
    phone          VARCHAR(15)
);

CREATE TABLE courses (
    course_id      INT AUTO_INCREMENT PRIMARY KEY,
    course_name    VARCHAR(100) NOT NULL,
    duration_weeks INT NOT NULL,
    facilitator_id INT,
    CONSTRAINT fk_courses_facilitators 
        FOREIGN KEY (facilitator_id) 
        REFERENCES facilitators(facilitator_id)
        ON DELETE SET NULL 
        ON UPDATE CASCADE
);


CREATE TABLE trainees (
    trainee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    email      VARCHAR(100) UNIQUE NOT NULL,
    province   VARCHAR(50) NOT NULL
);


CREATE TABLE enrolments (
    enrolment_id   INT AUTO_INCREMENT PRIMARY KEY,
    trainee_id     INT NOT NULL,
    course_id      INT NOT NULL,
    enrolment_date DATE NOT NULL,
    status         ENUM('Active', 'Completed', 'Withdrawn') DEFAULT 'Active',
    CONSTRAINT fk_enrolments_trainees 
        FOREIGN KEY (trainee_id) 
        REFERENCES trainees(trainee_id)
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    CONSTRAINT fk_enrolments_courses 
        FOREIGN KEY (course_id) 
        REFERENCES courses(course_id)
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);



INSERT INTO facilitators (first_name, last_name, email, phone) VALUES
('Sipho', 'Dlamini', 'sipho.dlamini@edutrack.co.za', '0821234567'),
('Anika', 'Van der Merwe', 'anika.vdm@edutrack.co.za', '0719876543'),
('Thabo', 'Mokoena', 'thabo.mokoena@edutrack.co.za', '0835551234'),
('Priya', 'Naidoo', 'priya.naidoo@edutrack.co.za', '0842229876');


INSERT INTO courses (course_name, duration_weeks, facilitator_id) VALUES
('Full-Stack Web Development', 12, 1),
('Data Analytics Essentials', 8, 2),
('Cybersecurity Fundamentals', 10, 3),
('Cloud Infrastructure & DevOps', 6, 4);


INSERT INTO trainees (first_name, last_name, email, province) VALUES
('Lungile', 'Khumalo', 'lungile.k@gmail.com', 'Western Cape'),
('Keanu', 'Pietersen', 'keanu.p@yahoo.com', 'Gauteng'),
('Zinhle', 'Ndlovu', 'zinhle.ndlovu@outlook.com', 'KwaZulu-Natal'),
('Johan', 'Botha', 'johan.botha@webmail.co.za', 'Eastern Cape');


INSERT INTO enrolments (trainee_id, course_id, enrolment_date, status) VALUES
(1, 1, '2026-01-15', 'Active'),
(2, 2, '2026-02-01', 'Active'),
(3, 1, '2025-09-10', 'Completed'),
(4, 3, '2026-03-01', 'Withdrawn'),
(1, 4, '2026-04-10', 'Active');



SELECT 'Facilitators' AS Table_Name, COUNT(*) AS Total_Rows FROM facilitators
UNION ALL
SELECT 'Courses', COUNT(*) FROM courses
UNION ALL
SELECT 'Trainees', COUNT(*) FROM trainees
UNION ALL
SELECT 'Enrolments', COUNT(*) FROM enrolments;


SELECT 
    e.enrolment_id,
    CONCAT(t.first_name, ' ', t.last_name) AS trainee_name,
    t.province,
    c.course_name,
    c.duration_weeks,
    CONCAT(f.first_name, ' ', f.last_name) AS facilitator_name,
    e.enrolment_date,
    e.status
FROM enrolments e
JOIN trainees t ON e.trainee_id = t.trainee_id
JOIN courses c ON e.course_id = c.course_id
LEFT JOIN facilitators f ON c.facilitator_id = f.facilitator_id
ORDER BY e.enrolment_id;