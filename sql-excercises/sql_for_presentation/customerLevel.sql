USE sql_store;
DROP FUNCTION IF EXISTS CustomerLevel;

DELIMITER $$

CREATE function CustomerLevel(points int)
returns varchar(20)
    DETERMINISTIC
BEGIN
    DECLARE customerLevel VARCHAR(20);

    IF points > 2000 THEN
		SET customerLevel = 'PLATINUM';
    ELSEIF (points <= 2000 AND
			points >= 1000) THEN
        SET customerLevel = 'GOLD';
    ELSEIF points < 1000 THEN
        SET customerLevel = 'SILVER';
    END IF;
	-- return the customer level
	RETURN (customerLevel);
END$$

DELIMITER ;