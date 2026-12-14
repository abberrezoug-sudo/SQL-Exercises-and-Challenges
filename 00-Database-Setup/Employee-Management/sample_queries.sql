USE employee_management;

SELECT e.first_name, e.last_name, d.department_name,
       m.first_name AS manager_first_name, e.salary
FROM employees AS e
JOIN departments AS d ON d.department_id = e.department_id
LEFT JOIN employees AS m ON m.employee_id = e.manager_id
ORDER BY d.department_name, e.salary DESC;

SELECT d.department_name, AVG(e.salary) AS average_salary
FROM departments AS d
JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY average_salary DESC;
