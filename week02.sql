SELECT reason_code, COUNT(*) AS Deduction_Count, SUM(amount_inr) AS Total_Amount
FROM deductions
GROUP BY reason_code
ORDER BY Total_Amount DESC;
--groups data by reason code and shows count of deduction in each as well as the sum of amount in that reason code. Ordered to show highest amount first


SELECT customer_id, COUNT(*) AS Deduction_Count, SUM(amount_inr) AS Total_Amount_Per_Customer
FROM deductions
GROUP BY customer_id
ORDER BY Total_Amount_Per_Customer DESC;
-- Groups data by customer id and shows count of deductions per customer as well as total deduction amount per customer, ordered by highest amount first


SELECT customer_id, COUNT(*) AS Deduction_Count, SUM(amount_inr) AS Total_Amount_Per_Customer
FROM deductions
GROUP BY customer_id
HAVING COUNT(*) >= 12
ORDER BY Total_Amount_Per_Customer DESC;
--Groups data by customer id by shows only data for customers where deductions count is 12 or more ordered high amount first.


SELECT
CASE
	WHEN reason_code IS NULL THEN '(blank)'
	ELSE reason_code
END AS reason, COUNT(*) AS Deduction_Count,SUM(amount_inr) AS Total_Amount
FROM deductions
GROUP BY reason_code
ORDER BY Total_Amount DESC;
-- used CASE statement to change NULL reason code to (blank), groups by reason code ordered by highest amount first
