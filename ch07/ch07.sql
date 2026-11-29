SELECT department_id,
       LISTAGG(emp_name, ',') WITHIN GROUP (ORDER BY emp_name) AS empnames
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id;
--- ==================================2
SELECT department_id,
       SUBSTR(SYS_CONNECT_BY_PATH(emp_name, ','), 2) AS empnames
FROM (
         SELECT department_id,
                emp_name,
                ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY emp_name) AS seq,
                COUNT(*) OVER (PARTITION BY department_id) AS cnt
         FROM employees
         WHERE department_id IS NOT NULL
     )
WHERE seq = cnt
START WITH seq = 1
CONNECT BY PRIOR seq + 1 = seq
       AND PRIOR department_id = department_id
ORDER BY department_id;

--- Q7.2 ====================================================
SELECT employee_id,
       emp_name,
       hire_date,
       LEAD(hire_date) OVER (ORDER BY hire_date) AS retire_date
FROM employees
WHERE job_id = 'SH_CLERK'
ORDER BY hire_date;

--- Q7.3 ======================================================
WITH basis AS (
    SELECT WIDTH_BUCKET(TO_NUMBER(TO_CHAR(SYSDATE, 'YYYY')) - c.cust_year_of_birth, 10, 90, 8) AS age_bucket,
           s.amount_sold
    FROM sales s, customers c
    WHERE s.cust_id = c.cust_id
      AND s.sales_month = '200112'
)
SELECT CASE
           WHEN age_bucket = 9 THEN '90대 이상'
           ELSE age_bucket * 10 || '대'
           END AS 연령대,
       SUM(amount_sold) AS 매출금액
FROM basis
GROUP BY age_bucket
ORDER BY age_bucket;





















