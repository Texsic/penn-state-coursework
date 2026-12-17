CREATE TABLE PART (
  Supplier_number  INTEGER       NOT NULL,
  Part_number      VARCHAR(20)   NOT NULL,
  Part_type        VARCHAR(30)   NOT NULL,
  Cost             DECIMAL(8,2)  NOT NULL,
  Product_number   INTEGER       NOT NULL,
  CONSTRAINT pk_part PRIMARY KEY (Supplier_number, Part_number),
  CONSTRAINT fk_part_supplier FOREIGN KEY (Supplier_number)
    REFERENCES SUPPLIER (Supplier_number),
  CONSTRAINT fk_part_product FOREIGN KEY (Product_number)
    REFERENCES PRODUCT (Product_number),
  CONSTRAINT chk_part_cost CHECK (Cost > 0)
);
