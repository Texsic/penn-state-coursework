-- ============================================================
-- CMPSC 431W Project 1: Valley Manufacturing (VM) Database
-- Complete script: tables, test data, and queries
-- Apache Derby 10.14, run in NetBeans 8.0.2
-- Mohammad Abu Shariha
-- The valley_mfg database is created first with the NetBeans
-- Java DB > Create Database... command.
-- ============================================================

-- ============================================================
-- Part 3: Table creation
-- ============================================================

CREATE TABLE SUPPLIER (
  Supplier_number  INTEGER      NOT NULL,
  Supplier_name    VARCHAR(50)  NOT NULL,
  Hq_city          VARCHAR(40)  NOT NULL,
  Hq_country       VARCHAR(40)  NOT NULL,
  CONSTRAINT pk_supplier PRIMARY KEY (Supplier_number)
);

CREATE TABLE PRODUCT (
  Product_number       INTEGER      NOT NULL,
  Product_name         VARCHAR(40)  NOT NULL,
  Product_description  VARCHAR(80),
  CONSTRAINT pk_product PRIMARY KEY (Product_number)
);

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

CREATE TABLE INSPECTOR (
  Inspector_number INTEGER       NOT NULL,
  Inspector_name   VARCHAR(50)   NOT NULL,
  Annual_salary    DECIMAL(9,2)  NOT NULL,
  Year_joined      SMALLINT      NOT NULL,
  CONSTRAINT pk_inspector PRIMARY KEY (Inspector_number),
  CONSTRAINT chk_inspector_salary CHECK (Annual_salary > 0)
);

CREATE TABLE QUALIFICATION (
  Inspector_number INTEGER  NOT NULL,
  Product_number   INTEGER  NOT NULL,
  CONSTRAINT pk_qualification PRIMARY KEY (Inspector_number, Product_number),
  CONSTRAINT fk_qual_inspector FOREIGN KEY (Inspector_number)
    REFERENCES INSPECTOR (Inspector_number),
  CONSTRAINT fk_qual_product FOREIGN KEY (Product_number)
    REFERENCES PRODUCT (Product_number)
);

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

-- ============================================================
-- Part 4: Test data (parent tables are loaded first)
-- ============================================================

INSERT INTO SUPPLIER (Supplier_number, Supplier_name, Hq_city, Hq_country) VALUES
  (41027, 'Allegheny Motor Works',     'Pittsburgh', 'United States'),
  (41136, 'Rheinland Antriebe GmbH',   'Stuttgart',  'Germany'),
  (41259, 'Hoshino Compressor Co.',    'Osaka',      'Japan'),
  (41384, 'Monterrey Precision Pumps', 'Monterrey',  'Mexico'),
  (41412, 'Hanbit Components',         'Suwon',      'South Korea'),
  (41573, 'Great Lakes Controls Inc.', 'Toledo',     'United States'),
  (41608, 'Pearl River Thermal Co.',   'Guangzhou',  'China');

INSERT INTO PRODUCT (Product_number, Product_name, Product_description) VALUES
  (70115, 'AquaPro FL450',   '4.5 cu. ft. front-load washer'),
  (70122, 'AquaPro TL300',   '4.3 cu. ft. top-load washer with agitator'),
  (70218, 'HeatWave ED450',  '7.4 cu. ft. electric dryer'),
  (70226, 'HeatWave GD470',  '7.4 cu. ft. gas dryer'),
  (70331, 'FrostLine FD26',  '26 cu. ft. French-door refrigerator'),
  (70347, 'FrostLine TF18',  '18 cu. ft. top-freezer refrigerator'),
  (70452, 'CleanSweep DW24', '24 in. built-in dishwasher'),
  (70563, 'ChefLine ER30',   '30 in. electric range with convection oven'),
  (70571, 'ChefLine GR36',   '36 in. gas range with five burners');

