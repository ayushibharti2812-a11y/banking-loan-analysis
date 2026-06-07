-- Q7: Find all NPA loans where DPD is greater than 90 days.
select * from loan_data
where Loan_Status = "NPA" and DPD_Days > 90;