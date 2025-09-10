
use sql_invoicing;

delimiter $$
DROP PROCEDURE IF EXISTS get_unpaid_invoices;
CREATE PROCEDURE get_unpaid_invoices
(
    client_id INT,
    OUT invoices_count INT,
    OUT invoices_total DECIMAL(9,2)
)
BEGIN
    SELECT
        COUNT(*),
        SUM(invoice_total)
    INTO
        invoices_count,
        invoices_total
    FROM invoices i
    WHERE i.client_id = client_id AND i.payment_total = 0;
END  $$
delimiter ;

-- We need to define OUT parameters and select values into OUT parameters. It is more complicated to call this procedure:

SET @invoices_count = 0;
SET @invoices_total = 0;
CALL sql_invoicing.get_unpaid_invoices(5, @invoices_count, @invoices_total);
SELECT @invoices_count, @invoices_total;
