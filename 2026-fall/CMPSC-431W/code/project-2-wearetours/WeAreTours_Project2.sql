-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2


-- ============================================================================
-- PART 1: TABLES
-- ============================================================================

-- VEHICLE is created first: Derby cannot resolve EMPLOYEE's self-referencing foreign
-- key until the DBUSER schema exists, and the first CREATE TABLE creates that schema.

CREATE TABLE VEHICLE (
    Vehicle_id          SMALLINT     NOT NULL,
    Vin                 CHAR(17)     NOT NULL,
    Vehicle_type        VARCHAR(14)  NOT NULL,
    Passenger_capacity  SMALLINT     NOT NULL,
    Year_built          SMALLINT     NOT NULL,
    Last_service_miles  INTEGER      NOT NULL,
    Last_service_date   DATE         NOT NULL,
    Retirement_date     DATE,
    CONSTRAINT PK_VEHICLE PRIMARY KEY (Vehicle_id),
    CONSTRAINT UQ_VEHICLE_VIN UNIQUE (Vin),
    CONSTRAINT CHK_VEH_ID CHECK (Vehicle_id BETWEEN 100 AND 999),
    CONSTRAINT CHK_VEH_VIN CHECK (Vin = UPPER(Vin) AND LOCATE(' ', Vin) = 0
        AND LOCATE('I', Vin) = 0 AND LOCATE('O', Vin) = 0 AND LOCATE('Q', Vin) = 0),
    CONSTRAINT CHK_VEH_TYPE CHECK (Vehicle_type IN ('Bus', 'Minibus', 'Van', 'Off-road truck', 'SUV')),
    CONSTRAINT CHK_VEH_CAPACITY CHECK (Passenger_capacity BETWEEN 1 AND 60),
    CONSTRAINT CHK_VEH_YEAR CHECK (Year_built >= 1981),
    CONSTRAINT CHK_VEH_MILES CHECK (Last_service_miles BETWEEN 0 AND 2000000),
    CONSTRAINT CHK_VEH_SERVICE CHECK (YEAR(Last_service_date) >= Year_built),
    CONSTRAINT CHK_VEH_RETIREMENT CHECK (Retirement_date >= Last_service_date)
);

CREATE TABLE EMPLOYEE (
    Employee_id      INTEGER       NOT NULL,
    Emp_fname        VARCHAR(30)   NOT NULL,
    Emp_lname        VARCHAR(30)   NOT NULL,
    Emp_street       VARCHAR(60)   NOT NULL,
    Emp_city         VARCHAR(40)   NOT NULL,
    Emp_state        CHAR(2)       NOT NULL,
    Emp_zip          CHAR(5)       NOT NULL,
    Emp_bdate        DATE          NOT NULL,
    Hire_date        DATE          NOT NULL,
    Separation_date  DATE,
    Salary           DECIMAL(9,2)  NOT NULL,
    Business_phone   CHAR(10)      NOT NULL,
    Home_phone       CHAR(10)      NOT NULL,
    Job_category     VARCHAR(14)   NOT NULL,
    Supervisor_id    INTEGER,
    CONSTRAINT PK_EMPLOYEE PRIMARY KEY (Employee_id),
    CONSTRAINT FK_EMP_SUPERVISOR FOREIGN KEY (Supervisor_id)
        REFERENCES EMPLOYEE (Employee_id) ON DELETE RESTRICT,
    CONSTRAINT CHK_EMP_ID CHECK (Employee_id BETWEEN 10000 AND 99999),
    CONSTRAINT CHK_EMP_NAME CHECK (TRIM(Emp_fname) <> '' AND TRIM(Emp_lname) <> ''),
    CONSTRAINT CHK_EMP_STATE CHECK (Emp_state IN (
        'AL', 'AK', 'AZ', 'AR', 'CA', 'CO', 'CT', 'DE', 'DC', 'FL', 'GA', 'HI', 'ID',
        'IL', 'IN', 'IA', 'KS', 'KY', 'LA', 'ME', 'MD', 'MA', 'MI', 'MN', 'MS', 'MO',
        'MT', 'NE', 'NV', 'NH', 'NJ', 'NM', 'NY', 'NC', 'ND', 'OH', 'OK', 'OR', 'PA',
        'RI', 'SC', 'SD', 'TN', 'TX', 'UT', 'VT', 'VA', 'WA', 'WV', 'WI', 'WY')),
    CONSTRAINT CHK_EMP_ZIP CHECK (SUBSTR(Emp_zip, 1, 1) BETWEEN '0' AND '9'
        AND SUBSTR(Emp_zip, 2, 1) BETWEEN '0' AND '9' AND SUBSTR(Emp_zip, 3, 1) BETWEEN '0' AND '9'
        AND SUBSTR(Emp_zip, 4, 1) BETWEEN '0' AND '9' AND SUBSTR(Emp_zip, 5, 1) BETWEEN '0' AND '9'),
    CONSTRAINT CHK_EMP_AGE CHECK ((YEAR(Hire_date) - YEAR(Emp_bdate)) * 10000
        + (MONTH(Hire_date) - MONTH(Emp_bdate)) * 100 + (DAY(Hire_date) - DAY(Emp_bdate)) >= 180000),
    CONSTRAINT CHK_EMP_SEPARATION CHECK (Separation_date >= Hire_date),
    CONSTRAINT CHK_EMP_SALARY CHECK (Salary > 0 AND Salary < 500000),
    CONSTRAINT CHK_EMP_BUS_PHONE CHECK (CAST(Business_phone AS BIGINT) BETWEEN 2000000000 AND 9999999999),
    CONSTRAINT CHK_EMP_HOME_PHONE CHECK (CAST(Home_phone AS BIGINT) BETWEEN 2000000000 AND 9999999999),
    CONSTRAINT CHK_EMP_JOB CHECK (Job_category IN ('Driver', 'Tour guide', 'Administration', 'Other')),
    CONSTRAINT CHK_EMP_SUPERVISOR CHECK (Supervisor_id <> Employee_id)
);

