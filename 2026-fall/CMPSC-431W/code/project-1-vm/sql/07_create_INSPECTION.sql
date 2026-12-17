CREATE TABLE INSPECTION (
  Inspection_date    DATE      NOT NULL,
  Inspection_number  SMALLINT  NOT NULL,
  Inspector_number   INTEGER   NOT NULL,
  Product_number     INTEGER   NOT NULL,
  Score              SMALLINT  NOT NULL,
  CONSTRAINT pk_inspection PRIMARY KEY (Inspection_date, Inspection_number),
  CONSTRAINT fk_insp_qualification FOREIGN KEY (Inspector_number, Product_number)
    REFERENCES QUALIFICATION (Inspector_number, Product_number),
  CONSTRAINT chk_insp_score CHECK (Score BETWEEN 1 AND 100)
);
