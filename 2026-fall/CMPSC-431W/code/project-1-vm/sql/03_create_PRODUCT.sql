CREATE TABLE PRODUCT (
  Product_number       INTEGER      NOT NULL,
  Product_name         VARCHAR(40)  NOT NULL,
  Product_description  VARCHAR(80),
  CONSTRAINT pk_product PRIMARY KEY (Product_number)
);
