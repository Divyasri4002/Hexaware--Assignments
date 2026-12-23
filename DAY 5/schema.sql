-- ==========================================
-- Day 5: TMS SQL Server Database Schema
-- ==========================================
CREATE DATABASE TMS_DB;
GO

USE TMS_DB;
GO

-- 1. Learner Table
CREATE TABLE Learner (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NULL,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 2. Course Table
CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    duration_hours INT NOT NULL CHECK (duration_hours > 0),
    fee DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (fee >= 0)
);

-- 3. Trainer Table
CREATE TABLE Trainer (
    trainer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    specialization VARCHAR(100) NOT NULL
);

-- 4. Batch Table
CREATE TABLE Batch (
    batch_id INT PRIMARY KEY,
    batch_name VARCHAR(50) NOT NULL UNIQUE,
    course_id INT NOT NULL,
    trainer_id INT NOT NULL,
    start_date DATE NOT NULL,
    max_capacity INT NOT NULL CHECK (max_capacity > 0),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    FOREIGN KEY (trainer_id) REFERENCES Trainer(trainer_id)
);

-- 5. Enrollment Table
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY,
    learner_id INT NOT NULL,
    batch_id INT NOT NULL,
    enrollment_date DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    status VARCHAR(20) NOT NULL DEFAULT 'Active' CHECK (status IN ('Active', 'Completed', 'Dropped')),
    CONSTRAINT UQ_Learner_Batch UNIQUE (learner_id, batch_id),
    FOREIGN KEY (learner_id) REFERENCES Learner(learner_id),
    FOREIGN KEY (batch_id) REFERENCES Batch(batch_id)
);

-- 6. Attendance Table
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(10) NOT NULL CHECK (status IN ('Present', 'Absent')),
    CONSTRAINT UQ_Enrollment_Date UNIQUE (enrollment_id, attendance_date),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id)
);

-- 7. Assessment_Score Table
CREATE TABLE Assessment_Score (
    score_id INT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    assessment_name VARCHAR(100) NOT NULL,
    score DECIMAL(5, 2) NOT NULL CHECK (score >= 0 AND score <= 100),
    assessed_at DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id)
);
GO