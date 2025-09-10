use sql_invoicing;

delimiter $$

drop procedure if exists make_payment;

create procedure make_payment
(
	invoiceId int,
    payment_amount decimal(9,2), 
    paymentDate DATE
)
	begin	

		-- data validation
        IF payment_amount <= 0 THEN
			SIGNAL SQLSTATE '22003' SET MESSAGE_TEXT = 'Invalid payment amount';
        END IF;
        
        update invoices i
		set
			i.payment_total = payment_amount,
			i.payment_date = paymentDate
		where i.invoice_id = invoiceId;
    end $$

delimiter ;