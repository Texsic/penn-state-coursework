-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q7 (Owners): What is the average satisfaction rating of each trip, and how many ratings is it based on?
-- Technique: GROUP BY with AVG, COUNT, MIN, and MAX
SELECT T.Tour_name, COUNT(*) AS Ratings,
       CAST(AVG(CAST(B.Satisfaction_rating AS DECIMAL(5,3))) + 0.005 AS DECIMAL(3,2)) AS Avg_rating,
       MIN(B.Satisfaction_rating) AS Lowest, MAX(B.Satisfaction_rating) AS Highest
FROM TOUR T
     JOIN BOOKING B ON B.Tour_id = T.Tour_id
WHERE B.Satisfaction_rating IS NOT NULL
GROUP BY T.Tour_name
ORDER BY Avg_rating DESC, T.Tour_name;
