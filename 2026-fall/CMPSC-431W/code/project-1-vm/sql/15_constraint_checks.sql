-- Constraint checks: each of the four INSERTs below should be rejected.
-- 1) Inspector 2169 is not qualified for product 70115 (FK_INSP_QUALIFICATION)
INSERT INTO INSPECTION VALUES ('2026-09-21', 1, 2169, 70115, 88);
-- 2) A score of 105 is outside the range 1-100 (CHK_INSP_SCORE)
INSERT INTO INSPECTION VALUES ('2026-09-21', 1, 2104, 70115, 105);
-- 3) Inspection number 1 on 2026-09-15 already exists (PK_INSPECTION)
INSERT INTO INSPECTION VALUES ('2026-09-15', 1, 2152, 70452, 80);
-- 4) Allegheny Motor Works already has a part numbered M-500 (PK_PART)
INSERT INTO PART VALUES (41027, 'M-500', 'Motor', 150.00, 70115);
-- The same part number is allowed for different suppliers:
SELECT Supplier_number, Part_number, Part_type, Cost, Product_number
FROM PART WHERE Part_number IN ('M-500', 'CB-1180');
