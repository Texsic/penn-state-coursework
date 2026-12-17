-- Part 4: test data (parent tables are loaded first)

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
