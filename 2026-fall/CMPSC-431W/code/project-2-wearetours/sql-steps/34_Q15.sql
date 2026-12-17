-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q15 (Marketing): Which customers who have completed a tour have already booked another tour that has not departed yet?
-- Technique: Set operation (INTERSECT)
SELECT C.Customer_number, C.Cust_fname, C.Cust_lname
FROM CUSTOMER C
     JOIN BOOKING B ON B.Customer_number = C.Customer_number
     JOIN TOUR T ON T.Tour_id = B.Tour_id
WHERE T.Return_date < CURRENT_DATE
INTERSECT
SELECT C.Customer_number, C.Cust_fname, C.Cust_lname
FROM CUSTOMER C
     JOIN BOOKING B ON B.Customer_number = C.Customer_number
     JOIN TOUR T ON T.Tour_id = B.Tour_id
WHERE T.Departure_date > CURRENT_DATE
ORDER BY 3, 2;
