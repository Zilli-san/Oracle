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