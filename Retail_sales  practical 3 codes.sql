---Question 1

SELECT *
FROM `practical-3-big-query-494109.retail_sales.data`
WHERE EXTRACT(year FROM Date) = 2023;

---Question 2

SELECT *
FROM `practical-3-big-query-494109.retail_sales.data`
WHERE
  `Total Amount` > (
    SELECT AVG(`Total Amount`)
    FROM `practical-3-big-query-494109.retail_sales.data`
  );

-----Questionn 3

SELECT sum(`Total Amount`) AS Total_Revenue
FROM `practical-3-big-query-494109.retail_sales.data`;

-----QuESTION 4

SELECT DISTINCT `Product Category`
FROM `practical-3-big-query-494109.retail_sales.data`;

----Question 5

SELECT `Product Category`, sum(Quantity) AS Total_Quantity
FROM `practical-3-big-query-494109.retail_sales.data`
GROUP BY `Product Category`;

-----Question 6
SELECT
  `Customer ID`,
  `Age`,
  CASE
    WHEN Age < 30 THEN 'Youth'
    WHEN Age BETWEEN 30 AND 59 THEN 'Adult'
    ELSE 'Senior'
    END
    AS `Age_group`
FROM `practical-3-big-query-494109.retail_sales.data`;

-----Question 7

SELECT `Gender`, countif(`Total Amount` > 500) AS `High_Value_transaction`
FROM `practical-3-big-query-494109.retail_sales.data`
GROUP BY `Gender`;

-----Question 8

SELECT `Product Category`, SUM(`Total Amount`) AS `Total_Revenue`
FROM `practical-3-big-query-494109.retail_sales.data`
GROUP BY `Product Category`
HAVING SUM(`Total Amount`) > 5000;

-----Question 9

SELECT
  `Transaction ID`,
  `Price per Unit`,
  CASE
    WHEN `Price per Unit` < 50 THEN 'Cheap'
    WHEN `Price per Unit` BETWEEN 50 AND 200 THEN 'Moderate'
    ELSE 'Expensive'
    END
    AS `Unit_Cost_Category`
FROM `practical-3-big-query-494109.retail_sales.data`;

-----Question 10

SELECT
  `Customer ID`,
  `Age`,
  `Total Amount`,
  CASE WHEN `Total Amount` > 1000 THEN 'High' ELSE 'Low' END AS `Spending Level`
FROM `practical-3-big-query-494109.retail_sales.data`
WHERE `Age` >= 40;
