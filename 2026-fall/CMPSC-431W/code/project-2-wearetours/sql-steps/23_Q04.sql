-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q4 (Operations manager): Who is the supervisor of each current employee?
-- Technique: Recursive (self) outer join with COALESCE
SELECT E.Employee_id, E.Emp_fname || ' ' || E.Emp_lname AS Employee, E.Job_category,
       COALESCE(S.Emp_fname || ' ' || S.Emp_lname, 'None (president)') AS Supervisor
FROM EMPLOYEE E
     LEFT OUTER JOIN EMPLOYEE S ON S.Employee_id = E.Supervisor_id
WHERE E.Separation_date IS NULL
ORDER BY E.Employee_id;
