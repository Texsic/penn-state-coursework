-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q1 (Sales agent): Which tours depart after today, and when does each one leave and return?
-- Technique: Selection with a date condition and ORDER BY
SELECT Tour_id, Tour_name, Departure_date, Return_date, Start_city, Start_state
FROM TOUR
WHERE Departure_date > CURRENT_DATE
ORDER BY Departure_date;
