/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 4
 Question Number: 4.2
 Practical Title: Views, Indexes, Constraints, Triggers & Stored Functions
*/

-- 1. Base Tables with Constraints
CREATE TABLE Bank_Accounts (
    account_id SERIAL PRIMARY KEY,
    holder_name VARCHAR(100) NOT NULL,
    balance NUMERIC(12, 2) NOT NULL CHECK (balance >= 0),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Transaction_Log (
    log_id SERIAL PRIMARY KEY,
    account_id INT NOT NULL REFERENCES Bank_Accounts(account_id),
    old_balance NUMERIC(12, 2),
    new_balance NUMERIC(12, 2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Index for Faster Lookups
CREATE INDEX idx_bank_holder_name ON Bank_Accounts(holder_name);

-- 3. View for Simplified Reporting
CREATE VIEW High_Value_Accounts AS
SELECT account_id, holder_name, balance
FROM Bank_Accounts
WHERE balance >= 50000;

-- 4. Trigger Function & Trigger (Audit Log on Balance Update)
CREATE OR REPLACE FUNCTION log_balance_change()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.balance <> OLD.balance THEN
        INSERT INTO Transaction_Log (account_id, old_balance, new_balance)
        VALUES (OLD.account_id, OLD.balance, NEW.balance);
    END IF;
    NEW.updated_at := CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_balance_audit
BEFORE UPDATE ON Bank_Accounts
FOR EACH ROW
EXECUTE FUNCTION log_balance_change();

-- 5. Sample Data & Verification
INSERT INTO Bank_Accounts (holder_name, balance) VALUES
('Shivam Kumar', 75000.00),
('Amit Sharma', 30000.00);

UPDATE Bank_Accounts SET balance = 80000.00 WHERE holder_name = 'Shivam Kumar';

SELECT * FROM High_Value_Accounts;
SELECT * FROM Transaction_Log;
