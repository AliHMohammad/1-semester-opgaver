use sql_invoicing;

SELECT
	client_id,
    count(*),
    sum(invoice_total),
    get_avg_invoice(i.client_id) as avg_invoice
FROM invoices i
group by client_id