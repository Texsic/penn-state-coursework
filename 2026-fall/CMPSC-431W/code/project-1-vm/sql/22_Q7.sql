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
