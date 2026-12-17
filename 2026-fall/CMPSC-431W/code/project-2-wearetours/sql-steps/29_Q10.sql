-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q10 (Marketing): Which customers paid more than the average price for the same tour and room type, so that they can be told about early-booking discounts?
-- Technique: Correlated subquery
SELECT B.Tour_id, B.Room_type, C.Cust_fname || ' ' || C.Cust_lname AS Customer,
       B.Booking_date, B.Price_paid
FROM BOOKING B
     JOIN CUSTOMER C ON C.Customer_number = B.Customer_number
WHERE B.Price_paid > (SELECT AVG(B2.Price_paid)
                      FROM BOOKING B2
                      WHERE B2.Tour_id = B.Tour_id AND B2.Room_type = B.Room_type)
ORDER BY B.Tour_id, B.Room_type, Customer;
