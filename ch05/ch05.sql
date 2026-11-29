SELECT TO_CHAR(hire_date, 'YYYY') AS hire_year,
       COUNT(*) AS emp_count
FROM employees
GROUP BY TO_CHAR(hire_date, 'YYYY')
ORDER BY hire_year;

--- Q5.2 ====================================================

SELECT period,
       region,
       SUM(loan_jan_amt) AS total_amt
FROM kor_loan_status
WHERE period LIKE '2012%'
GROUP BY period, region
ORDER BY period, region;


--- Q5.3 ====================================================
SELECT period, gubun, SUM(loan_jan_amt) AS totl_jan
FROM kor_loan_status
WHERE period LIKE '2013%'
GROUP BY period, ROLLUP(gubun);
--- ===========================================================
SELECT period, gubun, SUM(loan_jan_amt) AS totl_jan
FROM kor_loan_status
WHERE period LIKE '2013%'
GROUP BY period, gubun
UNION ALL
SELECT period, NULL, SUM(loan_jan_amt)
FROM kor_loan_status
WHERE period LIKE '2013%'
GROUP BY period
ORDER BY 1, 2;

--- Q5.4 =================================================================
SELECT period,
       CASE WHEN gubun = '주택담보대출' THEN SUM(loan_jan_amt) ELSE 0 END AS 주택담보대출액,
       CASE WHEN gubun = '기타대출' THEN SUM(loan_jan_amt) ELSE 0 END AS 기타대출액
FROM kor_loan_status
WHERE period = '201311'
GROUP BY period, gubun;
---- ========================================================
SELECT period,
       SUM(loan_jan_amt) AS 주택담보대출액,
       0 AS 기타대출액
FROM kor_loan_status
WHERE period = '201311'
  AND gubun = '주택담보대출'
GROUP BY period
UNION ALL
SELECT period,
       0,
       SUM(loan_jan_amt)
FROM kor_loan_status
WHERE period = '201311'
  AND gubun = '기타대출'
GROUP BY period;

--- Q5.5 ================================================================================

SELECT region AS 지역,
       SUM(CASE WHEN period = '201111' THEN loan_jan_amt ELSE 0 END) AS "201111",
       SUM(CASE WHEN period = '201112' THEN loan_jan_amt ELSE 0 END) AS "201112",
       SUM(CASE WHEN period = '201210' THEN loan_jan_amt ELSE 0 END) AS "201210",
       SUM(CASE WHEN period = '201211' THEN loan_jan_amt ELSE 0 END) AS "201211",
       SUM(CASE WHEN period = '201212' THEN loan_jan_amt ELSE 0 END) AS "201212",
       SUM(CASE WHEN period = '201310' THEN loan_jan_amt ELSE 0 END) AS "201310",
       SUM(CASE WHEN period = '201311' THEN loan_jan_amt ELSE 0 END) AS "201311"
FROM kor_loan_status
GROUP BY region
ORDER BY region;










