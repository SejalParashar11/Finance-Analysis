create database financial;
select count(*) from financial_loan;
select * from financial_loan;
DESCRIBE financial_loan;
-- SELECT
--     id,
--     address_state,
--     application_type,
--     emp_length,
--     emp_title,
--     grade,
--     home_ownership,
--     STR_TO_DATE(issue_date, '%d-%m-%Y') AS formatted_issue_date,
--     last_credit_pull_date,
--     last_payment_date,
--     loan_status,
--     next_payment_date,
--     member_id,
--     purpose,
--     sub_grade,
--     term,
--     verification_status,
--     annual_income,
--     dti,
--     installment,
--     int_rate,
--     loan_amount,
--     total_acc,
--     total_payment
-- FROM
--     financial_loan;
-- adding new formatted issue date column 
ALTER TABLE financial_loan 
ADD COLUMN formatted_issue_date DATE;
-- updating this formatted isssue date with correct date format
UPDATE financial_loan
SET formatted_issue_date = STR_TO_DATE(issue_date, '%d-%m-%Y');
SELECT issue_date, formatted_issue_date
FROM financial_loan
LIMIT 10;
ALTER TABLE financial_loan DROP COLUMN issue_date; 
-- Total Loan Applications
select count(id) as total_loan_application from financial_loan;
-- ======================================================================================================================
-- MTD Loan Applications
SELECT COUNT(id) AS Total_Applications FROM financial_loan WHERE month(formatted_issue_date) = 12;
-- ======================================================================================================================
-- PMTD Loan Applications
SELECT COUNT(id) AS Total_Applications FROM financial_loan WHERE MONTH(formatted_issue_date) = 11;
-- ======================================================================================================================
-- Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount FROM financial_loan;
-- ======================================================================================================================
-- MTD Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount FROM financial_loan WHERE MONTH(formatted_issue_date) = 12;

-- ======================================================================================================================
-- PMTD Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount FROM financial_loan WHERE MONTH(formatted_issue_date) = 11;
-- ======================================================================================================================
-- Total Amount Received
SELECT SUM(total_payment) AS Total_Amount_Collected FROM financial_loan;
-- ======================================================================================================================
-- MTD Total Amount Received
SELECT SUM(total_payment) AS Total_Amount_Collected FROM financial_loan WHERE MONTH(formatted_issue_date) = 12;
-- ======================================================================================================================
-- PMTD Total Amount Received
SELECT SUM(total_payment) AS Total_Amount_Collected FROM financial_loan WHERE MONTH(formatted_issue_date) = 11;
-- ======================================================================================================================
-- Average Interest Rate
SELECT AVG(int_rate)*100 AS Avg_Int_Rate FROM financial_loan;
-- ======================================================================================================================
-- MTD Average Interest
SELECT AVG(int_rate)*100 AS MTD_Avg_Int_Rate FROM financial_loan WHERE MONTH(formatted_issue_date) = 12;
-- ======================================================================================================================
-- PMTD Average Interest
SELECT AVG(int_rate)*100 AS PMTD_Avg_Int_Rate FROM financial_loan WHERE MONTH(formatted_issue_date) = 11;
-- ======================================================================================================================
-- Avg DTI
SELECT AVG(dti)*100 AS Avg_DTI FROM financial_loan;
-- ======================================================================================================================
-- MTD Avg DTI
SELECT AVG(dti)*100 AS MTD_Avg_DTI FROM financial_loan WHERE MONTH(formatted_issue_date) = 12;
-- ======================================================================================================================
--  PMTD Avg DTI
SELECT AVG(dti)*100 AS PMTD_Avg_DTI FROM financial_loan WHERE MONTH(formatted_issue_date) = 11;
-- ======================================================================================================================
-- Good Loan Percentage
SELECT
    (COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN id END) * 100.0) / 
	COUNT(id) AS Good_Loan_Percentage
FROM financial_loan;
-- ======================================================================================================================
-- Good Loan Applications
SELECT COUNT(id) AS Good_Loan_Applications FROM financial_loan WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
-- ======================================================================================================================
-- Good Loan Funded Amount
SELECT SUM(loan_amount) AS Good_Loan_Funded_amount FROM financial_loan WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
-- ======================================================================================================================
-- Good Loan Amount Received
SELECT SUM(total_payment) AS Good_Loan_amount_received FROM financial_loan WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
-- ======================================================================================================================
-- Bad Loan Percentage
SELECT
    (COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0) / 
	COUNT(id) AS Bad_Loan_Percentage
FROM financial_loan;
-- ======================================================================================================================
-- Bad Loan Applications
SELECT COUNT(id) AS Bad_Loan_Applications FROM financial_loan  WHERE loan_status = 'Charged Off';
-- ======================================================================================================================
-- Bad Loan Funded Amount
SELECT SUM(loan_amount) AS Bad_Loan_Funded_amount FROM financial_loan WHERE loan_status = 'Charged Off';
-- ======================================================================================================================
-- Bad Loan Amount Received
SELECT SUM(total_payment) AS Bad_Loan_amount_received FROM financial_loan WHERE loan_status = 'Charged Off';
-- ======================================================================================================================
-- LOAN STATUS
SELECT
        loan_status,
        COUNT(id) AS LoanCount,
        SUM(total_payment) AS Total_Amount_Received,
        SUM(loan_amount) AS Total_Funded_Amount,
        AVG(int_rate * 100) AS Interest_Rate,
        AVG(dti * 100) AS DTI
    FROM
        financial_loan
    GROUP BY
        loan_status;
SELECT 
	loan_status, 
	SUM(total_payment) AS MTD_Total_Amount_Received, 
	SUM(loan_amount) AS MTD_Total_Funded_Amount 
FROM financial_loan
WHERE MONTH(formatted_issue_date) = 12 
GROUP BY loan_status;
-- ======================================================================================================================
-- BANK LOAN REPORT
-- MONTH
SELECT 
    MONTH(formatted_issue_date) AS Month_Number, 
    MONTHNAME(formatted_issue_date) AS Month_Name, 
    COUNT(id) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY MONTH(formatted_issue_date), MONTHNAME(formatted_issue_date)
ORDER BY MONTH(formatted_issue_date);



