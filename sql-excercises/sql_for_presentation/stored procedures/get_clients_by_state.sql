USE sql_invoicing;

DELIMITER $$
DROP PROCEDURE IF EXISTS get_clients_by_state;
CREATE PROCEDURE get_clients_by_state(state char(2))
BEGIN
	IF state IS NULL THEN
		SET state = 'CA';
	END IF;

	SELECT * FROM clients c
    WHERE c.state = state;
END $$
DELIMITER ;