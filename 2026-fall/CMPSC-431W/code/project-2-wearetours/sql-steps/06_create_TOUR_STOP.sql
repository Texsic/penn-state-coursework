-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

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
