SELECT e.employee_id AS 사번,
       e.emp_name AS 사원명,
       j.job_title AS job명칭,
       h.start_date AS job시작일자,
       h.end_date AS job종료일자,
       d.department_name AS job수행부서명
FROM employees e,
     job_history h,
     jobs j,
     departments d
WHERE e.employee_id = h.employee_id
  AND h.job_id = j.job_id
  AND h.department_id = d.department_id
  AND e.employee_id = 101
ORDER BY h.start_date;

--- Q6.2 ============================================================
SELECT a.employee_id, a.emp_name, b.job_id, b.department_id
FROM employees a,
     job_history b
WHERE a.employee_id = b.employee_id(+)
  AND a.department_id(+) = b.department_id;

--- FIXED VERSION======================================================
SELECT a.employee_id, a.emp_name, b.job_id, b.department_id
FROM employees a,
     job_history b
WHERE a.employee_id = b.employee_id(+)
  AND a.department_id = b.department_id(+);

---Q6.3 ====================================================================
SELECT d.department_id, d.department_name, h.employee_id
FROM departments d, job_history h
WHERE d.department_id = h.department_id(+)
  AND h.department_id(+) IN (110);

SELECT d.department_id, d.department_name, h.employee_id
FROM departments d, job_history h
WHERE d.department_id = h.department_id(+)
  AND h.department_id(+) IN (110, 20);

--- Q6.4 =====================================================================
SELECT a.department_id, a.department_name
FROM departments a, employees b
WHERE a.department_id = b.department_id
  AND b.salary > 3000
ORDER BY a.department_name;
--- ===============================================================
SELECT a.department_id, a.department_name
FROM departments a
         INNER JOIN employees b
                    ON a.department_id = b.department_id
WHERE b.salary > 3000
ORDER BY a.department_name;

--- Q6.5 =====================================================================
SELECT a.department_id, a.department_name
FROM departments a
WHERE EXISTS (
    SELECT 1
    FROM job_history b
    WHERE a.department_id = b.department_id
);

--- ================================================================
SELECT a.department_id, a.department_name
FROM departments a
WHERE a.department_id IN (
    SELECT department_id
    FROM job_history
);

--- Q6.6 ==============================================================
SELECT t.years,
       t.employee_id,
       e.emp_name,
       t.amount_sold,
       CASE WHEN t.amount_sold = m.max_sold THEN 'MAX' ELSE 'MIN' END AS max_min
FROM (
         SELECT SUBSTR(s.sales_month, 1, 4) AS years,
                s.employee_id,
                SUM(s.amount_sold) AS amount_sold
         FROM sales s, customers c, countries n
         WHERE s.cust_id = c.cust_id
           AND c.country_id = n.country_id
           AND n.country_name = 'Italy'
         GROUP BY SUBSTR(s.sales_month, 1, 4), s.employee_id
     ) t,
     (
         SELECT years,
                MAX(amount_sold) AS max_sold,
                MIN(amount_sold) AS min_sold
         FROM (
                  SELECT SUBSTR(s.sales_month, 1, 4) AS years,
                         s.employee_id,
                         SUM(s.amount_sold) AS amount_sold
                  FROM sales s, customers c, countries n
                  WHERE s.cust_id = c.cust_id
                    AND c.country_id = n.country_id
                    AND n.country_name = 'Italy'
                  GROUP BY SUBSTR(s.sales_month, 1, 4), s.employee_id
              )
         GROUP BY years
     ) m,
     employees e
WHERE t.years = m.years
  AND (t.amount_sold = m.max_sold OR t.amount_sold = m.min_sold)
  AND t.employee_id = e.employee_id
ORDER BY t.years, t.amount_sold DESC;










