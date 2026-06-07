-- Find the top 10 customers with the highest loan amount.
SELECT Customer_ID, Customer_Name, Loan_Amount
FROM loan_data
ORDER BY Loan_Amount DESC
LIMIT 1;