-- Part numbers are assigned by each supplier, so the same number can
-- appear for two different suppliers (M-500 and CB-1180 below).
INSERT INTO PART (Supplier_number, Part_number, Part_type, Cost, Product_number) VALUES
  (41027, 'M-500',   'Motor',           142.50, 70115),
  (41027, 'M-520',   'Motor',           118.75, 70122),
  (41027, 'BM-310',  'Motor',            64.20, 70218),
  (41027, 'M-710',   'Motor',            58.90, 70563),
  (41136, 'M-500',   'Motor',            97.80, 70226),
  (41136, 'TR-7781', 'Transmission',     96.40, 70122),
  (41259, 'HC-2200', 'Compressor',      212.00, 70331),
  (41259, 'HC-1600', 'Compressor',      176.50, 70347),
  (41384, 'DP-340',  'Pump',             38.60, 70115),
  (41384, 'DP-355',  'Pump',             36.25, 70122),
  (41384, 'CP-420',  'Pump',             44.80, 70452),
  (41412, 'CB-1180', 'Control board',    88.00, 70115),
  (41412, 'CB-1320', 'Control board',    93.40, 70331),
  (41412, 'CB-1450', 'Control board',    79.95, 70452),
  (41573, 'CB-1180', 'Control board',    72.30, 70218),
  (41573, 'GV-910',  'Gas valve',        57.20, 70226),
  (41573, 'HE-5600', 'Heating element',  49.90, 70563),
  (41608, 'HE-2250', 'Heating element',  41.75, 70218),
  (41608, 'CD-8810', 'Condenser',        84.60, 70331),
  (41608, 'EV-8830', 'Evaporator',       69.40, 70331),
  (41608, 'CD-8740', 'Condenser',        71.25, 70347);

INSERT INTO INSPECTOR (Inspector_number, Inspector_name, Annual_salary, Year_joined) VALUES
  (2104, 'Karen Whitfield', 78500.00, 2009),
  (2117, 'Marcus Delgado',  71200.00, 2014),
  (2135, 'Priya Raman',     83900.00, 2006),
  (2148, 'Thomas O''Neill', 64750.00, 2019),
  (2152, 'Aisha Bello',     69300.00, 2016),
  (2169, 'Daniel Kowalski', 58400.00, 2023),
  (2183, 'Jenna Park',      55900.00, 2025);

INSERT INTO QUALIFICATION (Inspector_number, Product_number) VALUES
  (2104, 70115), (2104, 70122), (2104, 70218), (2104, 70226),
  (2117, 70331), (2117, 70347), (2117, 70452),
  (2135, 70115), (2135, 70331), (2135, 70347), (2135, 70563), (2135, 70571),
  (2148, 70218), (2148, 70226), (2148, 70563), (2148, 70571),
  (2152, 70115), (2152, 70122), (2152, 70218), (2152, 70452),
  (2169, 70331), (2169, 70347), (2169, 70452),
  (2183, 70115), (2183, 70122);

-- Inspection_number counts the inspections recorded on the same date.
INSERT INTO INSPECTION (Inspection_date, Inspection_number, Inspector_number, Product_number, Score) VALUES
  ('2026-01-13', 1, 2117, 70331, 89),
  ('2026-01-13', 2, 2135, 70331, 93),
  ('2026-01-20', 1, 2148, 70226, 64),
  ('2026-01-20', 2, 2104, 70226, 68),
  ('2026-02-03', 1, 2104, 70115, 91),
  ('2026-02-03', 2, 2135, 70115, 88),
  ('2026-02-10', 1, 2104, 70122, 79),
  ('2026-02-24', 1, 2117, 70347, 77),
  ('2026-03-02', 1, 2152, 70122, 83),
  ('2026-03-09', 1, 2104, 70218, 95),
  ('2026-03-09', 2, 2148, 70218, 92),
  ('2026-03-17', 1, 2117, 70452, 82),
  ('2026-03-17', 2, 2152, 70452, 88),
  ('2026-04-07', 1, 2135, 70563, 96),
  ('2026-04-07', 2, 2148, 70563, 94),
  ('2026-04-14', 1, 2148, 70226, 85),
  ('2026-05-05', 1, 2169, 70347, 58),
  ('2026-05-05', 2, 2135, 70347, 74),
  ('2026-05-12', 1, 2152, 70115, 94),
  ('2026-06-02', 1, 2169, 70331, 87),
  ('2026-06-15', 1, 2104, 70115, 86),
  ('2026-07-07', 1, 2148, 70571, 81),
  ('2026-07-07', 2, 2135, 70571, 76),
  ('2026-07-21', 1, 2152, 70122, 90),
  ('2026-08-04', 1, 2148, 70218, 97),
  ('2026-08-18', 1, 2117, 70331, 91),
  ('2026-09-08', 1, 2135, 70115, 90),
  ('2026-09-15', 1, 2152, 70452, 85);

