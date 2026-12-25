SELECT COUNT(*), SUM(amount_inr) AS Total_Amount
FROM deductions;

SELECT
CASE
WHEN reason_code IS NULL 
THEN '(blank)'
ELSE reason_code
END 
AS reason, COUNT(*), SUM(amount_inr) AS Total_Amount
FROM deductions
GROUP BY reason_code;

SELECT deduction_id, reason_code, customer_remark, amount_inr,
CASE
WHEN amount_inr < 5000
THEN 'SMALL'
ELSE 'LARGE'
END
AS deduction_type
FROM deductions;

SELECT
CASE
WHEN amount_inr < 5000
THEN 'SMALL'
ELSE 'LARGE'
END
AS deduction_type, COUNT(*) AS Total_Number_Of_Deductions, SUM(amount_inr) AS Total_Amount
FROM deductions
GROUP BY 
CASE
WHEN amount_inr < 5000
THEN 'SMALL'
ELSE 'LARGE'
END;


SELECT *,
CASE
WHEN amount_inr < 5000 THEN 'Small'
WHEN amount_inr >= 5000 AND amount_inr	<= 20000 THEN 'Medium'
ELSE 'Large'
END AS deduction_type
FROM deductions;


SELECT
CASE
WHEN amount_inr < 5000 THEN 'Small'
WHEN amount_inr >= 5000 AND amount_inr	<= 20000 THEN 'Medium'
ELSE 'Large'
END AS deduction_type, COUNT(*) AS Deduction_count, SUM(amount_inr) AS Total_amount
FROM deductions
GROUP BY 
CASE
WHEN amount_inr < 5000 THEN 'Small'
WHEN amount_inr >= 5000 AND amount_inr <= 20000 THEN 'Medium'
ELSE 'Large'
END;




SELECT
CASE
WHEN amount_inr < 100000 THEN 'Under 1 Lakh'
WHEN amount_inr <= 300000 THEN '1-3 Lakh'
ELSE 'Above 3 Lakh'
END AS invoice_size, COUNT(*) AS total_count, SUM(amount_inr) AS total_amount
FROM invoices
GROUP BY 
CASE
WHEN amount_inr < 100000 THEN 'Under 1 Lakh'
WHEN amount_inr <= 300000 THEN '1-3 Lakh'
ELSE 'Above 3 Lakh'
END;



SELECT
CASE
WHEN status = 'Open' THEN 'Still Open'
ELSE 'Closed'
END AS deduction_status, COUNT(*)
FROM deductions
GROUP BY
CASE
WHEN status = 'Open' THEN 'Still Open'
ELSE 'Closed'
END;













