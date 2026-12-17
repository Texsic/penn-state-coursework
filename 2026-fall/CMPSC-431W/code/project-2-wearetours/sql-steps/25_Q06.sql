-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q6 (Operations manager): How many tours has each current employee worked on or been scheduled for, in each role?
-- Technique: Outer join, GROUP BY, and conditional counting with CASE
SELECT E.Employee_id, E.Emp_fname || ' ' || E.Emp_lname AS Employee, E.Job_category,
       COUNT(S.Tour_id) AS Tours,
       SUM(CASE WHEN S.Tour_role = 'Driver' THEN 1 ELSE 0 END) AS Driver,
       SUM(CASE WHEN S.Tour_role = 'Guide' THEN 1 ELSE 0 END) AS Guide,
       SUM(CASE WHEN S.Tour_role = 'Driver-guide' THEN 1 ELSE 0 END) AS Driver_guide,
       SUM(CASE WHEN S.Tour_role = 'Support' THEN 1 ELSE 0 END) AS Support
FROM EMPLOYEE E
     LEFT OUTER JOIN TOUR_STAFF S ON S.Employee_id = E.Employee_id
WHERE E.Separation_date IS NULL
GROUP BY E.Employee_id, E.Emp_fname, E.Emp_lname, E.Job_category
ORDER BY Tours DESC, E.Employee_id;
