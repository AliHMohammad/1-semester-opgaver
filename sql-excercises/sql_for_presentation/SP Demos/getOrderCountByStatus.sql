USE sql_store;

DROP PROCEDURE IF EXISTS GetOrderCountByStatus;
DELIMITER $$

CREATE PROCEDURE GetOrderCountByStatus (
	IN  orderStatus INT,
	OUT total INT
)
BEGIN
	SELECT COUNT(order_id)
	INTO total
	FROM orders
	WHERE status = orderStatus;
END$$
DELIMITER ;