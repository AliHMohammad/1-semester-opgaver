-- 1. Create database
DROP DATABASE IF EXISTS bankDB;
CREATE DATABASE bankDB;
USE bankDB;
-- 2. Transactions table
CREATE TABLE transactions (
  id INT PRIMARY KEY AUTO_INCREMENT,
  trans_date DATE NOT NULL,
  description VARCHAR(100),
  amount DECIMAL(10, 2) NOT NULL -- Positive = deposit, Negative = withdrawal
);
-- Insert sample data
INSERT INTO transactions (trans_date, description, amount)
VALUES ('2025-01-01', 'Initial Deposit', 1000.00),
  ('2025-01-05', 'Grocery Shopping', -150.25),
  ('2025-01-10', 'Salary', 2000.00),
  ('2025-01-15', 'Electric Bill', -120.75),
  ('2025-01-20', 'Gym Membership', -50.00),
  ('2025-01-25', 'Car Repair', -500.00);
-- 3. Balances table (to store running balances)
CREATE TABLE balances (
  id INT PRIMARY KEY AUTO_INCREMENT,
  trans_id INT,
  trans_date DATE,
  description VARCHAR(100),
  amount DECIMAL(10, 2),
  running_balance DECIMAL(10, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- 4. Stored procedure using a cursor
DELIMITER $$

CREATE PROCEDURE calculate_running_balance() BEGIN
DECLARE done INT DEFAULT 0;
DECLARE t_id INT;
DECLARE t_date DATE;
DECLARE t_desc VARCHAR(100);
DECLARE t_amount DECIMAL(10, 2);
DECLARE current_balance DECIMAL(10, 2) DEFAULT 0;
-- Cursor: get all transactions ordered by date
DECLARE trans_cursor CURSOR FOR
SELECT id,
  trans_date,
  description,
  amount
FROM transactions
ORDER BY trans_date,
  id;
-- Handler for end of rows
DECLARE CONTINUE HANDLER FOR NOT FOUND
SET done = 1;
-- Open cursor
OPEN trans_cursor;
read_loop: LOOP -- Fetch row
FETCH trans_cursor INTO t_id,
t_date,
t_desc,
t_amount;
IF done = 1 THEN LEAVE read_loop;
END IF;
-- Update running balance
SET current_balance = current_balance + t_amount;
-- Insert into balances table
INSERT INTO balances (
    trans_id,
    trans_date,
    description,
    amount,
    running_balance
  )
VALUES (t_id, t_date, t_desc, t_amount, current_balance);
END LOOP;
-- Close cursor
CLOSE trans_cursor;
END $$

DELIMITER ;


-- 5. Run the procedure
CALL calculate_running_balance();

-- 6. Check results
SELECT * FROM balances;

-- Directly compute running balances without a cursor
SELECT
    id AS trans_id,
    trans_date,
    description,
    amount,
    SUM(amount) OVER (
        ORDER BY trans_date, id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_balance
FROM transactions
ORDER BY trans_date, id;
