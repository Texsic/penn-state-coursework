-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q2 (Sales agent): What is the itinerary of tour 1012: its stops in order, the nights spent at each, and each city's main attraction?
-- Technique: Three-table join on a composite key
SELECT T.Tour_name, S.Stop_number, S.City_name, S.State, S.Nights, C.Main_attraction
FROM TOUR T
     JOIN TOUR_STOP S ON S.Tour_id = T.Tour_id
     JOIN CITY C ON C.City_name = S.City_name AND C.State = S.State
WHERE T.Tour_id = 1012
ORDER BY S.Stop_number;
