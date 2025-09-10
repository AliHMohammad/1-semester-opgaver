-- procedure get_invoices_by_client

use sql_invoicing;

delimiter $$

drop procedure if exists get_invoices_by_client;

create procedure get_invoices_by_client(client_id int )
	begin
		select * from invoices i
        where i.client_id = client_id;
    end $$

delimiter ;

-- call get_invoices_by_client('CA');