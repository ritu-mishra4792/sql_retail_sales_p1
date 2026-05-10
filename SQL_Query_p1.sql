--Create Table
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales (
transactions_id	INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender	VARCHAR(15),
age	 INT,
category VARCHAR (15),
quantity	INT,
price_per_unit FLOAT,
cogs FLOAT,
total_sale FLOAT
);


SELECT *FROM retail_sales
LIMIT 10 ;

SELECT COUNT(*) FROM retail_sales


--Data cleaning

SELECT * FROM retail_sales
WHERE 
      transactions_id IS NULL
	  OR
	  sale_date IS NULL
	  OR
	  sale_time IS NULL
	  OR
	  gender IS NULL
	  OR
	  category IS NULL
	  OR
	  cogs IS NULL
	  OR 
	  total_sale IS NULL ;

DELETE FROM retail_sales
WHERE
     transactions_id IS NULL
	  OR
	  sale_date IS NULL
	  OR
	  sale_time IS NULL
	  OR
	  gender IS NULL
	  OR
	  category IS NULL
	  OR
	  cogs IS NULL
	  OR 
	  total_sale IS NULL ;

--Data exploration 
-- How many sales do we have?

SELECT COUNT (*) AS Total_sales FROM retail_sales;

--How many unique customers do we have?

SELECT COUNT( DISTINCT customer_id) FROM retail_sales;

--How many categories do we have?
SELECT DISTINCT category AS total_sale FROM retail_sales;

-- Alter column name
ALTER TABLE retail_sales
RENAME COLUMN quantiy TO quantity;

--Data analysis and business key problems and Solutions

--retrieve  all columns for sales made on ' 2022-11-05.'
SELECT * FROM retail_sales
WHERE Sale_date = '2022-11-05' ;

--retrieve all transactions where the category is 'clothing', and the quantity sold is more than 3 in the month of 
--nov-2022.

SELECT *
FROM retail_sales
WHERE category = 'Clothing'
AND To_CHAR (sale_date,'yyyy-mm')='2022-11'
AND quantity>3;

--Calculate the total sale for each category
SELECT category , SUM(total_sale) FROM retail_sales AS net_sale
GROUP BY category; 

--Find the average age of customers who purchased items from the ' Beauty' category.

SELECT  ROUND(AVG(age),2) AS average_age
FROM retail_sales
WHERE category = 'Beauty'

--find all transactions where the total sale is greater than 1000.
SELECT * FROM retail_sales
WHERE total_sale > 1000;

--find the total number of transactions made by each gender and each category
SELECT category,gender, COUNT(*) AS total_transaction
FROM retail_sales
GROUP BY 1,2
ORDER BY 1,2

-- Calculate the average sale of each month. Find out the best-selling month in each year.
SELECT
       year,
	   month,
	   avg_sale
FROM
(
SELECT
      EXTRACT(YEAR FROM Sale_date ) AS Year,
	  EXTRACT(MONTH FROM Sale_date ) AS Month,
	  AVG(total_Sale) AS avg_sale,
	  RANK() OVER(PARTITION BY EXTRACT (YEAR FROM Sale_date ) ORDER BY AVG(total_Sale)DESC) AS rank
FROM retail_sales
GROUP BY 1,2
)
AS t1
WHERE RANK = 1

--Find the top 5 customers based on the highest total sales.
SELECT DISTINCT customer_id,SUM(total_sale) AS total_sales FROM retail_sales 
GROUP BY 1 
ORDER BY 2 DESC LIMIT 5;

--find the number of unique customers who purchased the item from each category
SELECT category ,count(DISTINCT customer_id) AS cnt_unique_cus
FROM retail_sales
GROUP BY category;

--create each shift and the number of orders ( Example - morning <=12,Afternoon between 12 & 17,evening > 17)
WITH hourly_sale
AS
(
SELECT * ,
    CASE 
	   WHEN EXTRACT(HOUR FROM SALE_time) < 12 THEN 'Morning'
	   WHEN EXTRACT(HOUR FROM SALE_time) BETWEEN 12 AND 17 THEN 'Afternoon'
	   ELSE 'Evening'
	   END AS shift
From retail_sales
)
SELECT shift,
          COUNT(*) AS total_orders
		  FROM hourly_sale
          GROUP BY shift
	   
-- END OF PROJECT;
