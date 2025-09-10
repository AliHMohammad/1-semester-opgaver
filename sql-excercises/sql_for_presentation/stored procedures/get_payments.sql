-- procedure get_payments
-- client_id int(4)
-- payment_method_id tinyint(1)

use sql_invoicing;

delimiter $$

drop procedure if exists get_payments;

create procedure get_payments(client_id int, payment_method_id tinyint )
	begin
		select 
			p.*, 
			pm.name 
        from payments p
        join payment_methods pm on p.payment_method = pm.payment_method_id 
        where 
				p.client_id = IFNULL(client_id, p.client_id) 
            AND 
				p.payment_method = IFNULL(payment_method_id, p.payment_method)
        group by payment_id;

    end $$

delimiter ;
