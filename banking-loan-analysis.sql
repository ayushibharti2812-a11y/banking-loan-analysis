-- Q32: Calculate Provision Amount per loan using RBI norms (SMA-0=0%, SMA-1=5%, NPA=15%).
SELECT 
    Loan_ID, 
    Loan_Amount, 
    NPA_Bucket,
    CASE 
        WHEN NPA_Bucket = 'Standard' THEN 0
        WHEN NPA_Bucket = 'SMA-0' THEN 0
        WHEN NPA_Bucket = 'SMA-1' THEN ROUND(Loan_Amount * 0.05, 2)
        WHEN NPA_Bucket = 'SMA-2' THEN ROUND(Loan_Amount * 0.10, 2)
        WHEN Loan_Status = 'NPA' THEN ROUND(Loan_Amount * 0.15, 2)
        ELSE 0
    END AS RBI_Provisioning_Requirement
FROM loan_data;