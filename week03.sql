SELECT invoices.invoice_id, invoices.customer_id, invoices.amount_inr, due_date
FROM invoices
LEFT JOIN payments
ON invoices.invoice_id = payments.invoice_id
WHERE payment_id IS NULL;
-- shows all the invoices that do not have any payment associated with it


SELECT SUM(invoices.amount_inr) AS total_amount, COUNT(*) AS total_count
FROM invoices
LEFT JOIN payments
ON invoices.invoice_id = payments.invoice_id
WHERE payment_id IS NULL;
-- shows total count and total amount of invoice with no payment yet. 


SELECT deduction_id, customer_name, amount_inr, reason_code
FROM deductions
LEFT JOIN customers
ON deductions.customer_id = customers.customer_id;
-- shows deductions  details with associated customer's name next to it


SELECT deduction_id, customers.customer_name, deductions.amount_inr AS deduction_amount, invoices.amount_inr AS invoice_amount
FROM deductions
LEFT JOIN customers
ON deductions.customer_id = customers.customer_id
LEFT JOIN invoices
ON deductions.invoice_id = invoices.invoice_id;
-- join 3 tables using LEFT join and show at least one column from Each, deductions with customer name and original invoice amount


SELECT customers.region, SUM(invoices.amount_inr) AS open_invoice_value, COUNT(*) AS total_invoices
FROM invoices
LEFT JOIN payments
ON invoices.invoice_id = payments.invoice_id
LEFT JOIN customers
ON invoices.customer_id = customers.customer_id
WHERE payment_id IS NULL
GROUP BY customers.region;
-- shows total and count of open invoices with no matching payments, categorized by region