CREATE TABLE CITY (
    City_name        VARCHAR(40)  NOT NULL,
    State            CHAR(2)      NOT NULL,
    Main_attraction  VARCHAR(80),
    CONSTRAINT PK_CITY PRIMARY KEY (City_name, State),
    CONSTRAINT CHK_CITY_NAME CHECK (TRIM(City_name) <> ''),
    CONSTRAINT CHK_CITY_STATE CHECK (State IN (
        'AL', 'AK', 'AZ', 'AR', 'CA', 'CO', 'CT', 'DE', 'DC', 'FL', 'GA', 'HI', 'ID',
        'IL', 'IN', 'IA', 'KS', 'KY', 'LA', 'ME', 'MD', 'MA', 'MI', 'MN', 'MS', 'MO',
        'MT', 'NE', 'NV', 'NH', 'NJ', 'NM', 'NY', 'NC', 'ND', 'OH', 'OK', 'OR', 'PA',
        'RI', 'SC', 'SD', 'TN', 'TX', 'UT', 'VT', 'VA', 'WA', 'WV', 'WI', 'WY'))
);

CREATE TABLE TOUR (
    Tour_id         SMALLINT     NOT NULL,
    Tour_name       VARCHAR(50)  NOT NULL,
    Departure_date  DATE         NOT NULL,
    Return_date     DATE         NOT NULL,
    Start_city      VARCHAR(40)  NOT NULL,
    Start_state     CHAR(2)      NOT NULL,
    Vehicle_id      SMALLINT     NOT NULL,
    CONSTRAINT PK_TOUR PRIMARY KEY (Tour_id),
    CONSTRAINT FK_TOUR_START_CITY FOREIGN KEY (Start_city, Start_state)
        REFERENCES CITY (City_name, State) ON DELETE RESTRICT,
    CONSTRAINT FK_TOUR_VEHICLE FOREIGN KEY (Vehicle_id)
        REFERENCES VEHICLE (Vehicle_id) ON DELETE RESTRICT,
    CONSTRAINT UQ_TOUR_VEHICLE_DEPART UNIQUE (Vehicle_id, Departure_date),
    CONSTRAINT UQ_TOUR_VEHICLE_RETURN UNIQUE (Vehicle_id, Return_date),
    CONSTRAINT CHK_TOUR_ID CHECK (Tour_id BETWEEN 1000 AND 9999),
    CONSTRAINT CHK_TOUR_NAME CHECK (TRIM(Tour_name) <> ''),
    CONSTRAINT CHK_TOUR_DATES CHECK (Return_date > Departure_date)
);

CREATE TABLE CUSTOMER (
    Customer_number  INTEGER      NOT NULL,
    Cust_fname       VARCHAR(30)  NOT NULL,
    Cust_lname       VARCHAR(30)  NOT NULL,
    Cust_street      VARCHAR(60)  NOT NULL,
    Cust_city        VARCHAR(40)  NOT NULL,
    Cust_state       CHAR(2)      NOT NULL,
    Cust_zip         CHAR(5)      NOT NULL,
    Cust_bdate       DATE         NOT NULL,
    Contact_phone    CHAR(10)     NOT NULL,
    CONSTRAINT PK_CUSTOMER PRIMARY KEY (Customer_number),
    CONSTRAINT CHK_CUST_NUMBER CHECK (Customer_number BETWEEN 100000 AND 999999),
    CONSTRAINT CHK_CUST_NAME CHECK (TRIM(Cust_fname) <> '' AND TRIM(Cust_lname) <> ''),
    CONSTRAINT CHK_CUST_STATE CHECK (Cust_state IN (
        'AL', 'AK', 'AZ', 'AR', 'CA', 'CO', 'CT', 'DE', 'DC', 'FL', 'GA', 'HI', 'ID',
        'IL', 'IN', 'IA', 'KS', 'KY', 'LA', 'ME', 'MD', 'MA', 'MI', 'MN', 'MS', 'MO',
        'MT', 'NE', 'NV', 'NH', 'NJ', 'NM', 'NY', 'NC', 'ND', 'OH', 'OK', 'OR', 'PA',
        'RI', 'SC', 'SD', 'TN', 'TX', 'UT', 'VT', 'VA', 'WA', 'WV', 'WI', 'WY')),
    CONSTRAINT CHK_CUST_ZIP CHECK (SUBSTR(Cust_zip, 1, 1) BETWEEN '0' AND '9'
        AND SUBSTR(Cust_zip, 2, 1) BETWEEN '0' AND '9' AND SUBSTR(Cust_zip, 3, 1) BETWEEN '0' AND '9'
        AND SUBSTR(Cust_zip, 4, 1) BETWEEN '0' AND '9' AND SUBSTR(Cust_zip, 5, 1) BETWEEN '0' AND '9'),
    CONSTRAINT CHK_CUST_PHONE CHECK (CAST(Contact_phone AS BIGINT) BETWEEN 2000000000 AND 9999999999)
);

