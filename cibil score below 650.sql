-- Q4: List all loans where the CIBIL score is below 650.
SELECT * FROM loan_data 
WHERE CIBIL_Score < 650;