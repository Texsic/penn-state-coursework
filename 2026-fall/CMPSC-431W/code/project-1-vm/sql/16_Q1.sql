-- Q1. Which suppliers are headquartered outside the United States?
SELECT Supplier_number, Supplier_name, Hq_city, Hq_country
FROM SUPPLIER
WHERE Hq_country <> 'United States'
ORDER BY Hq_country, Supplier_name;
