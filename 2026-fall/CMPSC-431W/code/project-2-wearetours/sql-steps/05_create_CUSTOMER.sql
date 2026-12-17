-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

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
