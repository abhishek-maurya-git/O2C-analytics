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


-- Thursday 17 Dec: testing awkward cases

-- Task 1: Deductions with blank reason codes
-- Check both NULL and empty text

SELECT *
FROM deductions
WHERE reason_code IS NULL;

SELECT *
FROM deductions
WHERE reason_code = '';

-- Result: second query returns 0 rows, so all blanks are NULL

-- Task 2: Every different status value in deductions
SELECT DISTINCT status
FROM deductions;
-- Result: Open, Resolved-Valid, Resolved-Invalid (clean, no spelling variants)

-- Task 3: Any invoice exactly on the 3 lakh boundary?
SELECT *
FROM invoices
WHERE amount_inr = 300000;
-- Result: 0 rows, so > and >= give the same count here
-- Note: use >= when the boundary value should be included

-- Task 4: Credits with no invoice reference
SELECT COUNT(*)
FROM credits
WHERE reference IS NULL;
-- Result: 41 (empty-text check on Tue returned 0, so this is the full count)