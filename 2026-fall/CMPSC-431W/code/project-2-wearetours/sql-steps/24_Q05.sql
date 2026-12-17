-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q5 (Operations manager): Which employees are scheduled to work on upcoming tours, in what role, and with which vehicle?
-- Technique: Four-table join
SELECT T.Departure_date, T.Tour_id, T.Tour_name,
       E.Emp_fname || ' ' || E.Emp_lname AS Employee, S.Tour_role,
       V.Vehicle_id, V.Vehicle_type
FROM TOUR T
     JOIN TOUR_STAFF S ON S.Tour_id = T.Tour_id
     JOIN EMPLOYEE E ON E.Employee_id = S.Employee_id
     JOIN VEHICLE V ON V.Vehicle_id = T.Vehicle_id
WHERE T.Departure_date > CURRENT_DATE
ORDER BY T.Departure_date, S.Tour_role;
