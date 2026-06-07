-- Find all customers who have taken more than one loan.
SELECT Customer_ID, Customer_Name, COUNT(*) AS Loan_Count 
FROM loan_data 
GROUP BY Customer_ID, Customer_Name 
HAVING COUNT(*) > 1;