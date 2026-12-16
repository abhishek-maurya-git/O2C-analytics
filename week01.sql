SELECT *
FROM customers
LIMIT 10;

SELECT *
FROM deductions
LIMIT 10;

SELECT *
FROM invoices
LIMIT 10;

SELECT *
FROM payments
LIMIT 10;

SELECT *
FROM credits
LIMIT 10;


SELECT COUNT(*)
FROM invoices
WHERE amount_inr > 300000;

SELECT *
FROM deductions
WHERE status ='Open' AND amount_inr > 10000
ORDER BY amount_inr DESC;


SELECT count(*)
FROM invoices
Where due_date LIKE '2026-11%';


SELECT count(*)
FROM invoices
WHERE due_date BETWEEN '2026-11-01' AND '2026-11-30';