/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 2
 Question Number: 2.1
 Practical Title: ER Model for a Campus Placement System
*/

-- 1. Entities & Attributes Classification:
-- - Department: dept_id (Key), dept_name (Simple), building (Simple)
-- - Student: student_id (Key), full_name (Composite: first_name + last_name),
--            email (Key/Unique), skills (Multivalued), dob (Simple), age (Derived from dob), dept_id (FK)
-- - Company: company_id (Key), company_name (Simple), industry (Simple), website (Simple)
-- - Job: job_id (Key), company_id (FK), title (Simple), salary_package (Simple), min_cgpa (Simple)
-- - Application: application_id (Key), student_id (FK), job_id (FK), apply_date (Simple), status (Simple)
-- - Interview: interview_id (Key), application_id (FK), round_name (Simple), interview_date (Simple), result (Simple)

-- 2. Relationships, Cardinalities & Participation:
-- - Department (1) --- enrolls --- (N) Student : Total participation of Student.
-- - Company (1) --- posts --- (N) Job : Total participation of Job.
-- - Student (M) --- applies_for --- (N) Job : Resolved using associative entity 'Application'.
-- - Application (1) --- schedules --- (N) Interview : Total participation of Interview.

-- 3. ER to Relational Schema Conversion (PostgreSQL)

CREATE TABLE Department (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(50)
);

CREATE TABLE Student (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    dob DATE NOT NULL,
    cgpa NUMERIC(3,2) CHECK (cgpa BETWEEN 0.00 AND 10.00),
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);

-- Separate table to resolve Multivalued attribute (skills)
CREATE TABLE Student_Skills (
    student_id INT NOT NULL REFERENCES Student(student_id) ON DELETE CASCADE,
    skill_name VARCHAR(50) NOT NULL,
    PRIMARY KEY (student_id, skill_name)
);

CREATE TABLE Company (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL UNIQUE,
    industry VARCHAR(80),
    website VARCHAR(150)
);

CREATE TABLE Job (
    job_id SERIAL PRIMARY KEY,
    company_id INT NOT NULL REFERENCES Company(company_id) ON DELETE CASCADE,
    title VARCHAR(100) NOT NULL,
    salary_package NUMERIC(10,2) CHECK (salary_package > 0),
    min_cgpa NUMERIC(3,2) DEFAULT 6.00
);

-- Associative table resolving M:N relationship between Student and Job
CREATE TABLE Application (
    application_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES Student(student_id) ON DELETE CASCADE,
    job_id INT NOT NULL REFERENCES Job(job_id) ON DELETE CASCADE,
    apply_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'Applied' CHECK (status IN ('Applied', 'Shortlisted', 'Rejected', 'Selected')),
    UNIQUE (student_id, job_id)
);

CREATE TABLE Interview (
    interview_id SERIAL PRIMARY KEY,
    application_id INT NOT NULL REFERENCES Application(application_id) ON DELETE CASCADE,
    round_name VARCHAR(50) NOT NULL,
    interview_date TIMESTAMP NOT NULL,
    result VARCHAR(20) DEFAULT 'Pending' CHECK (result IN ('Pending', 'Passed', 'Failed'))
);
