-- Q4. How many outside-supplied parts does each product use, and what is
--     their combined cost? Include products that use no supplied parts.
SELECT p.Product_number, p.Product_name,
       COUNT(pt.Part_number) AS Supplied_parts,
       COALESCE(SUM(pt.Cost), 0) AS Total_part_cost
FROM PRODUCT p
  LEFT JOIN PART pt ON pt.Product_number = p.Product_number
GROUP BY p.Product_number, p.Product_name
ORDER BY Total_part_cost DESC;
