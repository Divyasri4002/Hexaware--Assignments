
-- Day 7 – Task 2: SQL Server Joins & Subqueries

CREATE DATABASE TMS_Day7_DB;
GO

USE TMS_Day7_DB;
GO
-- PART 1: Create All 7 Tables

CREATE TABLE Learner (
    LearnerID INT PRIMARY KEY,
    LearnerName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    Fee DECIMAL(10, 2) NOT NULL CHECK (Fee > 0)
);

CREATE TABLE Trainer (
    TrainerID INT PRIMARY KEY,
    TrainerName VARCHAR(50) NOT NULL,
    Specialization VARCHAR(50)
);

CREATE TABLE Batch (
    BatchID INT PRIMARY KEY,
    BatchName VARCHAR(50) NOT NULL,
    CourseID INT NOT NULL,
    TrainerID INT NOT NULL,
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    FOREIGN KEY (TrainerID) REFERENCES Trainer(TrainerID)
);

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY,
    LearnerID INT NOT NULL,
    BatchID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    FOREIGN KEY (LearnerID) REFERENCES Learner(LearnerID),
    FOREIGN KEY (BatchID) REFERENCES Batch(BatchID)
);

CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    EnrollmentID INT NOT NULL,
    AttendanceDate DATE NOT NULL,
    Status VARCHAR(10) CHECK (Status IN ('Present', 'Absent')),
    FOREIGN KEY (EnrollmentID) REFERENCES Enrollment(EnrollmentID)
);

CREATE TABLE Assessment_Score (
    ScoreID INT PRIMARY KEY,
    EnrollmentID INT NOT NULL,
    Score INT CHECK (Score BETWEEN 0 AND 100),
    FOREIGN KEY (EnrollmentID) REFERENCES Enrollment(EnrollmentID)
);
GO

-- PART 2: Insert Sample Data

INSERT INTO Learner VALUES
(101, 'Kamyar', 'kamyar@tms.com'),
(102, 'Ayra', 'ayra@tms.com'),
(103, 'Zarmala', 'zarmala@tms.com'),
(104, 'Sarbuland', 'sarbuland@tms.com'),
(105, 'Tariq', 'tariq@tms.com');

INSERT INTO Course VALUES
(1, 'Python', 8000.00),
(2, 'Java', 7000.00),
(3, 'SQL Server', 6000.00),
(4, 'AI & ML', 12000.00);

INSERT INTO Trainer VALUES
(1, 'Ravi', 'Python & AI'),
(2, 'Meena', 'Java'),
(3, 'Kumar', 'Database');

INSERT INTO Batch VALUES
(1, 'PY-Morning', 1, 1),
(2, 'PY-Evening', 1, 1),
(3, 'JV-Morning', 2, 2),
(4, 'SQL-Weekend', 3, 3),
(5, 'AI-Pro', 4, 1);

-- Note: Sarbuland (104) is intentionally NOT enrolled so Query 7 returns a result
INSERT INTO Enrollment VALUES
(1, 101, 1, '2026-12-01'),
(2, 102, 3, '2026-12-02'),
(3, 103, 1, '2026-12-03'),
(4, 105, 5, '2026-12-04'),
(5, 101, 4, '2026-12-05');

INSERT INTO Attendance VALUES
(1, 1, '2026-12-06', 'Present'),
(2, 2, '2026-12-06', 'Present'),
(3, 3, '2026-12-06', 'Absent'),
(4, 4, '2026-12-06', 'Present');

INSERT INTO Assessment_Score VALUES
(1, 1, 85),
(2, 2, 72),
(3, 3, 90),
(4, 4, 85),
(5, 5, 65);
GO

-- PART 3: Task 2

-- 1. Display learner name, enrollment ID and enrollment date using INNER JOIN.
SELECT 
    L.LearnerName, 
    E.EnrollmentID, 
    E.EnrollmentDate
FROM Learner L
INNER JOIN Enrollment E 
    ON L.LearnerID = E.LearnerID;

-- 2. Display course name and total enrollment count using JOIN and GROUP BY.
SELECT 
    C.CourseName, 
    COUNT(E.EnrollmentID) AS Total_Enrollments
FROM Course C
INNER JOIN Batch B 
    ON C.CourseID = B.CourseID
INNER JOIN Enrollment E 
    ON B.BatchID = E.BatchID
GROUP BY C.CourseName;

-- 3. Display batch name with trainer name using Equi Join.
SELECT 
    B.BatchName, 
    T.TrainerName
FROM Batch B, Trainer T
WHERE B.TrainerID = T.TrainerID;

-- 4. Use Self Join to find batches belonging to the same course.
SELECT 
    B1.BatchName AS Batch_1, 
    B2.BatchName AS Batch_2, 
    B1.CourseID
FROM Batch B1
INNER JOIN Batch B2 
    ON B1.CourseID = B2.CourseID 
   AND B1.BatchID < B2.BatchID;

-- 5. Find courses whose fees are greater than the average course fee (single-row subquery).
SELECT 
    CourseID, 
    CourseName, 
    Fee
FROM Course
WHERE Fee > (SELECT AVG(Fee) FROM Course);

-- 6. Find learners who have enrolled using IN.
SELECT 
    LearnerID, 
    LearnerName
FROM Learner
WHERE LearnerID IN (SELECT LearnerID FROM Enrollment);

-- 7. Find learners who have never enrolled using NOT EXISTS.
SELECT 
    L.LearnerID, 
    L.LearnerName
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollment E 
    WHERE E.LearnerID = L.LearnerID
);

-- 8. Find learners whose assessment scores are greater than the overall average score.
SELECT DISTINCT 
    L.LearnerID, 
    L.LearnerName, 
    A.Score
FROM Learner L
INNER JOIN Enrollment E 
    ON L.LearnerID = E.LearnerID
INNER JOIN Assessment_Score A 
    ON E.EnrollmentID = A.EnrollmentID
WHERE A.Score > (SELECT AVG(1.0 * Score) FROM Assessment_Score);

-- 9. Find the highest-fee course using a nested subquery.
SELECT 
    CourseID, 
    CourseName, 
    Fee
FROM Course
WHERE Fee = (
    SELECT MAX(Fee) 
    FROM Course
);
GO