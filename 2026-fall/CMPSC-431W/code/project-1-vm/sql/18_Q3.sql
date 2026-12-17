-- Q3. Which inspections were performed in the third quarter of 2026
--     (July 1 through September 30), and who performed them?
SELECT i.Inspection_date, i.Inspection_number, ins.Inspector_name,
       p.Product_name, i.Score
FROM INSPECTION i
  JOIN INSPECTOR ins ON ins.Inspector_number = i.Inspector_number
  JOIN PRODUCT p ON p.Product_number = i.Product_number
WHERE i.Inspection_date BETWEEN '2026-07-01' AND '2026-09-30'
ORDER BY i.Inspection_date, i.Inspection_number;
