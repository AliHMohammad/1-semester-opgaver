select LENGTH('sky');			-- returns 3
select UPPER('sky');			-- upper case
select LOWER('sky');			-- lower case
select LTRIM('    sky');			-- cuts all empty spaces on the left
select RTRIM('sky    ');			-- cuts all the empty spaces on the right
select TRIM('    sky    ');			-- cuts all the empty spaces around
select LEFT('Tomas', 3);		-- returns Tom, 3 characters from the left
select RIGHT('Tomas', 3);		-- returns mas, 3 characters from the right
select SUBSTRING('Tomas', 2, 3);	-- returns oma, starts on position 2 and length 3
select LOCATE('o', 'Tomas');		-- returns 2, first occurrence of string 'o’. It’s not case sensitive.
select REPLACE('Tomas', 'T', 'Th');	-- returns Thomas
select CONCAT('first','last');		-- returns firstlast, concatenate strings
