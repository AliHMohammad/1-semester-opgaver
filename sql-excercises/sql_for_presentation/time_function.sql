select NOW();
select CURDATE();
select CURTIME();
select YEAR('2003-12-31 01:02:03');
select MONTH('2003-12-31 01:02:03');
select DAY('2003-12-31 01:02:03');
select HOUR('2003-12-31 01:02:03');
select MINUTE('2003-12-31 01:02:03');
select SECOND('2003-12-31 01:02:03');
select DAYNAME('2003-12-31 01:02:03');
select MONTHNAME('2003-12-31 01:02:03');
select EXTRACT(DAY FROM '2003-12-31 01:02:03');

-- DATE_FORMAT, TIME_FORMAT – they have many specifiers, check the documentation, DATE_FORMAT(now(),'%D %M %Y') returns 13th December 2019
-- TIME_FORMAT() – similar

SELECT DATE_FORMAT('2009-10-04 22:23:00', '%W %M %Y');
SELECT DATE_FORMAT('1900-10-04 22:23:00', '%D %y %a %d %m %b %j');

select DATE_ADD(NOW(), INTERVAL 1 YEAR);	                    -- we get the same date but next year
SELECT DATE_SUB(NOW(), INTERVAL 1 YEAR);                        -- we get the same date but next year                                            -- similar
select DATEDIFF('2007-12-31 23:59:59','2007-12-29');			-- returns the difference in days
select TIME_TO_SEC('22:23:00'); 				                -- returns the elapsed time from midnight in seconds