CREATE TABLE TOUR_STOP (
    Tour_id      SMALLINT     NOT NULL,
    City_name    VARCHAR(40)  NOT NULL,
    State        CHAR(2)      NOT NULL,
    Stop_number  SMALLINT     NOT NULL,
    Nights       SMALLINT     NOT NULL,
    CONSTRAINT PK_TOUR_STOP PRIMARY KEY (Tour_id, City_name, State),
    CONSTRAINT FK_STOP_TOUR FOREIGN KEY (Tour_id)
        REFERENCES TOUR (Tour_id) ON DELETE CASCADE,
    CONSTRAINT FK_STOP_CITY FOREIGN KEY (City_name, State)
        REFERENCES CITY (City_name, State) ON DELETE RESTRICT,
    CONSTRAINT UQ_STOP_NUMBER UNIQUE (Tour_id, Stop_number),
    CONSTRAINT CHK_STOP_NUMBER CHECK (Stop_number BETWEEN 1 AND 30),
    CONSTRAINT CHK_STOP_NIGHTS CHECK (Nights BETWEEN 1 AND 14)
);

CREATE TABLE TOUR_STAFF (
    Employee_id  INTEGER      NOT NULL,
    Tour_id      SMALLINT     NOT NULL,
    Tour_role    VARCHAR(12)  NOT NULL,
    CONSTRAINT PK_TOUR_STAFF PRIMARY KEY (Employee_id, Tour_id),
    CONSTRAINT FK_STAFF_EMPLOYEE FOREIGN KEY (Employee_id)
        REFERENCES EMPLOYEE (Employee_id) ON DELETE RESTRICT,
    CONSTRAINT FK_STAFF_TOUR FOREIGN KEY (Tour_id)
        REFERENCES TOUR (Tour_id) ON DELETE CASCADE,
    CONSTRAINT CHK_STAFF_ROLE CHECK (Tour_role IN ('Driver', 'Guide', 'Driver-guide', 'Support'))
);

CREATE TABLE BOOKING (
    Customer_number      INTEGER       NOT NULL,
    Tour_id              SMALLINT      NOT NULL,
    Booking_date         DATE          NOT NULL,
    Room_type            VARCHAR(6)    NOT NULL,
    Price_paid           DECIMAL(7,2)  NOT NULL,
    Satisfaction_rating  SMALLINT,
    CONSTRAINT PK_BOOKING PRIMARY KEY (Customer_number, Tour_id),
    CONSTRAINT FK_BOOKING_CUSTOMER FOREIGN KEY (Customer_number)
        REFERENCES CUSTOMER (Customer_number) ON DELETE RESTRICT,
    CONSTRAINT FK_BOOKING_TOUR FOREIGN KEY (Tour_id)
        REFERENCES TOUR (Tour_id) ON DELETE CASCADE,
    CONSTRAINT CHK_BOOKING_ROOM CHECK (Room_type IN ('Single', 'Double', 'Triple')),
    CONSTRAINT CHK_BOOKING_PRICE CHECK (Price_paid > 0 AND Price_paid < 50000),
    CONSTRAINT CHK_BOOKING_RATING CHECK (Satisfaction_rating BETWEEN 1 AND 5)
);


-- ============================================================================
-- PART 2: TEST DATA
-- ============================================================================

-- EMPLOYEE: the president first, so that every Supervisor_id refers to a stored employee
INSERT INTO EMPLOYEE VALUES (10001, 'Dana', 'Whitfield', '1421 Harris St', 'State College', 'PA', '16803', '1971-06-14', '2012-03-01', NULL, 148000.00, '8145550101', '8145550147', 'Administration', NULL);
INSERT INTO EMPLOYEE VALUES (10002, 'Marcus', 'Reyes', '205 Church St', 'Boalsburg', 'PA', '16827', '1975-02-09', '2012-03-01', NULL, 112500.00, '8145550102', '8145550153', 'Administration', 10001);
INSERT INTO EMPLOYEE VALUES (10005, 'Priya', 'Nair', '961 Southgate Dr', 'State College', 'PA', '16801', '1988-11-23', '2016-09-12', NULL, 61500.00, '8145550105', '8145550164', 'Administration', 10001);
INSERT INTO EMPLOYEE VALUES (10007, 'Tom', 'Kowalski', '38 Linden Hall Rd', 'Boalsburg', 'PA', '16827', '1969-08-30', '2014-04-21', NULL, 64800.00, '8145550107', '8145550171', 'Driver', 10002);
INSERT INTO EMPLOYEE VALUES (10011, 'Grace', 'Holloway', '114 E Linn St', 'Bellefonte', 'PA', '16823', '1983-05-17', '2015-02-02', NULL, 63200.00, '8145550111', '8145550176', 'Tour guide', 10002);
INSERT INTO EMPLOYEE VALUES (10014, 'Ray', 'Delgado', '52 Main St', 'Pleasant Gap', 'PA', '16823', '1979-12-03', '2017-06-05', NULL, 57900.00, '8145550114', '8145550182', 'Other', 10002);
INSERT INTO EMPLOYEE VALUES (10018, 'Luis', 'Ortega', '1620 Union Ave', 'Altoona', 'PA', '16601', '1985-03-28', '2018-03-19', NULL, 56400.00, '8145550118', '8145550185', 'Driver', 10007);
INSERT INTO EMPLOYEE VALUES (10021, 'Sarah', 'Lindqvist', '77 Mountain St', 'Lemont', 'PA', '16851', '1992-07-11', '2019-05-06', NULL, 54100.00, '8145550121', '8145550188', 'Driver', 10007);
INSERT INTO EMPLOYEE VALUES (10023, 'Jake', 'Morrison', '2481 Horizon Ridge Pkwy', 'Henderson', 'NV', '89052', '1990-10-05', '2020-03-02', NULL, 55800.00, '8145550123', '7025550139', 'Driver', 10007);
INSERT INTO EMPLOYEE VALUES (10026, 'Aisha', 'Bello', '640 W Beaver Ave', 'State College', 'PA', '16801', '1994-01-22', '2021-04-12', NULL, 51700.00, '8145550126', '8145550191', 'Tour guide', 10011);
INSERT INTO EMPLOYEE VALUES (10029, 'Daniel', 'Kim', '1135 E 300 S', 'Salt Lake City', 'UT', '84102', '1996-09-14', '2022-02-28', NULL, 49900.00, '8145550129', '8015550145', 'Tour guide', 10011);
INSERT INTO EMPLOYEE VALUES (10031, 'Brian', 'Foster', '915 Mifflin St', 'Huntingdon', 'PA', '16652', '1989-04-02', '2023-03-13', '2026-08-31', 50500.00, '8145550131', '8145550196', 'Tour guide', 10011);
INSERT INTO EMPLOYEE VALUES (10034, 'Elena', 'Vargas', '212 N Front St', 'Philipsburg', 'PA', '16866', '1998-02-26', '2026-10-19', NULL, 48500.00, '8145550134', '8145550198', 'Tour guide', 10011);

