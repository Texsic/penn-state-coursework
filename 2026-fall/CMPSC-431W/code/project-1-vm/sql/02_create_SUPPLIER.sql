CREATE TABLE SUPPLIER (
  Supplier_number  INTEGER      NOT NULL,
  Supplier_name    VARCHAR(50)  NOT NULL,
  Hq_city          VARCHAR(40)  NOT NULL,
  Hq_country       VARCHAR(40)  NOT NULL,
  CONSTRAINT pk_supplier PRIMARY KEY (Supplier_number)
);
