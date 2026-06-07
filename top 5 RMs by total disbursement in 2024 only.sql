-- List the top 5 RMs by total disbursement in 2024 only.
SELECT RM_ID, RM_Name, SUM(Loan_Amount) AS Total_Disbursement_2024 
FROM loan_data 
WHERE Year = 2024 
GROUP BY RM_ID, RM_Name 
ORDER BY Total_Disbursement_2024 DESC 
LIMIT 5;