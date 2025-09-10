-- get unpaid invoices for client

use sql_invoicing;

drop procedure if exists get_unpaid_invoices;

create procedure get_unpaid_invoices
(
	client_id int,
    out invoices_count int,
    out invoices_total decimal(9,2)
)
	begin
		select
			COUNT(*), SUM(invoice_total)
        into 
			invoices_count,
            invoices_total
        from invoices i where i.client_id = client_id AND i.payment_total = 0;    
    end;
