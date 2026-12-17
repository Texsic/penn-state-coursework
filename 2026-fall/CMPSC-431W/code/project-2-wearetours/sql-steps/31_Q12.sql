-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q12 (Fleet manager): How many days ago was each vehicle in service last serviced, and which ones are due for service (more than 90 days)?
-- Technique: Date arithmetic with TIMESTAMPDIFF and a CASE expression
SELECT Vehicle_id, Vehicle_type, Last_service_date, Last_service_miles,
       {fn TIMESTAMPDIFF(SQL_TSI_DAY, Last_service_date, CURRENT_DATE)} AS Days_since,
       CASE WHEN {fn TIMESTAMPDIFF(SQL_TSI_DAY, Last_service_date, CURRENT_DATE)} > 90
            THEN 'Due for service' ELSE 'OK' END AS Status
FROM VEHICLE
WHERE Retirement_date IS NULL
ORDER BY Days_since DESC;
