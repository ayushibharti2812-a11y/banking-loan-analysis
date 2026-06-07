-- Find total disbursement amount by Region and Loan Type.
SELECT Region, Loan_Type, SUM(Loan_Amount) AS Total_Disbursement 
FROM loan_data 
GROUP BY Region, Loan_Type;