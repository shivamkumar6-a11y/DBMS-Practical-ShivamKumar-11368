/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 5
 Question Number: 5.2
 Practical Title: Concurrency Control, Locking & Transaction Isolation Levels
*/

-- 1. Inventory Table Setup
CREATE TABLE Inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0)
);

INSERT INTO Inventory (product_name, stock) VALUES
('Laptop', 10),
('Keyboard', 25);

-- 2. Isolation Level Example (Preventing Dirty / Non-Repeatable Reads)
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
    SELECT product_name, stock FROM Inventory WHERE product_id = 1;
    UPDATE Inventory SET stock = stock - 1 WHERE product_id = 1;
COMMIT;

-- 3. Row-Level Locking with SELECT ... FOR UPDATE (Pessimistic Locking)
-- Ensures no two concurrent transactions update the same stock row simultaneously
BEGIN;
    SELECT product_name, stock
    FROM Inventory
    WHERE product_id = 2
    FOR UPDATE;

    UPDATE Inventory
    SET stock = stock - 2
    WHERE product_id = 2;
COMMIT;

-- 4. Serializable Isolation Level (Strictest ACID Protection)
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    SELECT * FROM Inventory ORDER BY product_id;
COMMIT;

-- 5. Verify Final Inventory
SELECT * FROM Inventory ORDER BY product_id;
