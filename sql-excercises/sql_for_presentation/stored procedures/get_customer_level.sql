use sql_store;

delimiter $$

drop procedure if exists get_customer_level;

create procedure get_customer_level()
begin
    select
			*,
			CustomerLevel(c.points) AS level
 	from customers c;
end $$

delimiter ;
