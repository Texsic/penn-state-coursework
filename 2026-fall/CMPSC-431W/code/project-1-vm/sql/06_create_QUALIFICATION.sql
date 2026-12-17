CREATE TABLE QUALIFICATION (
  Inspector_number INTEGER  NOT NULL,
  Product_number   INTEGER  NOT NULL,
  CONSTRAINT pk_qualification PRIMARY KEY (Inspector_number, Product_number),
  CONSTRAINT fk_qual_inspector FOREIGN KEY (Inspector_number)
    REFERENCES INSPECTOR (Inspector_number),
  CONSTRAINT fk_qual_product FOREIGN KEY (Product_number)
    REFERENCES PRODUCT (Product_number)
);
