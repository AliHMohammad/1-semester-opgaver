USE sql_invoicing;

DELIMITER $$
DROP PROCEDURE IF EXISTS get_clients_by_state3;
CREATE PROCEDURE get_clients_by_state3(state char(2))
BEGIN
	SELECT * FROM clients c
    WHERE c.state = IFNULL(state, c.state);
END $$
DELIMITER ;