-- Contents of SUPPLIER
SELECT * FROM SUPPLIER;

-- Contents of PRODUCT
SELECT * FROM PRODUCT;

-- Contents of PART
SELECT * FROM PART;

-- Contents of INSPECTOR
SELECT * FROM INSPECTOR;

-- Contents of QUALIFICATION
SELECT * FROM QUALIFICATION;

-- Contents of INSPECTION
SELECT * FROM INSPECTION;

-- Constraint checks: the four INSERTs are rejected on purpose
INSERT INTO INSPECTION VALUES ('2026-09-21', 1, 2169, 70115, 88);
INSERT INTO INSPECTION VALUES ('2026-09-21', 1, 2104, 70115, 105);
INSERT INTO INSPECTION VALUES ('2026-09-15', 1, 2152, 70452, 80);
INSERT INTO PART VALUES (41027, 'M-500', 'Motor', 150.00, 70115);
SELECT Supplier_number, Part_number, Part_type, Cost, Product_number
FROM PART WHERE Part_number IN ('M-500', 'CB-1180');

-- ============================================================
-- Parts 5 and 6: Questions and SQL queries
-- ============================================================

-- Q1. Which suppliers are headquartered outside the United States?
SELECT Supplier_number, Supplier_name, Hq_city, Hq_country
FROM SUPPLIER
WHERE Hq_country <> 'United States'
ORDER BY Hq_country, Supplier_name;

-- Q2. Which outside-supplied parts go into VM's refrigerators, and who supplies each one?
SELECT p.Product_name, pt.Part_number, pt.Part_type, pt.Cost,
       s.Supplier_name, s.Hq_country
FROM PRODUCT p
  JOIN PART pt ON pt.Product_number = p.Product_number
  JOIN SUPPLIER s ON s.Supplier_number = pt.Supplier_number
WHERE p.Product_description LIKE '%refrigerator%'
ORDER BY p.Product_name, pt.Cost DESC;

-- Q3. Which inspections were performed in the third quarter of 2026
--     (July 1 through September 30), and who performed them?
SELECT i.Inspection_date, i.Inspection_number, ins.Inspector_name,
       p.Product_name, i.Score
FROM INSPECTION i
  JOIN INSPECTOR ins ON ins.Inspector_number = i.Inspector_number
  JOIN PRODUCT p ON p.Product_number = i.Product_number
WHERE i.Inspection_date BETWEEN '2026-07-01' AND '2026-09-30'
ORDER BY i.Inspection_date, i.Inspection_number;

-- Q4. How many outside-supplied parts does each product use, and what is
--     their combined cost? Include products that use no supplied parts.
SELECT p.Product_number, p.Product_name,
       COUNT(pt.Part_number) AS Supplied_parts,
       COALESCE(SUM(pt.Cost), 0) AS Total_part_cost
FROM PRODUCT p
  LEFT JOIN PART pt ON pt.Product_number = p.Product_number
GROUP BY p.Product_number, p.Product_name
ORDER BY Total_part_cost DESC;

-- Q5. How many inspections has each inspector performed, and what are the
--     average, lowest, and highest scores each inspector has given?
SELECT ins.Inspector_number, ins.Inspector_name,
       COUNT(i.Score) AS Inspections,
       AVG(CAST(i.Score AS DECIMAL(5,2))) AS Avg_score,
       MIN(i.Score) AS Lowest, MAX(i.Score) AS Highest
