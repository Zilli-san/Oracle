DROP TABLE IF EXISTS ex3_6 PURGE;
DROP TABLE IF EXISTS ex3_3 PURGE;


CREATE TABLE ex3_6 (
                       employee_id  NUMBER(6),
                       emp_name     VARCHAR2(80),
                       salary       NUMBER(8, 2),
                       manager_id   NUMBER(6)
);

INSERT INTO ex3_6 (employee_id, emp_name, salary, manager_id)
SELECT employee_id, emp_name, salary, manager_id
FROM employees
WHERE manager_id = 124
  AND salary BETWEEN 2000 AND 3000;

COMMIT;

SELECT *
FROM ex3_6
ORDER BY employee_id;


--- Q3.2 ==========================================

CREATE TABLE ex3_3 (
                       employee_id  NUMBER,
                       bonus_amt    NUMBER DEFAULT 0
);

DELETE ex3_3;

INSERT INTO ex3_3 (employee_id)
SELECT e.employee_id
FROM employees e, sales s
WHERE e.employee_id = s.employee_id
  AND s.sales_month BETWEEN '200010' AND '200012'
GROUP BY e.employee_id;

COMMIT;

SELECT *
FROM ex3_3
ORDER BY employee_id;

























