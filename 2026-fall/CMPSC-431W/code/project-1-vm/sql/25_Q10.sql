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
