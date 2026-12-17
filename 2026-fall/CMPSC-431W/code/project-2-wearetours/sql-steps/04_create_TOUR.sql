-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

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
