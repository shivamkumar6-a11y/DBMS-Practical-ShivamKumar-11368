/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 5
 Question Number: 5.1
 Practical Title: Transactions, ACID Properties & Savepoints
*/

-- 1. Account Table Setup
CREATE TABLE Accounts (
    acc_id SERIAL PRIMARY KEY,
    holder_name VARCHAR(100) NOT NULL,
    balance NUMERIC(12, 2) NOT NULL CHECK (balance >= 0)
);

INSERT INTO Accounts (holder_name, balance) VALUES
('Shivam Kumar', 10000.00),
('Rahul Verma', 5000.00);

-- 2. Successful Transaction (Atomicity & Consistency)
BEGIN;
    UPDATE Accounts SET balance = balance - 2000.00 WHERE holder_name = 'Shivam Kumar';
    UPDATE Accounts SET balance = balance + 2000.00 WHERE holder_name = 'Rahul Verma';
COMMIT;

-- 3. Transaction with SAVEPOINT and ROLLBACK
BEGIN;
    UPDATE Accounts SET balance = balance - 1000.00 WHERE holder_name = 'Shivam Kumar';
    SAVEPOINT sp1;

    -- Mistaken update rolled back to savepoint
    UPDATE Accounts SET balance = balance - 5000.00 WHERE holder_name = 'Shivam Kumar';
    ROLLBACK TO SAVEPOINT sp1;

    UPDATE Accounts SET balance = balance + 1000.00 WHERE holder_name = 'Rahul Verma';
COMMIT;

-- 4. Verify Final Balances
SELECT * FROM Accounts ORDER BY acc_id;
