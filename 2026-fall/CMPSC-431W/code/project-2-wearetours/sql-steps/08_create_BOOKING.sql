-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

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
