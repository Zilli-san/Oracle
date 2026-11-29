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