-- VEHICLE
INSERT INTO VEHICLE VALUES (101, '1M8PDMPA5KP061347', 'Bus', 56, 2019, 342615, '2026-11-02', NULL);
INSERT INTO VEHICLE VALUES (102, '2PCH33498GC735218', 'Bus', 52, 2016, 612480, '2026-05-18', '2026-06-30');
INSERT INTO VEHICLE VALUES (103, '1FDFE4FN9MDC12458', 'Minibus', 28, 2021, 98410, '2026-10-21', NULL);
INSERT INTO VEHICLE VALUES (104, '1GB6GUBG3P1142987', 'Minibus', 24, 2023, 41830, '2026-10-15', NULL);
INSERT INTO VEHICLE VALUES (105, 'W1W4EBVYXNP471265', 'Van', 14, 2022, 63270, '2026-08-27', NULL);
INSERT INTO VEHICLE VALUES (106, '1FBAX2C83LKA35870', 'Van', 12, 2020, 87940, '2026-07-09', NULL);
INSERT INTO VEHICLE VALUES (107, '1FDUF5HTXJEC46193', 'Off-road truck', 10, 2018, 112600, '2026-11-12', NULL);
INSERT INTO VEHICLE VALUES (108, '1GNSKCKD5RR203874', 'SUV', 6, 2024, 24150, '2026-09-30', NULL);
INSERT INTO VEHICLE VALUES (109, '1M8PDMPA8TP063921', 'Bus', 56, 2026, 1240, '2026-10-28', NULL);

-- CITY
INSERT INTO CITY VALUES ('Las Vegas', 'NV', NULL);
INSERT INTO CITY VALUES ('Springdale', 'UT', 'Zion National Park');
INSERT INTO CITY VALUES ('Bryce Canyon City', 'UT', 'Bryce Canyon National Park hoodoos');
INSERT INTO CITY VALUES ('Page', 'AZ', 'Antelope Canyon and Horseshoe Bend');
INSERT INTO CITY VALUES ('Grand Canyon Village', 'AZ', 'Grand Canyon South Rim');
INSERT INTO CITY VALUES ('Sedona', 'AZ', 'Red Rock Scenic Byway');
INSERT INTO CITY VALUES ('Moab', 'UT', 'Arches National Park');
INSERT INTO CITY VALUES ('Santa Fe', 'NM', 'Historic Plaza and Canyon Road galleries');
INSERT INTO CITY VALUES ('Gettysburg', 'PA', 'Gettysburg National Military Park');
INSERT INTO CITY VALUES ('Nashville', 'TN', 'Grand Ole Opry');
INSERT INTO CITY VALUES ('Memphis', 'TN', 'Graceland and Beale Street');
INSERT INTO CITY VALUES ('New Orleans', 'LA', 'French Quarter jazz clubs');
INSERT INTO CITY VALUES ('Salt Lake City', 'UT', 'Temple Square');
INSERT INTO CITY VALUES ('Jackson', 'WY', 'Grand Teton National Park');
INSERT INTO CITY VALUES ('West Yellowstone', 'MT', 'Old Faithful and the Yellowstone geyser basins');
INSERT INTO CITY VALUES ('Cody', 'WY', 'Buffalo Bill Center of the West');
INSERT INTO CITY VALUES ('Boston', 'MA', 'Freedom Trail');
INSERT INTO CITY VALUES ('Portland', 'ME', 'Portland Head Light');
INSERT INTO CITY VALUES ('Bar Harbor', 'ME', 'Acadia National Park');
INSERT INTO CITY VALUES ('Stowe', 'VT', 'Mount Mansfield and the Stowe Recreation Path');
INSERT INTO CITY VALUES ('Seattle', 'WA', 'Pike Place Market');
INSERT INTO CITY VALUES ('Port Angeles', 'WA', 'Olympic National Park and Hurricane Ridge');
INSERT INTO CITY VALUES ('Astoria', 'OR', 'Astoria Column');
INSERT INTO CITY VALUES ('Portland', 'OR', 'International Rose Test Garden');
INSERT INTO CITY VALUES ('Miami', 'FL', NULL);
INSERT INTO CITY VALUES ('Key Largo', 'FL', 'John Pennekamp Coral Reef State Park');
INSERT INTO CITY VALUES ('Key West', 'FL', 'Mallory Square sunset celebration');

