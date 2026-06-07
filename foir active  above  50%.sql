-- Q15: List all loans where FOIR is above 50% and Loan Status is Active.
SELECT * FROM loan_data 
WHERE FOIR_percent > 50 AND Loan_Status = 'Active';