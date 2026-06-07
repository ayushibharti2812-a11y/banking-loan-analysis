-- Q13: Calculate average loan amount and average ROI % by Segment.
SELECT 
    Segment, 
    ROUND(AVG(Loan_Amount), 2) AS Avg_Loan_Amount, 
    ROUND(AVG(ROI_percent), 2) AS Avg_ROI 
FROM loan_data 
GROUP BY Segment;