-- CUSTOMER
INSERT INTO CUSTOMER VALUES (231045, 'Margaret', 'Chen', '5532 Beacon St', 'Pittsburgh', 'PA', '15217', '1956-03-12', '4125550131');
INSERT INTO CUSTOMER VALUES (231078, 'Robert', 'Chen', '5532 Beacon St', 'Pittsburgh', 'PA', '15217', '1954-11-02', '4125550131');
INSERT INTO CUSTOMER VALUES (231102, 'James', 'Okafor', '780 Neil Ave', 'Columbus', 'OH', '43215', '1962-07-21', '6145550144');
INSERT INTO CUSTOMER VALUES (231140, 'Linda', 'Okafor', '780 Neil Ave', 'Columbus', 'OH', '43215', '1964-01-30', '6145550144');
INSERT INTO CUSTOMER VALUES (231187, 'Patricia', 'Gallagher', '2015 Locust St', 'Philadelphia', 'PA', '19103', '1958-09-08', '2155550172');
INSERT INTO CUSTOMER VALUES (231216, 'William', 'Harris', '905 Cathedral St', 'Baltimore', 'MD', '21201', '1960-12-15', '4105550158');
INSERT INTO CUSTOMER VALUES (231254, 'Susan', 'Martinez', '1408 Kinney Ave', 'Austin', 'TX', '78704', '1967-04-27', '5125550119');
INSERT INTO CUSTOMER VALUES (231299, 'David', 'Martinez', '1408 Kinney Ave', 'Austin', 'TX', '78704', '1965-08-19', '5125550119');
INSERT INTO CUSTOMER VALUES (231333, 'Karen', 'Novak', '2271 W 14th St', 'Cleveland', 'OH', '44113', '1971-02-14', '2165550163');
INSERT INTO CUSTOMER VALUES (231368, 'Thomas', 'Brennan', '48 Marlborough St', 'Boston', 'MA', '02116', '1959-05-05', '6175550127');
INSERT INTO CUSTOMER VALUES (231402, 'Emily', 'Brennan', '112 Farmington Ave', 'Hartford', 'CT', '06105', '1988-10-09', '8605550181');
INSERT INTO CUSTOMER VALUES (231447, 'Michael', 'Rossi', '318 Mt Prospect Ave', 'Newark', 'NJ', '07104', '1963-06-30', '9735550149');
INSERT INTO CUSTOMER VALUES (231489, 'Barbara', 'Lewis', '730 W College Ave', 'State College', 'PA', '16801', '1952-08-03', '8145550193');
INSERT INTO CUSTOMER VALUES (231512, 'Kevin', 'Nguyen', '1580 The Alameda', 'San Jose', 'CA', '95126', '1975-03-22', '4085550136');
INSERT INTO CUSTOMER VALUES (231560, 'Angela', 'Rivera', '4021 N 7th Ave', 'Phoenix', 'AZ', '85013', '1970-11-11', '6025550178');
INSERT INTO CUSTOMER VALUES (231603, 'Charles', 'Whitaker', '2109 Belmont Blvd', 'Nashville', 'TN', '37212', '1955-01-25', '6155550152');
INSERT INTO CUSTOMER VALUES (231648, 'Sofia', 'Martinez', '1408 Kinney Ave', 'Austin', 'TX', '78704', '2001-06-18', '5125550124');

-- TOUR
INSERT INTO TOUR VALUES (1001, 'Canyon Country Explorer', '2026-04-12', '2026-04-18', 'Las Vegas', 'NV', 102);
INSERT INTO TOUR VALUES (1002, 'Music Cities of the South', '2026-04-26', '2026-05-01', 'Nashville', 'TN', 103);
INSERT INTO TOUR VALUES (1003, 'Yellowstone and Grand Teton', '2026-06-14', '2026-06-21', 'Salt Lake City', 'UT', 101);
INSERT INTO TOUR VALUES (1004, 'Sedona and Grand Canyon Escape', '2026-06-16', '2026-06-19', 'Las Vegas', 'NV', 105);
INSERT INTO TOUR VALUES (1005, 'Pacific Northwest Explorer', '2026-08-23', '2026-08-28', 'Seattle', 'WA', 104);
INSERT INTO TOUR VALUES (1006, 'Canyon Country Explorer', '2026-09-13', '2026-09-19', 'Las Vegas', 'NV', 103);
INSERT INTO TOUR VALUES (1007, 'New England Fall Foliage', '2026-09-27', '2026-10-02', 'Boston', 'MA', 101);
INSERT INTO TOUR VALUES (1008, 'New England Fall Foliage', '2026-10-04', '2026-10-09', 'Boston', 'MA', 104);
INSERT INTO TOUR VALUES (1009, 'Canyon Backroads Off-Road', '2026-10-06', '2026-10-10', 'Salt Lake City', 'UT', 107);
INSERT INTO TOUR VALUES (1010, 'Florida Keys Getaway', '2027-01-17', '2027-01-21', 'Miami', 'FL', 106);
INSERT INTO TOUR VALUES (1011, 'Sedona and Grand Canyon Escape', '2027-02-14', '2027-02-17', 'Las Vegas', 'NV', 108);
INSERT INTO TOUR VALUES (1012, 'Canyon Country Explorer', '2027-03-21', '2027-03-27', 'Las Vegas', 'NV', 101);
INSERT INTO TOUR VALUES (1013, 'Music Cities of the South', '2027-03-24', '2027-03-29', 'Nashville', 'TN', 103);

