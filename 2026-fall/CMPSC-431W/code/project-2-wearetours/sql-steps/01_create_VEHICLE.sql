-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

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
