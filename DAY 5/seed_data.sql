USE TMS_DB;
GO

-- 1. Insert 5+ Learners
INSERT INTO Learner (learner_id, full_name, email, phone) VALUES
(101, 'Amit Sharma', 'amit@example.com', '9876543210'),
(102, 'Nisha Verma', 'nisha@example.com', '9876543211'),
(103, 'Ravi Kumar', 'ravi@example.com', '9876543212'),
(104, 'Priya Nair', 'priya@example.com', '9876543213'),
(105, 'Karan Singh', 'karan@example.com', '9876543214');

-- 2. Insert 3+ Courses
INSERT INTO Course (course_id, course_name, category, duration_hours, fee) VALUES
(1, 'Python Basics', 'Programming', 40, 5000.00),
(2, 'Java Foundations', 'Programming', 45, 5500.00),
(3, 'SQL & Databases', 'Data', 30, 4000.00);

-- 3. Insert 3+ Trainers
INSERT INTO Trainer (trainer_id, full_name, email, specialization) VALUES
(201, 'Bhavna Patel', 'bhavna@example.com', 'Python & Data Science'),
(202, 'Amitabh Joshi', 'amitabh@example.com', 'Java & Spring Boot'),
(203, 'Meera Krishnan', 'meera@example.com', 'SQL Server & MongoDB');

-- 4. Insert 3+ Batches
INSERT INTO Batch (batch_id, batch_name, course_id, trainer_id, start_date, max_capacity) VALUES
(301, 'PY-B1', 1, 201, '2026-12-14', 30),
(302, 'JV-B1', 2, 202, '2026-12-15', 25),
(303, 'SQ-B1', 3, 203, '2026-12-16', 25);

-- 5. Insert 5+ Enrollments
INSERT INTO Enrollment (enrollment_id, learner_id, batch_id, enrollment_date) VALUES
(401, 101, 301, '2026-12-10'),
(402, 102, 301, '2026-12-10'),
(403, 103, 302, '2026-12-11'),
(404, 104, 303, '2026-12-11'),
(405, 105, 301, '2026-12-12');

-- 6. Insert Attendance Records
INSERT INTO Attendance (attendance_id, enrollment_id, attendance_date, status) VALUES
(501, 401, '2026-12-14', 'Present'),
(502, 401, '2026-12-15', 'Present'),
(503, 402, '2026-12-14', 'Present'),
(504, 402, '2026-12-16', 'Absent'),
(505, 403, '2026-12-15', 'Present');

-- 7. Insert Assessment Scores
INSERT INTO Assessment_Score (score_id, enrollment_id, assessment_name, score) VALUES
(601, 401, 'Module 1 Quiz', 88.50),
(602, 402, 'Module 1 Quiz', 92.00),
(603, 403, 'Module 1 Quiz', 79.00),
(604, 404, 'SQL Basics Test', 85.00),
(605, 405, 'Module 1 Quiz', 74.50);

-- ==========================================
-- Practical Operations Queries
-- ==========================================

-- 8. Display all records using SELECT
SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;

-- 9. Retrieve learners using WHERE condition
SELECT learner_id, full_name, email
FROM Learner
WHERE is_active = 1 AND full_name LIKE 'A%';

-- 10. Update one learner record
UPDATE Learner
SET phone = '9999988888'
WHERE learner_id = 101;

-- 11. Delete one record that has no dependent records (insert a temp learner first, then delete)
INSERT INTO Learner (learner_id, full_name, email) VALUES (106, 'Temp User', 'temp@example.com');
DELETE FROM Learner WHERE learner_id = 106;

-- 12. JOIN query: learner name, course name, batch name, and trainer name
SELECT
    l.full_name AS learner_name,
    c.course_name,
    b.batch_name,
    t.full_name AS trainer_name
FROM Enrollment e
INNER JOIN Learner l ON e.learner_id = l.learner_id
INNER JOIN Batch b ON e.batch_id = b.batch_id
INNER JOIN Course c ON b.course_id = c.course_id
INNER JOIN Trainer t ON b.trainer_id = t.trainer_id;

-- 13. Query to display attendance and assessment details
SELECT
    l.full_name AS learner_name,
    b.batch_name,
    a.attendance_date,
    a.status AS attendance_status,
    s.assessment_name,
    s.score
FROM Enrollment e
INNER JOIN Learner l ON e.learner_id = l.learner_id
INNER JOIN Batch b ON e.batch_id = b.batch_id
LEFT JOIN Attendance a ON e.enrollment_id = a.enrollment_id
LEFT JOIN Assessment_Score s ON e.enrollment_id = s.enrollment_id;

-- 14. Deliberately invalid Foreign Key insertion (capture the error screenshot!)
INSERT INTO Enrollment (enrollment_id, learner_id, batch_id)
VALUES (999, 9999, 301);
-- Expected Error: The INSERT statement conflicted with the FOREIGN KEY constraint.
GO