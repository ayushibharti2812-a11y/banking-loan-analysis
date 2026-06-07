-- Find total EMI receivable per month for Active loans only.
SELECT Month, SUM(EMI) AS Total_Monthly_EMI_Receivable 
FROM loan_data 
WHERE Loan_Status = 'Active'
GROUP BY Month;