FROM INSPECTOR ins
  LEFT JOIN INSPECTION i ON i.Inspector_number = ins.Inspector_number
GROUP BY ins.Inspector_number, ins.Inspector_name
ORDER BY Inspections DESC, ins.Inspector_name;

-- Q6. Which products have an average inspection score below 80?
SELECT p.Product_number, p.Product_name,
       COUNT(*) AS Inspections,
       AVG(CAST(i.Score AS DECIMAL(5,2))) AS Avg_score
FROM PRODUCT p
  JOIN INSPECTION i ON i.Product_number = p.Product_number
GROUP BY p.Product_number, p.Product_name
HAVING AVG(CAST(i.Score AS DECIMAL(5,2))) < 80
ORDER BY Avg_score;

-- Q7. Which part types does VM buy from more than one supplier, and how do
--     the costs of those parts compare?
SELECT Part_type,
       COUNT(DISTINCT Supplier_number) AS Suppliers,
       COUNT(*) AS Parts,
       MIN(Cost) AS Lowest_cost, MAX(Cost) AS Highest_cost,
       AVG(Cost) AS Avg_cost
FROM PART
GROUP BY Part_type
HAVING COUNT(DISTINCT Supplier_number) > 1
ORDER BY Part_type;

-- Q8. Which inspectors earn more than the average inspector salary?
SELECT Inspector_number, Inspector_name, Annual_salary, Year_joined,
       (SELECT AVG(Annual_salary) FROM INSPECTOR) AS Avg_salary
FROM INSPECTOR
WHERE Annual_salary > (SELECT AVG(Annual_salary) FROM INSPECTOR)
ORDER BY Annual_salary DESC;

-- Q9. Which suppliers provide parts for products that have received an
--     inspection score below 70?
SELECT s.Supplier_number, s.Supplier_name, s.Hq_country
FROM SUPPLIER s
WHERE s.Supplier_number IN
      (SELECT pt.Supplier_number
       FROM PART pt
       WHERE pt.Product_number IN
             (SELECT i.Product_number
              FROM INSPECTION i
              WHERE i.Score < 70))
ORDER BY s.Supplier_name;

-- Q10. What is the most expensive outside-supplied part in each product,
--      and who supplies it?
SELECT p.Product_name, pt.Part_number, pt.Part_type, pt.Cost,
       s.Supplier_name
FROM PART pt
  JOIN PRODUCT p ON p.Product_number = pt.Product_number
  JOIN SUPPLIER s ON s.Supplier_number = pt.Supplier_number
WHERE pt.Cost = (SELECT MAX(pt2.Cost)
                 FROM PART pt2
                 WHERE pt2.Product_number = pt.Product_number)
ORDER BY pt.Cost DESC;

-- Q11. Which inspectors are qualified to inspect a product but have never
--      inspected that product?
SELECT ins.Inspector_number, ins.Inspector_name,
       p.Product_number, p.Product_name
FROM QUALIFICATION q
  JOIN INSPECTOR ins ON ins.Inspector_number = q.Inspector_number
  JOIN PRODUCT p ON p.Product_number = q.Product_number
WHERE NOT EXISTS
      (SELECT *
       FROM INSPECTION i
       WHERE i.Inspector_number = q.Inspector_number
         AND i.Product_number = q.Product_number)
ORDER BY ins.Inspector_name, p.Product_number;

-- Q12. Which product has the highest average inspection score?
SELECT p.Product_number, p.Product_name,
       AVG(CAST(i.Score AS DECIMAL(5,2))) AS Avg_score
FROM PRODUCT p
  JOIN INSPECTION i ON i.Product_number = p.Product_number
GROUP BY p.Product_number, p.Product_name
HAVING AVG(CAST(i.Score AS DECIMAL(5,2))) >=
       ALL (SELECT AVG(CAST(Score AS DECIMAL(5,2)))
            FROM INSPECTION
            GROUP BY Product_number);
