SELECT invoice_id, COUNT(*)
FROM payments
GROUP BY invoice_id
HAVING COUNT(*) > 1;
-- Check for invoices with more than one payment (0 rows, none found)

SELECT COUNT(*)
FROM invoices
LEFT JOIN payments
ON invoices.invoice_id = payments.invoice_id;
-- Row count after the JOIN (1200, same as invoices, so no duplicates)

SELECT invoices.invoice_id, invoices.due_date, invoices.amount_inr AS invoice_amount, payment_id, payments.amount_inr AS payment_amount, invoices.amount_inr - payments.amount_inr AS remaining_balance
FROM invoices
LEFT JOIN payments
ON invoices.invoice_id = payments.invoice_id
WHERE invoices.amount_inr > payments.amount_inr;
-- Partly paid invoices with balance still owed (260, same as deductions)

SELECT *
FROM payments
LEFT JOIN invoices
ON payments.invoice_id = invoices.invoice_id
WHERE invoices.invoice_id IS NULL;
-- Payments with no matching invoice (0 rows, no orphans)