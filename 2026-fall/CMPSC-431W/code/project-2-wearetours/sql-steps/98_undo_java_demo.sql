-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Undoes the two changes made during the Java program demonstration.
DELETE FROM BOOKING WHERE Customer_number = 231447 AND Tour_id = 1013;
UPDATE BOOKING SET Satisfaction_rating = NULL WHERE Customer_number = 231560 AND Tour_id = 1004;
