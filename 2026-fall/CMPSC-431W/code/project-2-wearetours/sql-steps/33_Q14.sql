-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q14 (Owners): What average rating have customers given on the tours that each guide has led?
-- Technique: Join of two relationship tables through TOUR, with GROUP BY
SELECT E.Employee_id, E.Emp_fname || ' ' || E.Emp_lname AS Guide,
       COUNT(DISTINCT S.Tour_id) AS Rated_tours, COUNT(*) AS Ratings,
       CAST(AVG(CAST(B.Satisfaction_rating AS DECIMAL(5,3))) + 0.005 AS DECIMAL(3,2)) AS Avg_rating
FROM EMPLOYEE E
     JOIN TOUR_STAFF S ON S.Employee_id = E.Employee_id
     JOIN BOOKING B ON B.Tour_id = S.Tour_id
WHERE S.Tour_role IN ('Guide', 'Driver-guide')
  AND B.Satisfaction_rating IS NOT NULL
GROUP BY E.Employee_id, E.Emp_fname, E.Emp_lname
ORDER BY Avg_rating DESC, Guide;
