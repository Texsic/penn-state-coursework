-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q8 (Owners): How much revenue did each completed tour bring in, and what was the average price per customer?
-- Technique: Join with COUNT, SUM, and AVG
SELECT T.Tour_id, T.Tour_name, T.Departure_date, COUNT(*) AS Customers,
       SUM(B.Price_paid) AS Revenue,
       CAST(AVG(B.Price_paid) + 0.005 AS DECIMAL(7,2)) AS Avg_price
FROM TOUR T
     JOIN BOOKING B ON B.Tour_id = T.Tour_id
WHERE T.Return_date < CURRENT_DATE
GROUP BY T.Tour_id, T.Tour_name, T.Departure_date
ORDER BY Revenue DESC;