-- TOUR_STOP
INSERT INTO TOUR_STOP VALUES (1001, 'Springdale', 'UT', 1, 2);
INSERT INTO TOUR_STOP VALUES (1001, 'Bryce Canyon City', 'UT', 2, 1);
INSERT INTO TOUR_STOP VALUES (1001, 'Page', 'AZ', 3, 2);
INSERT INTO TOUR_STOP VALUES (1001, 'Grand Canyon Village', 'AZ', 4, 1);
INSERT INTO TOUR_STOP VALUES (1002, 'Memphis', 'TN', 1, 2);
INSERT INTO TOUR_STOP VALUES (1002, 'New Orleans', 'LA', 2, 3);
INSERT INTO TOUR_STOP VALUES (1003, 'Jackson', 'WY', 1, 2);
INSERT INTO TOUR_STOP VALUES (1003, 'West Yellowstone', 'MT', 2, 3);
INSERT INTO TOUR_STOP VALUES (1003, 'Cody', 'WY', 3, 2);
INSERT INTO TOUR_STOP VALUES (1004, 'Sedona', 'AZ', 1, 2);
INSERT INTO TOUR_STOP VALUES (1004, 'Grand Canyon Village', 'AZ', 2, 1);
INSERT INTO TOUR_STOP VALUES (1005, 'Port Angeles', 'WA', 1, 2);
INSERT INTO TOUR_STOP VALUES (1005, 'Astoria', 'OR', 2, 1);
INSERT INTO TOUR_STOP VALUES (1005, 'Portland', 'OR', 3, 2);
INSERT INTO TOUR_STOP VALUES (1006, 'Springdale', 'UT', 1, 2);
INSERT INTO TOUR_STOP VALUES (1006, 'Bryce Canyon City', 'UT', 2, 1);
INSERT INTO TOUR_STOP VALUES (1006, 'Page', 'AZ', 3, 2);
INSERT INTO TOUR_STOP VALUES (1006, 'Grand Canyon Village', 'AZ', 4, 1);
INSERT INTO TOUR_STOP VALUES (1007, 'Portland', 'ME', 1, 1);
INSERT INTO TOUR_STOP VALUES (1007, 'Bar Harbor', 'ME', 2, 2);
INSERT INTO TOUR_STOP VALUES (1007, 'Stowe', 'VT', 3, 2);
INSERT INTO TOUR_STOP VALUES (1008, 'Portland', 'ME', 1, 1);
INSERT INTO TOUR_STOP VALUES (1008, 'Bar Harbor', 'ME', 2, 2);
INSERT INTO TOUR_STOP VALUES (1008, 'Stowe', 'VT', 3, 2);
INSERT INTO TOUR_STOP VALUES (1009, 'Moab', 'UT', 1, 3);
INSERT INTO TOUR_STOP VALUES (1009, 'Bryce Canyon City', 'UT', 2, 1);
INSERT INTO TOUR_STOP VALUES (1010, 'Key Largo', 'FL', 1, 1);
INSERT INTO TOUR_STOP VALUES (1010, 'Key West', 'FL', 2, 3);
INSERT INTO TOUR_STOP VALUES (1011, 'Sedona', 'AZ', 1, 2);
INSERT INTO TOUR_STOP VALUES (1011, 'Grand Canyon Village', 'AZ', 2, 1);
INSERT INTO TOUR_STOP VALUES (1012, 'Springdale', 'UT', 1, 2);
INSERT INTO TOUR_STOP VALUES (1012, 'Bryce Canyon City', 'UT', 2, 1);
INSERT INTO TOUR_STOP VALUES (1012, 'Page', 'AZ', 3, 2);
INSERT INTO TOUR_STOP VALUES (1012, 'Grand Canyon Village', 'AZ', 4, 1);
INSERT INTO TOUR_STOP VALUES (1013, 'Memphis', 'TN', 1, 2);
INSERT INTO TOUR_STOP VALUES (1013, 'New Orleans', 'LA', 2, 3);

-- TOUR_STAFF
INSERT INTO TOUR_STAFF VALUES (10007, 1001, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10031, 1001, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10018, 1002, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10026, 1002, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10007, 1003, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10011, 1003, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10014, 1003, 'Support');
INSERT INTO TOUR_STAFF VALUES (10023, 1004, 'Driver-guide');
INSERT INTO TOUR_STAFF VALUES (10021, 1005, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10031, 1005, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10018, 1006, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10029, 1006, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10007, 1007, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10011, 1007, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10021, 1008, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10026, 1008, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10023, 1009, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10029, 1009, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10023, 1010, 'Driver-guide');
INSERT INTO TOUR_STAFF VALUES (10021, 1011, 'Driver-guide');
INSERT INTO TOUR_STAFF VALUES (10007, 1012, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10034, 1012, 'Guide');
INSERT INTO TOUR_STAFF VALUES (10018, 1013, 'Driver');
INSERT INTO TOUR_STAFF VALUES (10026, 1013, 'Guide');

