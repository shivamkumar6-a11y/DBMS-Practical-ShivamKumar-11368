/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 2
 Question Number: 2.2
 Practical Title: Enhanced ER (EER) Model for a Library Management System
*/

-- 1. Generalization / Specialization Hierarchy:
-- - Supertype: Library_Item (item_id, title, publisher, publication_year, total_copies)
-- - Subtypes (Disjoint & Total Specialization):
--   * Book (item_id FK, isbn, author, genre)
--   * Journal (item_id FK, issn, volume_no, issue_no)
--   * Digital_Media (item_id FK, format, file_size_mb, duration_mins)

-- 2. Other Core Entities & Relationships:
-- - Member (member_id, full_name, email, member_type, join_date)
-- - Loan (loan_id, member_id FK, item_id FK, issue_date, due_date, return_date)
-- - Fine (fine_id, loan_id FK, amount, paid_status)

-- 3. EER to Relational Schema Implementation (PostgreSQL)

CREATE TABLE Library_Item (
    item_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    publisher VARCHAR(100),
    publication_year INT CHECK (publication_year >= 1900),
    item_type VARCHAR(20) NOT NULL CHECK (item_type IN ('Book', 'Journal', 'Digital_Media')),
    total_copies INT DEFAULT 1 CHECK (total_copies >= 0)
);

CREATE TABLE Book (
    item_id INT PRIMARY KEY REFERENCES Library_Item(item_id) ON DELETE CASCADE,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50)
);

CREATE TABLE Journal (
    item_id INT PRIMARY KEY REFERENCES Library_Item(item_id) ON DELETE CASCADE,
    issn VARCHAR(20) UNIQUE NOT NULL,
    volume_no INT NOT NULL,
    issue_no INT NOT NULL
);

CREATE TABLE Digital_Media (
    item_id INT PRIMARY KEY REFERENCES Library_Item(item_id) ON DELETE CASCADE,
    media_format VARCHAR(20) NOT NULL,
    file_size_mb NUMERIC(8,2) CHECK (file_size_mb > 0),
    duration_mins INT
);

CREATE TABLE Member (
    member_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    member_type VARCHAR(20) CHECK (member_type IN ('Student', 'Faculty', 'Staff')),
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE Loan (
    loan_id SERIAL PRIMARY KEY,
    member_id INT NOT NULL REFERENCES Member(member_id),
    item_id INT NOT NULL REFERENCES Library_Item(item_id),
    issue_date DATE DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    return_date DATE,
    CHECK (due_date >= issue_date)
);

CREATE TABLE Fine (
    fine_id SERIAL PRIMARY KEY,
    loan_id INT NOT NULL UNIQUE REFERENCES Loan(loan_id) ON DELETE CASCADE,
    amount NUMERIC(8,2) NOT NULL CHECK (amount >= 0),
    paid_status VARCHAR(20) DEFAULT 'Unpaid' CHECK (paid_status IN ('Unpaid', 'Paid'))
);
