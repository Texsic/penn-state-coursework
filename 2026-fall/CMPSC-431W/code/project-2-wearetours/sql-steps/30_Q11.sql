-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q11 (Tour planner): Which stored cities are not used by any tour, either as a starting city or as a stop?
-- Technique: NOT EXISTS subqueries
SELECT C.City_name, C.State, C.Main_attraction
FROM CITY C
WHERE NOT EXISTS (SELECT * FROM TOUR_STOP S
                  WHERE S.City_name = C.City_name AND S.State = C.State)
  AND NOT EXISTS (SELECT * FROM TOUR T
                  WHERE T.Start_city = C.City_name AND T.Start_state = C.State)
ORDER BY C.State, C.City_name;
