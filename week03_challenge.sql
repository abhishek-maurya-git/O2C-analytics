SELECT customers.customer_id, customers.customer_name, COUNT(*) AS number_of_unpaid_invoices, SUM(invoices.amount_inr) AS total_value
FROM invoices
LEFT JOIN payments
ON invoices.invoice_id = payments.invoice_id
LEFT JOIN customers
ON invoices.customer_id = customers.customer_id
WHERE payments.payment_id IS NULL
GROUP BY customers.customer_id, customers.customer_name
ORDER BY total_value DESC;
-- shows count and total of unpaid invoices grouped by customer id and customer name, biggest first



SELECT customers.customer_id, customers.customer_name, COUNT(*) AS total_count, SUM(deductions.amount_inr) AS total_amount
FROM deductions
INNER JOIN customers
ON deductions.customer_id = customers.customer_id
GROUP BY customers.customer_id, customers.customer_name
ORDER BY total_amount DESC;
-- shows total deductions count per customer,sorted by amount - biggest first


SELECT customers.customer_id, customers.customer_name, SUM(invoices.amount_inr) AS unpaid_balance
FROM invoices
LEFT JOIN payments
ON invoices.invoice_id = payments.invoice_id
LEFT JOIN customers
ON invoices.customer_id = customers.customer_id
WHERE payments.payment_id IS NULL
GROUP BY customers.customer_id, customers.customer_name
HAVING SUM(invoices.amount_inr) > 2000000
ORDER BY unpaid_balance DESC;
-- shows list of customers whose unpaid invoice amount is more than 2000000

SELECT customers.region, COUNT(*) AS partly_paid_invoice_count, SUM(invoices.amount_inr - payments.amount_inr) AS remaining_balance
FROM invoices
INNER JOIN payments
ON invoices.invoice_id = payments.invoice_id
INNER JOIN customers
ON invoices.customer_id = customers.customer_id
WHERE payments.amount_inr < invoices.amount_inr
GROUP BY customers.region;
--count of partly paid invoices and total of remaining balance, grouped by region



SELECT deductions.deduction_id, deductions.amount_inr, deductions.reason_code, invoices.due_date, customers.region
FROM deductions
LEFT JOIN invoices
ON deductions.invoice_id = invoices.invoice_id
INNER JOIN customers
ON deductions.customer_id = customers.customer_id;
-- show deductions table data with due date from invoice and region from customer


