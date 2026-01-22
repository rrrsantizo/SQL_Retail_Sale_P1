-- CREATE TABLE--

CREATE TABLE Retail_Sales (
  transactions_id INT PRIMARY KEY,
  sale_date	DATE,
  sale_time	TIME,
  customer_id INT,
  gender VARCHAR(15), 
  age	INT,
  category	VARCHAR(15),
  quantiy	INT,
  price_per_unit FLOAT,
  cogs	FlOAT,
 total_sale FLOAT
);
-- DATA EXPLORATION_1--
SELECT * FROM Retail_Sales
LIMIT 100;

SELECT count(*) 
FROM Retail_Sales

SELECT * FROM Retail_Sales
WHERE transactions_id IS NULL


SELECT * FROM Retail_Sales
WHERE sale_date	 IS NULL

--DATA EXPLORATION_2--

SELECT * FROM Retail_Sales
WHERE  transactions_id IS NULL
  OR 
  sale_date	 IS NULL
  OR
  sale_time	IS NULL
  OR 
  customer_id IS NULL
  OR
  gender IS NULL
  OR 
  age IS NULL
  OR 
  category IS NULL
  OR 
  quantiy IS NULL
  OR
  price_per_unit IS NULL
  OR 
  cogs IS NULL
  OR 
 total_sale IS NULL

 
 -- DATA CLEANING -- 

 
DELETE FROM Retail_Sales
WHERE  transactions_id IS NULL
  OR 
  sale_date	 IS NULL
  OR
  sale_time	IS NULL
  OR 
  customer_id IS NULL
  OR
  gender IS NULL
  OR 
  age IS NULL
  OR 
  category IS NULL
  OR 
  quantiy IS NULL
  OR
  price_per_unit IS NULL
  OR 
  cogs IS NULL
  OR 
 total_sale IS NULL;


--DATA_EXPLORATION_3--
-- How many sales we have? 1987
SELECT count(*)  as Total_Sales FROM Retail_Sales


-- How many customers we have 155

SELECT COUNT ( DISTINCT customer_id)  as Total_Sales FROM Retail_Sales

-- how many cateogry we have 3 & Name

SELECT COUNT ( DISTINCT category)  as Total_Sales FROM Retail_Sales
SELECT DISTINCT category  FROM Retail_Sales

-- Business and answers 



Q.1 -- Retrieve all columns for sales made on '2022-11-05'. A 11 

SELECT *  FROM Retail_Sales
WHERE sale_date = '2022-11-05';

Q.2 -- Transactions for 'Clothing' with quantity > 4 in Nov-2022.

SELECT Category,
       sum(quantiy)
FROM Retail_Sales
WHERE Category = 'Clothing'
   
Group by 1


Q.3 -- Calculate total_sale for each category.

SELECT Category,
SUM(total_sale) as Sales_Categry,
COUNT (*) as total_orders
From Retail_Sales
GROUP BY 1

Q.4 -- Find average age of customers in 'Beauty'.

SELECT ROUND(AVG(age),2) as Average_age
FROM Retail_Sales
WHERE Category  = 'Beauty'

Q.5 -- Transactions where total_sale > 1000.
SELECT *
FROM Retail_Sales
WHERE total_sale >= 1000
ORDER BY total_sale DESC
Q.6 -- Transaction count by gender and category.
SELECT
category,
gender,
Count(*) AS Trans_Number
FROM Retail_sales
GROUP
BY category,
gender

Q.7 -- Avg sale/month and best month per year.

SELECT *

FROM(SELECT 
       EXTRACT(Year FROM sale_date) AS  year,
       EXTRACT(Month FROM sale_date) AS  month,
       avg(Total_sale) as Avg,
       RANK() OVER(PARTITION BY EXTRACT (YEAR FROM sale_date ) ORDER BY avg(Total_sale) DESC) as Rank
FROM Retail_sales
Group BY 1,2) AS Table_1
WHERE Rank = 1
--ORDER BY  1,3 DESC

Q.8 -- Top 5 customers by total sales.

SELECT customer_id,
SUM(total_sale) AS sale
FROM Retail_sales
Group by 1
ORDER BY 2 DESC
LIMIT 5


Q.9 -- Unique customers per category.
SELECT 

category,
Count(Distinct customer_id) AS uniqui_Customer
FROM Retail_sales
Group by category

Q.10 -- Orders by shift (Morning, Afternoon, Evening).

WITH hourly_sale AS(
SELECT *,
      CASE 
	  WHEN EXTRACT( HOUR FROM  sale_time) <12 THEN 'Morning'
	  WHEN EXTRACT( HOUR FROM  sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
	  ELSE 'Evening'
	  END as shift
FROM Retail_sales
)
SELECT shift, 
COUNT(*) AS total_ORDERS
FROM hourly_sale
GROUP BY shift