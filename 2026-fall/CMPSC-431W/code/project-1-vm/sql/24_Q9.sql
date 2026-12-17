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
