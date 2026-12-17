-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

-- Add a test tour with one stop, one staff member, and one booking.
INSERT INTO TOUR VALUES (1099, 'Cascade Test Tour', '2027-05-09', '2027-05-12', 'Las Vegas', 'NV', 105);
INSERT INTO TOUR_STOP VALUES (1099, 'Sedona', 'AZ', 1, 3);
INSERT INTO TOUR_STAFF VALUES (10023, 1099, 'Driver-guide');
INSERT INTO BOOKING VALUES (231648, 1099, '2026-11-20', 'Single', 2395.00, NULL);
-- Cancel the tour. ON DELETE CASCADE removes its stop, staff assignment, and booking (A13).
DELETE FROM TOUR WHERE Tour_id = 1099;
SELECT (SELECT COUNT(*) FROM TOUR WHERE Tour_id = 1099) AS Tours,
       (SELECT COUNT(*) FROM TOUR_STOP WHERE Tour_id = 1099) AS Stops,
       (SELECT COUNT(*) FROM TOUR_STAFF WHERE Tour_id = 1099) AS Staff,
       (SELECT COUNT(*) FROM BOOKING WHERE Tour_id = 1099) AS Bookings
FROM SYSIBM.SYSDUMMY1;