-- BOOKING
INSERT INTO BOOKING VALUES (231045, 1001, '2025-10-02', 'Double', 2695.00, 5);
INSERT INTO BOOKING VALUES (231078, 1001, '2025-10-02', 'Double', 2695.00, 5);
INSERT INTO BOOKING VALUES (231216, 1001, '2026-01-15', 'Single', 3795.00, 3);
INSERT INTO BOOKING VALUES (231102, 1002, '2025-12-08', 'Double', 2195.00, 4);
INSERT INTO BOOKING VALUES (231140, 1002, '2025-12-08', 'Double', 2195.00, 5);
INSERT INTO BOOKING VALUES (231447, 1002, '2026-02-20', 'Single', 2895.00, 2);
INSERT INTO BOOKING VALUES (231603, 1002, '2025-09-30', 'Single', 2695.00, 5);
INSERT INTO BOOKING VALUES (231187, 1003, '2025-11-12', 'Single', 4395.00, 5);
INSERT INTO BOOKING VALUES (231254, 1003, '2026-01-28', 'Double', 3595.00, 5);
INSERT INTO BOOKING VALUES (231299, 1003, '2026-01-28', 'Double', 3595.00, 4);
INSERT INTO BOOKING VALUES (231333, 1004, '2026-03-03', 'Single', 2395.00, 5);
INSERT INTO BOOKING VALUES (231512, 1004, '2026-04-22', 'Single', 2395.00, 4);
INSERT INTO BOOKING VALUES (231560, 1004, '2026-02-10', 'Single', 2395.00, NULL);
INSERT INTO BOOKING VALUES (231102, 1005, '2026-05-19', 'Double', 2595.00, 5);
INSERT INTO BOOKING VALUES (231140, 1005, '2026-05-19', 'Double', 2595.00, 5);
INSERT INTO BOOKING VALUES (231368, 1005, '2026-02-06', 'Double', 2495.00, 4);
INSERT INTO BOOKING VALUES (231402, 1005, '2026-02-06', 'Double', 2495.00, NULL);
INSERT INTO BOOKING VALUES (231333, 1006, '2026-06-29', 'Single', 3695.00, NULL);
INSERT INTO BOOKING VALUES (231489, 1006, '2026-03-02', 'Single', 3595.00, 5);
INSERT INTO BOOKING VALUES (231560, 1006, '2026-07-14', 'Single', 3695.00, 4);
INSERT INTO BOOKING VALUES (231045, 1007, '2026-05-04', 'Double', 2495.00, 4);
INSERT INTO BOOKING VALUES (231078, 1007, '2026-05-04', 'Double', 2495.00, 4);
INSERT INTO BOOKING VALUES (231603, 1007, '2026-03-11', 'Single', 3145.00, 5);
INSERT INTO BOOKING VALUES (231368, 1007, '2026-08-31', 'Single', 3245.00, 5);
INSERT INTO BOOKING VALUES (231187, 1008, '2026-07-07', 'Single', 3345.00, 4);
INSERT INTO BOOKING VALUES (231489, 1008, '2026-04-01', 'Single', 3245.00, 5);
INSERT INTO BOOKING VALUES (231254, 1008, '2026-06-30', 'Double', 2595.00, 3);
INSERT INTO BOOKING VALUES (231299, 1008, '2026-06-30', 'Double', 2595.00, 4);
INSERT INTO BOOKING VALUES (231216, 1009, '2026-05-26', 'Single', 2795.00, 5);
INSERT INTO BOOKING VALUES (231447, 1009, '2026-07-20', 'Single', 2795.00, 4);
INSERT INTO BOOKING VALUES (231402, 1009, '2026-09-08', 'Single', 2795.00, 5);
INSERT INTO BOOKING VALUES (231045, 1010, '2026-10-19', 'Double', 2045.00, NULL);
INSERT INTO BOOKING VALUES (231078, 1010, '2026-10-19', 'Double', 2045.00, NULL);
INSERT INTO BOOKING VALUES (231254, 1010, '2026-07-10', 'Triple', 1645.00, NULL);
INSERT INTO BOOKING VALUES (231299, 1010, '2026-07-10', 'Triple', 1645.00, NULL);
INSERT INTO BOOKING VALUES (231648, 1010, '2026-07-10', 'Triple', 1745.00, NULL);
INSERT INTO BOOKING VALUES (231187, 1011, '2026-08-03', 'Single', 2395.00, NULL);
INSERT INTO BOOKING VALUES (231216, 1011, '2026-10-30', 'Single', 2595.00, NULL);
INSERT INTO BOOKING VALUES (231333, 1011, '2026-09-22', 'Single', 2595.00, NULL);
INSERT INTO BOOKING VALUES (231489, 1011, '2026-11-05', 'Single', 2595.00, NULL);
INSERT INTO BOOKING VALUES (231512, 1011, '2026-06-15', 'Single', 2495.00, NULL);
INSERT INTO BOOKING VALUES (231560, 1011, '2026-10-12', 'Single', 2595.00, NULL);
INSERT INTO BOOKING VALUES (231102, 1012, '2026-09-01', 'Double', 2695.00, NULL);
INSERT INTO BOOKING VALUES (231140, 1012, '2026-09-01', 'Double', 2695.00, NULL);
INSERT INTO BOOKING VALUES (231368, 1012, '2026-10-05', 'Double', 2895.00, NULL);
INSERT INTO BOOKING VALUES (231402, 1012, '2026-10-05', 'Double', 2895.00, NULL);
INSERT INTO BOOKING VALUES (231603, 1012, '2026-11-16', 'Single', 3795.00, NULL);


-- ============================================================================
-- PART 3: CONSTRAINT CHECKS (every statement in this part is expected to fail)
-- ============================================================================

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


-- ============================================================================
-- PART 4: ON DELETE CASCADE DEMONSTRATION
-- ============================================================================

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


-- ============================================================================
-- PART 5: QUESTIONS AND QUERIES
-- ============================================================================

-- Q1 (Sales agent): Which tours depart after today, and when does each one leave and return?
-- Technique: Selection with a date condition and ORDER BY
SELECT Tour_id, Tour_name, Departure_date, Return_date, Start_city, Start_state
FROM TOUR
WHERE Departure_date > CURRENT_DATE
ORDER BY Departure_date;

-- Q2 (Sales agent): What is the itinerary of tour 1012: its stops in order, the nights spent at each, and each city's main attraction?
-- Technique: Three-table join on a composite key
SELECT T.Tour_name, S.Stop_number, S.City_name, S.State, S.Nights, C.Main_attraction
FROM TOUR T
     JOIN TOUR_STOP S ON S.Tour_id = T.Tour_id
     JOIN CITY C ON C.City_name = S.City_name AND C.State = S.State
