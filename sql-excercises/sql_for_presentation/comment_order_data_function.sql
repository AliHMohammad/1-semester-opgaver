use sql_store;
DROP FUNCTION IF EXISTS comment_order_date;

DELIMITER //

CREATE FUNCTION comment_order_date(order_date DATE)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE comment VARCHAR(20);

    CASE
        WHEN YEAR(order_date) = YEAR(NOW()) THEN
            SET comment = 'this year';
        WHEN YEAR(order_date) = YEAR(NOW()) - 1 THEN
            SET comment = 'last year';
        WHEN YEAR(order_date) < YEAR(NOW()) - 1 THEN
            SET comment = 'archived';
        ELSE
            SET comment = 'future';
    END CASE;

    RETURN comment;
END //

DELIMITER ;