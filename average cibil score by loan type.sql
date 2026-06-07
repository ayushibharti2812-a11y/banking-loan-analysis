-- Calculate the average CIBIL score by Loan Type.
SELECT Loan_Type, ROUND(AVG(CIBIL_Score), 0) AS Avg_CIBIL_Score 
FROM loan_data 
GROUP BY Loan_Type;