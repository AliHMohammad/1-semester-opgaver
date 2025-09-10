use sql_store;


drop procedure if exists get_all_customers;

create procedure get_all_customers()
begin
    select *
 	from customers;
end;