-- Find the branch with the highest total disbursement
SELECT Branch, SUM(Loan_Amount) AS Total_Disbursement 
FROM loan_data 
GROUP BY Branch 
ORDER BY Total_Disbursement DESC 
LIMIT 1;