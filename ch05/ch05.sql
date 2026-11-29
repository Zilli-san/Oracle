SELECT TO_CHAR(hire_date, 'YYYY') AS hire_year,
       COUNT(*) AS emp_count
FROM employees
GROUP BY TO_CHAR(hire_date, 'YYYY')
ORDER BY hire_year;

--- Q5.1 ====================================================

SELECT period,
       region,
       SUM(loan_jan_amt) AS total_amt
FROM kor_loan_status
WHERE period LIKE '2012%'
GROUP BY period, region
ORDER BY period, region;





















