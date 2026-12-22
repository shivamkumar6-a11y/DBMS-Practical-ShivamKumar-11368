/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 3
 Question Number: 3.1
 Practical Title: Normalization (1NF, 2NF, 3NF) for an Order Management System
*/

-- 1. Unnormalized Form (UNF) Example:
-- Order_UNF(order_id, order_date, customer_name, customer_city, items_ordered)
-- Problem: Repeating groups / multiple products stored in a single cell.

-- 2. First Normal Form (1NF): Atomic values only, no repeating groups
CREATE TABLE Order_1NF (
    order_id INT,
    order_date DATE,
    customer_id INT,
    customer_name VARCHAR(100),
    customer_city VARCHAR(50),
    product_id INT,
    product_name VARCHAR(100),
    unit_price NUMERIC(10,2),
    quantity INT,
    PRIMARY KEY (order_id, product_id)
);

-- 3. Second Normal Form (2NF): Remove Partial Dependencies
-- (customer_name, customer_city depend only on order_id; product_name, unit_price depend only on product_id)

CREATE TABLE Orders_2NF (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price > 0)
);

CREATE TABLE Order_Items (
    order_id INT NOT NULL REFERENCES Orders_2NF(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES Products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

-- 4. Third Normal Form (3NF): Remove Transitive Dependencies
-- (customer_name and customer_city depend on customer_id, not directly on order_id)

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT NOT NULL REFERENCES Customers(customer_id)
);
