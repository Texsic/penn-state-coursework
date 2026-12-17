-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Q13 (Customer service): Which customers have completed a tour but not yet returned a satisfaction rating?
-- Technique: Join with an IS NULL test
SELECT C.Customer_number, C.Cust_fname || ' ' || C.Cust_lname AS Customer,
       C.Contact_phone, T.Tour_id, T.Tour_name, T.Return_date
FROM BOOKING B
     JOIN CUSTOMER C ON C.Customer_number = B.Customer_number
     JOIN TOUR T ON T.Tour_id = B.Tour_id
WHERE B.Satisfaction_rating IS NULL
  AND T.Return_date < CURRENT_DATE
ORDER BY T.Return_date;
