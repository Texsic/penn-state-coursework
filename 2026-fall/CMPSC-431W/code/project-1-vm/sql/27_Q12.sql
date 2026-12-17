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
