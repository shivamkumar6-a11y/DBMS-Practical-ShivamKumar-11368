/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 3
 Question Number: 3.2
 Practical Title: BCNF Decomposition & Lossless Join / Dependency Preservation
*/

-- 1. Problem Scenario:
-- Relation R(student_id, course_name, instructor)
-- Functional Dependencies (FDs):
--   FD1: (student_id, course_name) -> instructor
--   FD2: instructor -> course_name
-- Problem: 'instructor' is NOT a superkey, so R violates Boyce-Codd Normal Form (BCNF).

-- 2. BCNF Decomposition:
-- Split R into two relations based on violating FD (instructor -> course_name):
--   R1(instructor, course_name)  [PK: instructor]
--   R2(student_id, instructor)   [PK: (student_id, instructor)]
-- Verification:
-- - Lossless Join: Common attribute 'instructor' is a key in R1.
-- - Both R1 and R2 are now in BCNF.

-- 3. Implementation in PostgreSQL

CREATE TABLE Instructor_Course (
    instructor VARCHAR(100) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

CREATE TABLE Student_Instructor (
    student_id INT NOT NULL,
    instructor VARCHAR(100) NOT NULL REFERENCES Instructor_Course(instructor),
    PRIMARY KEY (student_id, instructor)
);

-- 4. Sample Data Insertion
INSERT INTO Instructor_Course (instructor, course_name) VALUES
('Dr. Sharma', 'DBMS'),
('Dr. Verma', 'Operating Systems'),
('Dr. Gupta', 'DBMS');

INSERT INTO Student_Instructor (student_id, instructor) VALUES
(101, 'Dr. Sharma'),
(102, 'Dr. Verma'),
(103, 'Dr. Gupta');

-- 5. Lossless Join Query (Reconstructing Original Relation)
SELECT si.student_id, ic.course_name, si.instructor
FROM Student_Instructor si
JOIN Instructor_Course ic ON si.instructor = ic.instructor;
