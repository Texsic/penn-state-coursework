CREATE TABLE INSPECTOR (
  Inspector_number INTEGER       NOT NULL,
  Inspector_name   VARCHAR(50)   NOT NULL,
  Annual_salary    DECIMAL(9,2)  NOT NULL,
  Year_joined      SMALLINT      NOT NULL,
  CONSTRAINT pk_inspector PRIMARY KEY (Inspector_number),
  CONSTRAINT chk_inspector_salary CHECK (Annual_salary > 0)
);
