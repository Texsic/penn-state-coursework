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
