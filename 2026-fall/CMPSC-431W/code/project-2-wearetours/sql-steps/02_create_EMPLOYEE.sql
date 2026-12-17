-- CMPSC 431W Project 2: We Are Tours database
-- Mohammad Abu Shariha, Fall 2026
-- Apache Derby 10.14.2.0 (Java DB) in NetBeans 8.0.2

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
