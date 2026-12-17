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
