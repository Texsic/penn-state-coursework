-- Q8. Which inspectors earn more than the average inspector salary?
SELECT Inspector_number, Inspector_name, Annual_salary, Year_joined,
       (SELECT AVG(Annual_salary) FROM INSPECTOR) AS Avg_salary
FROM INSPECTOR
WHERE Annual_salary > (SELECT AVG(Annual_salary) FROM INSPECTOR)
ORDER BY Annual_salary DESC;
