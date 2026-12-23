CREATE DATABASE bank_loan_analysis;
USE bank_loan_analysis;

SELECT COUNT(*) 
FROM bank_loan;

DESCRIBE bank_loan;

SELECT COUNT(*)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'bank_loan_analysis'
AND TABLE_NAME = 'bank_loan';

SELECT * FROM bank_loan
limit 10;

SELECT COUNT(*) AS loan_applicants
FROM bank_loan;

SELECT  loan_status ,COUNT(*) AS loan_applicants
FROM bank_loan
GROUP BY loan_status;



SELECT  COUNT(*) AS loan_approved
FROM bank_loan
WHERE loan_status = '1';

SELECT COUNT(*) AS loan_disapproved
FROM bank_loan
WHERE loan_status = 0;


SELECT loan_status, 
COUNT(*) AS loan_applicants,
ROUND( count(*) * 100 / (SELECT COUNT(*) FROM bank_loan),2) AS percentage
FROM bank_loan
GROUP BY loan_status;

SELECT COUNT(*) as total_applicants ,person_gender, loan_status
FROM bank_loan 
GROUP BY person_gender,loan_status
ORDER BY person_gender,loan_status;

SELECT  person_gender,
COUNT(*) as total_applicants,
SUM(CASE WHEN loan_status = 1 Then 1 ELSE 0 END) AS approved,
ROUND(SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0 /COUNT(*),2) AS approved_percentage
from bank_loan
GROUP BY person_gender;


SELECT  person_education,
COUNT(*) AS total_applicants,
SUM(CASE WHEN loan_status = 1 THEN  1 ELSE 0 END) AS approved,
ROUND(SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0/ COUNT(*),2) AS approved_percentage
FROM bank_loan
GROUP BY person_education 
ORDER BY approved_percentage DESC;

SELECT  person_education,
COUNT(*) AS total_applicants,
SUM(CASE WHEN loan_status = 1 THEN  1 ELSE 0 END) AS approved,
ROUND(SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0/ COUNT(*),2) AS approved_percentage
FROM bank_loan
GROUP BY person_education 
ORDER BY approved_percentage DESC;

SELECT  person_emp_exp,
COUNT(*) AS total_applicants,
SUM(CASE WHEN loan_status = 1 THEN  1 ELSE 0 END) AS approved,
ROUND(SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0/ COUNT(*),2) AS approved_percentage
FROM bank_loan
GROUP BY person_emp_exp 
ORDER BY person_emp_exp DESC
LIMIT  44993
;

SELECT  person_emp_exp,
COUNT(*) AS total_applicants,
SUM(CASE WHEN loan_status = 1 THEN  1 ELSE 0 END) AS approved,
ROUND(SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0/ COUNT(*),2) AS approved_percentage
FROM bank_loan
GROUP BY person_emp_exp 
ORDER BY  approved_percentage DESC;

SELECT
    person_emp_exp,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS approved,
    ROUND(SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS approval_percentage
FROM bank_loan
WHERE person_emp_exp IN (42, 47)
GROUP BY person_emp_exp;


SELECT
    person_age,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS approved,
    ROUND(SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS approval_percentage
FROM bank_loan
GROUP BY person_age
ORDER BY approval_percentage DESC;

SELECT loan_intent,COUNT(*) AS total_applicants,
SUM( CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS loan_approved,
ROUND(
SUM( CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) *  100.0  / COUNT(*) , 2) AS approved_percentage
FROM bank_loan
GROUP BY loan_intent
ORDER BY approved_percentage DESC;

SELECT
	person_home_ownership,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS approved,
    ROUND(
        SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS approval_percentage
FROM bank_loan
GROUP BY person_home_ownership
ORDER BY approval_percentage DESC;

SELECT
    previous_loan_defaults_on_file,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS approved,
    ROUND(
        SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS approval_percentage
FROM bank_loan
GROUP BY previous_loan_defaults_on_file
ORDER BY approval_percentage DESC;

SELECT 
     loan_status,
     COUNT(*) AS total_applicants,
     ROUND(avg(loan_amnt),2) AS AVG_LOAN_AMOUNT,
     ROUND(max(loan_amnt),2) AS MAX_LOAN_AMOUNT,
     ROUND(min(loan_amnt),2) AS MIN_AMOUNT_AMOUNT
     FROM bank_loan
     GROUP BY loan_status;
     
     
SELECT  loan_status, COUNT(*) AS total_applicants,
ROUND(AVG(person_income),2) AS average_income,
		min(person_income) AS min_income,
        max(person_income) AS max_income
FROM bank_loan
GROUP BY loan_status;

SELECT loan_status,COUNT(*) AS total_applicants,
ROUND(AVG(loan_int_rate),2) AS average_loan_rate,
		min(loan_int_rate) AS average_loan_rate,
        max(loan_int_rate) AS average_loan_rate
FROM bank_loan
GROUP BY loan_status;

SELECT cb_person_cred_hist_length, COUNT(*) AS total_applicants,
SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS loan_approval,
ROUND(SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) ,2) AS loan_percentage
FROM bank_loan
GROUP BY cb_person_cred_hist_length
ORDER BY cb_person_cred_hist_length;




     






















