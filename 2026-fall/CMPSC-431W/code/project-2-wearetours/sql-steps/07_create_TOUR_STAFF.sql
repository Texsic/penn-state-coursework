-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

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
