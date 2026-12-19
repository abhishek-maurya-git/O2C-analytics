SELECT DISTINCT region
FROM customers;
-- Shows every distinct region customers are from 


SELECT customer_id, customer_name, credit_limit
FROM customers
WHERE region ='West'
ORDER BY credit_limit DESC;
-- shows the columns customer id, customer name, credit limit from customer table for the customer who belogs to west region ordered by credit limit (highest first)


SELECT *
FROM deductions
WHERE reason_code IS NULL AND status = 'Open'
ORDER BY amount_inr DESC
LIMIT 5;
--shows alll the deductions where  reson code is emply and they are still open ordered by hightest amount first, top 5

SELECT count(*)
FROM deductions
WHERE status='Resolved-Invalid';
-- shows how many deductions currently has the status 'Resolved-Invalid'

SELECT *
FROM invoices
WHERE due_date LIKE '2026-10%' AND amount_inr > 100000
ORDER BY due_date;
--shows all the invoices where due is is October and amount is greater than 1 lakh. Ordered by oldest due date

SELECT *
FROM invoices
WHERE (due_date BETWEEN '2026-10-01' AND '2026-10-31') AND amount_inr > 100000
ORDER BY due_date;
--does the same thing as the code above but uses between istead of like

SELECT DISTINCT payment_terms_days
FROM customers
ORDER BY payment_terms_days DESC;
--shows all the distinct payments terms days ordered by highest first_value

SELECT *
FROM customers
WHERE payment_terms_days = 60;
-- show all the customer which has payment terms days of 60 which is highest currently

