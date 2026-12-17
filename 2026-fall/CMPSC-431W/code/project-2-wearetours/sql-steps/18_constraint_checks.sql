-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Every statement in this file is expected to fail.

-- 1. A tour cannot return before it departs (CHK_TOUR_DATES).
INSERT INTO TOUR VALUES (1099, 'Constraint Test', '2027-05-12', '2027-05-09', 'Las Vegas', 'NV', 105);

-- 2. A vehicle cannot start two tours on the same day (UQ_TOUR_VEHICLE_DEPART).
INSERT INTO TOUR VALUES (1099, 'Constraint Test', '2027-03-21', '2027-03-24', 'Las Vegas', 'NV', 101);

-- 3. A tour must use a stored vehicle (FK_TOUR_VEHICLE).
INSERT INTO TOUR VALUES (1099, 'Constraint Test', '2027-05-09', '2027-05-12', 'Las Vegas', 'NV', 110);

-- 4. A stop must be a stored city (FK_STOP_CITY).
INSERT INTO TOUR_STOP VALUES (1012, 'Flagstaff', 'AZ', 5, 1);

-- 5. Two stops on one tour cannot have the same stop number (UQ_STOP_NUMBER).
INSERT INTO TOUR_STOP VALUES (1012, 'Sedona', 'AZ', 2, 1);

-- 6. An employee cannot be his or her own supervisor (CHK_EMP_SUPERVISOR).
UPDATE EMPLOYEE SET Supervisor_id = 10007 WHERE Employee_id = 10007;

-- 7. A room type must be Single, Double, or Triple (CHK_BOOKING_ROOM).
INSERT INTO BOOKING VALUES (231648, 1013, '2026-11-20', 'Suite', 2995.00, NULL);

-- 8. A satisfaction rating must be from 1 to 5 (CHK_BOOKING_RATING).
UPDATE BOOKING SET Satisfaction_rating = 6 WHERE Customer_number = 231447 AND Tour_id = 1009;

-- 9. A phone number has ten digits and starts with 2 to 9 (CHK_CUST_PHONE).
INSERT INTO CUSTOMER VALUES (231700, 'Test', 'Customer', '1 Main St', 'Erie', 'PA', '16501', '1980-01-01', '1145550100');

-- 10. A vehicle that has been used on a tour cannot be deleted (FK_TOUR_VEHICLE, ON DELETE RESTRICT).
DELETE FROM VEHICLE WHERE Vehicle_id = 102;
