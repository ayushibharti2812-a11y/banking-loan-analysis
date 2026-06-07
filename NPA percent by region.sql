-- Q11: Calculate NPA % by Region (NPA count / total count * 100).
SELECT 
    Region, 
    COUNT(*) AS Total_Loans,
    COUNT(CASE WHEN Loan_Status = 'NPA' THEN 1 END) AS NPA_Loans,
    ROUND(COUNT(CASE WHEN Loan_Status = 'NPA' THEN 1 END) * 100.0 / COUNT(*), 2) AS NPA_Percentage
FROM loan_data 
GROUP BY Region;