-- Find the total loan amount disbursed by each Loan Type.
SELECT Loan_Type, SUM(Loan_Amount) AS Total_Disbursed_Amount 
FROM loan_data 
GROUP BY Loan_Type;
 