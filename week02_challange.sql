SELECT 
CASE
WHEN reason_code IS NULL THEN '(Blank)'
ELSE reason_code
END
AS reason, customer_id, COUNT(*) AS total_count, SUM(amount_inr) AS total_amount
FROM deductions
GROUP BY customer_id, reason_code
ORDER BY total_amount DESC;
-- groups the result by reason code and customer id showing total count for each pair as well the total amount highest to lowest


SELECT
CASE
WHEN reason_code IS NULL THEN '(Blank)'
ELSE reason_code
END
AS reason, customer_id, COUNT(*) AS total_count, SUM(amount_inr) AS total_amount
FROM deductions
GROUP BY reason_code, customer_id
HAVING COUNT(*) >= 3
ORDER BY total_amount DESC;
-- groups the result by reason code and customer id showing total count for each (having count of 3 or more) pair as well the total amount highest to lowest


SELECT 
CASE
WHEN reason_code IS NULL THEN '(Blank)'
ELSE reason_code
END
AS reason,COUNT(*) AS total_count, SUM(amount_inr) AS total_amount
FROM deductions
WHERE status = 'Open'
GROUP BY reason_code
ORDER BY total_amount DESC;
-- groups by reason code and shows the total count and total amount in each reason code


SELECT reason_code,
CASE
WHEN status = 'Open' THEN 'Still Open'
ELSE 'Closed'
END
AS deduction_status, COUNT(*) AS total_count
FROM deductions
GROUP BY reason_code, CASE
WHEN status = 'Open' THEN 'Still Open'
ELSE 'Closed'
END;
-- group by reason code and status shows count of closed and open deductions in each reason code


SELECT reason_code, ROUND(AVG(amount_inr), 2) AS avg_amount
FROM deductions
GROUP BY reason_code
HAVING AVG(amount_inr) > 15000;
-- shown all the reason code that has an average amount of greater than 15000

SELECT 
CASE
WHEN reason_code IS NULL THEN '(Blank)'
ELSE reason_code
END
AS reason, customer_id, COUNT(*) AS total_count, SUM(amount_inr) AS total_amount
FROM deductions
GROUP BY customer_id, reason_code
ORDER BY total_amount DESC;
-- Check: pair counts add up to 260 from the query 1st



