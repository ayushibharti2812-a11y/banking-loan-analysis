-- Classify loans into NPA buckets using DPD: Standard/SMA-0/SMA-1/SMA-2/NPA.
SELECT 
    Loan_ID, 
    DPD_Days,
    CASE 
        WHEN DPD_Days = 0 THEN 'Standard'
        WHEN DPD_Days BETWEEN 1 AND 30 THEN 'SMA-0'
        WHEN DPD_Days BETWEEN 31 AND 60 THEN 'SMA-1'
        WHEN DPD_Days BETWEEN 61 AND 90 THEN 'SMA-2'
        ELSE 'NPA'
    END AS RBI_NPA_Bucket
FROM loan_data;