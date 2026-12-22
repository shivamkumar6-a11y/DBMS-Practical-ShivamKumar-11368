/*
 Name: Shivam Kumar
 Roll Number: 11368
 Unit Number: Unit 1
 Question Number: 1.1
 Practical Title: University Database Blueprint
*/

-- 1. Database Users & Responsibilities:
-- - DBA (Database Administrator): Schema design, security, backup & recovery, access control.
-- - Faculty: View assigned courses, update student marks/attendance, view student records.
-- - Student: View personal profile, enrolled courses, timetable, and grades.
-- - Examination Cell: Manage exam schedules, verify grades, publish results.

-- 2. Three-Schema Architecture:
-- - External Level (View Level): Student Portal View, Faculty Dashboard View, Exam Cell View.
-- - Conceptual Level (Logical Level): Normalized tables (Department, Student, Course, Enrollment).
-- - Internal Level (Physical Level): B-Tree indexes, storage blocks, disk partitioning.

-- 3. Logical Schema Implementation (PostgreSQL)

CREATE TABLE Department (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(50)
);

CREATE TABLE Student (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dob DATE,
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);

CREATE TABLE Course (
    course_id SERIAL PRIMARY KEY,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0),
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);

CREATE TABLE Enrollment (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES Student(student_id),
    course_id INT NOT NULL REFERENCES Course(course_id),
    semester VARCHAR(20) NOT NULL,
    grade CHAR(2),
    UNIQUE(student_id, course_id, semester)
);

-- 4. External Level Example (Views for Data Independence)
CREATE VIEW Student_Transcript_View AS
SELECT s.student_id, s.full_name, c.course_code, c.title, e.semester, e.grade
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Course c ON e.course_id = c.course_id;

-- 5. Data Independence Notes:
-- - Logical Data Independence: Adding a 'phone_number' column to Student does not break Student_Transcript_View.
-- - Physical Data Independence: Adding an index on Student(email) or changing storage hardware does not affect SQL queries or views.
