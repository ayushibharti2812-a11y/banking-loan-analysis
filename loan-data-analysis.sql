-- Q27: Find the top 3 branches by disbursement in each Region.
WITH RankedBranches AS (
    SELECT 
        Region, 
        Branch, 
        SUM(Loan_Amount) AS Total_Disb,
        DENSE_RANK() OVER (PARTITION BY Region ORDER BY SUM(Loan_Amount) DESC) AS Branch_Rank
    FROM loan_data
    GROUP BY Region, Branch
)
SELECT * FROM RankedBranches 
WHERE Branch_Rank <= 3;