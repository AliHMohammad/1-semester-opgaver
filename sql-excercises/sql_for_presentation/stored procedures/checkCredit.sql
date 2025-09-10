USE sql_store;
DROP PROCEDURE IF EXISTS checkCredit;

CREATE PROCEDURE checkCredit(inCustomerNumber int)
sp: BEGIN
    DECLARE customerCount INT;
    -- check if the customer exists
    SELECT
        COUNT(*)
    INTO customerCount
    FROM customers
    WHERE customer_id = inCustomerNumber;
    -- if the customer does not exist,
    -- terminate the stored procedure
    IF customerCount = 0 THEN
    SELECT 'Customer doesnt exist';
    LEAVE sp;
    END IF;
    -- other logic
    -- ...
    SELECT 'doing some logic';
END
