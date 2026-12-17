-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q9 (Marketing): Which customers have spent more than $8,000 with the company, and on how many tours?
-- Technique: GROUP BY with HAVING
SELECT C.Customer_number, C.Cust_fname || ' ' || C.Cust_lname AS Customer,
       COUNT(*) AS Tours_booked, SUM(B.Price_paid) AS Total_spent
FROM CUSTOMER C
     JOIN BOOKING B ON B.Customer_number = C.Customer_number
GROUP BY C.Customer_number, C.Cust_fname, C.Cust_lname
HAVING SUM(B.Price_paid) > 8000
ORDER BY Total_spent DESC;
