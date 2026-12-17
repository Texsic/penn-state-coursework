-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q3 (Sales agent): How many seats are still open on each upcoming tour?
-- Technique: Outer join, GROUP BY, and arithmetic on an aggregate
SELECT T.Tour_id, T.Tour_name, T.Departure_date, V.Vehicle_type,
       V.Passenger_capacity AS Capacity,
       COUNT(B.Customer_number) AS Booked,
       V.Passenger_capacity - COUNT(B.Customer_number) AS Seats_left
FROM TOUR T
     JOIN VEHICLE V ON V.Vehicle_id = T.Vehicle_id
     LEFT OUTER JOIN BOOKING B ON B.Tour_id = T.Tour_id
WHERE T.Departure_date > CURRENT_DATE
GROUP BY T.Tour_id, T.Tour_name, T.Departure_date, V.Vehicle_type, V.Passenger_capacity
ORDER BY T.Departure_date;