WHERE T.Tour_id = 1012
ORDER BY S.Stop_number;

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

-- Q4 (Operations manager): Who is the supervisor of each current employee?
-- Technique: Recursive (self) outer join with COALESCE
SELECT E.Employee_id, E.Emp_fname || ' ' || E.Emp_lname AS Employee, E.Job_category,
       COALESCE(S.Emp_fname || ' ' || S.Emp_lname, 'None (president)') AS Supervisor
FROM EMPLOYEE E
     LEFT OUTER JOIN EMPLOYEE S ON S.Employee_id = E.Supervisor_id
WHERE E.Separation_date IS NULL
ORDER BY E.Employee_id;

-- Q5 (Operations manager): Which employees are scheduled to work on upcoming tours, in what role, and with which vehicle?
-- Technique: Four-table join
SELECT T.Departure_date, T.Tour_id, T.Tour_name,
       E.Emp_fname || ' ' || E.Emp_lname AS Employee, S.Tour_role,
       V.Vehicle_id, V.Vehicle_type
FROM TOUR T
     JOIN TOUR_STAFF S ON S.Tour_id = T.Tour_id
     JOIN EMPLOYEE E ON E.Employee_id = S.Employee_id
     JOIN VEHICLE V ON V.Vehicle_id = T.Vehicle_id
WHERE T.Departure_date > CURRENT_DATE
ORDER BY T.Departure_date, S.Tour_role;

-- Q6 (Operations manager): How many tours has each current employee worked on or been scheduled for, in each role?
-- Technique: Outer join, GROUP BY, and conditional counting with CASE
SELECT E.Employee_id, E.Emp_fname || ' ' || E.Emp_lname AS Employee, E.Job_category,
       COUNT(S.Tour_id) AS Tours,
       SUM(CASE WHEN S.Tour_role = 'Driver' THEN 1 ELSE 0 END) AS Driver,
       SUM(CASE WHEN S.Tour_role = 'Guide' THEN 1 ELSE 0 END) AS Guide,
       SUM(CASE WHEN S.Tour_role = 'Driver-guide' THEN 1 ELSE 0 END) AS Driver_guide,
       SUM(CASE WHEN S.Tour_role = 'Support' THEN 1 ELSE 0 END) AS Support
FROM EMPLOYEE E
     LEFT OUTER JOIN TOUR_STAFF S ON S.Employee_id = E.Employee_id
WHERE E.Separation_date IS NULL
GROUP BY E.Employee_id, E.Emp_fname, E.Emp_lname, E.Job_category
ORDER BY Tours DESC, E.Employee_id;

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

-- Q9 (Marketing): Which customers have spent more than $8,000 with the company, and on how many tours?
-- Technique: GROUP BY with HAVING
SELECT C.Customer_number, C.Cust_fname || ' ' || C.Cust_lname AS Customer,
       COUNT(*) AS Tours_booked, SUM(B.Price_paid) AS Total_spent
FROM CUSTOMER C
     JOIN BOOKING B ON B.Customer_number = C.Customer_number
GROUP BY C.Customer_number, C.Cust_fname, C.Cust_lname
HAVING SUM(B.Price_paid) > 8000
ORDER BY Total_spent DESC;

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

-- Q11 (Tour planner): Which stored cities are not used by any tour, either as a starting city or as a stop?
-- Technique: NOT EXISTS subqueries
SELECT C.City_name, C.State, C.Main_attraction
FROM CITY C
WHERE NOT EXISTS (SELECT * FROM TOUR_STOP S
                  WHERE S.City_name = C.City_name AND S.State = C.State)
  AND NOT EXISTS (SELECT * FROM TOUR T
                  WHERE T.Start_city = C.City_name AND T.Start_state = C.State)
ORDER BY C.State, C.City_name;

-- Q12 (Fleet manager): How many days ago was each vehicle in service last serviced, and which ones are due for service (more than 90 days)?
-- Technique: Date arithmetic with TIMESTAMPDIFF and a CASE expression
SELECT Vehicle_id, Vehicle_type, Last_service_date, Last_service_miles,
       {fn TIMESTAMPDIFF(SQL_TSI_DAY, Last_service_date, CURRENT_DATE)} AS Days_since,
       CASE WHEN {fn TIMESTAMPDIFF(SQL_TSI_DAY, Last_service_date, CURRENT_DATE)} > 90
            THEN 'Due for service' ELSE 'OK' END AS Status
FROM VEHICLE
WHERE Retirement_date IS NULL
ORDER BY Days_since DESC;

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

-- Q14 (Owners): What average rating have customers given on the tours that each guide has led?
-- Technique: Join of two relationship tables through TOUR, with GROUP BY
SELECT E.Employee_id, E.Emp_fname || ' ' || E.Emp_lname AS Guide,
       COUNT(DISTINCT S.Tour_id) AS Rated_tours, COUNT(*) AS Ratings,
       CAST(AVG(CAST(B.Satisfaction_rating AS DECIMAL(5,3))) + 0.005 AS DECIMAL(3,2)) AS Avg_rating
FROM EMPLOYEE E
     JOIN TOUR_STAFF S ON S.Employee_id = E.Employee_id
     JOIN BOOKING B ON B.Tour_id = S.Tour_id
WHERE S.Tour_role IN ('Guide', 'Driver-guide')
  AND B.Satisfaction_rating IS NOT NULL
GROUP BY E.Employee_id, E.Emp_fname, E.Emp_lname
ORDER BY Avg_rating DESC, Guide;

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
