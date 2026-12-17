-- Q6. Which products have an average inspection score below 80?
SELECT p.Product_number, p.Product_name,
       COUNT(*) AS Inspections,
       AVG(CAST(i.Score AS DECIMAL(5,2))) AS Avg_score
FROM PRODUCT p
  JOIN INSPECTION i ON i.Product_number = p.Product_number
GROUP BY p.Product_number, p.Product_name
HAVING AVG(CAST(i.Score AS DECIMAL(5,2))) < 80
ORDER BY Avg_score;
