-- Q16: Find all Home Loans disbursed in Maharashtra with loan amount > ₹25 Lakhs.
SELECT * FROM loan_data 
WHERE Loan_Type = 'Home Loan' AND State = 'Maharashtra' AND Loan_Amount > 2500000;									