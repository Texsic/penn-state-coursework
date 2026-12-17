-- Q2. Which outside-supplied parts go into VM's refrigerators, and who supplies each one?
SELECT p.Product_name, pt.Part_number, pt.Part_type, pt.Cost,
       s.Supplier_name, s.Hq_country
FROM PRODUCT p
  JOIN PART pt ON pt.Product_number = p.Product_number
  JOIN SUPPLIER s ON s.Supplier_number = pt.Supplier_number
WHERE p.Product_description LIKE '%refrigerator%'
ORDER BY p.Product_name, pt.Cost DESC;
