-- create stored procedure invoices_with_balance

use sql_invoicing;    

delimiter $$

drop procedure if exists get_invoices_with_balance;

create procedure get_invoices_with_balance()

begin
    select 
		*,
        (invoice_total-payment_total) as balance
	from invoices 
    where invoice_total-payment_total>0;
end $$

delimiter ;