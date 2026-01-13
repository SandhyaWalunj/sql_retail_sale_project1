USE sql_project_s1;

SHOW TABLES;

DESC retail_sale;

 SELECT * FROM retail_sale;
 
SELECT
COUNT(*)
FROM retail_sale;
 
SELECT * FROM retail_sale
WHERE
 transactions_id IS NULL
 OR
 sale_date IS NULL
 OR
 customer_id IS NULL
 OR
 gender IS NULL
 OR
 age IS NULL
 OR
 category IS NULL
 OR
 quantity IS NULL
 OR
 price_per_unit IS NULL
 OR
 cogs IS NULL
 OR 
 total_sale IS NULL;

/* how many total sale */
SELECT COUNT(*) as total_sale FROM retail_sale;
 
 /* how many unique customer we have? */
 SELECT COUNT(DISTINCT customer_id) as total_sale  FROM retail_sale;
 
 SELECT COUNT(DISTINCT category) as total_sale  FROM retail_sale;
 
  SELECT DISTINCT category FROM retail_sale;
  
  /* 1. Write SQL query to retrive all columns for sale made on '2022-11-05'*/
  SELECT * FROM retail_sale
  WHERE sale_date= '2022-11-05';
  
   /* 2. Write SQL query to retrive all the transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov '2022'*/
 SELECT *
FROM retail_sale
WHERE category = 'Clothing'
  AND DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
  AND quantity >= 4;

   /* 3. Write SQL query to calculate total sale from each category */
SELECT category,
SUM(total_sale),
COUNT(*) as total_orders
FROM retail_sale
GROUP BY 1;

   /* 4. Write SQL query to calculate avg age of customers who purchased item from the 'Beauty' category */
SELECT ROUND(avg(age), 2) as avg_age
FROM retail_sale
WHERE category = 'Beauty';

   /* 5. Write SQL query to find all the transactions where total_sale is greater than 1000 */
SELECT *
FROM retail_sale
WHERE total_sale >1000;

   /* 6. Write SQL query to find all the transactions(transactions_id) made by each gender and each category */
SELECT category, gender,
COUNT(*) AS total_trans
FROM retail_sale
GROUP BY
category,
 gender
 ORDER BY 1;

   /* 7. Write SQL query to find avg sale of each month.Find out best selling month in each year*/
SELECT 
  EXTRACT(YEAR from sale_date) as year,
  EXTRACT(MONTH from sale_date) as month,
  AVG(total_sale) as avg_sale,
  RANK() OVER(PARTITION BY EXTRACT(YEAR from sale_date) ORDER BY AVG(total_sale) DESC) as rank_month
FROM retail_sale
GROUP BY 1,2

 
   /* 8. Write SQL query to find top 5 customers based on the highest total sale*/
SELECT 
customer_id,
SUM(total_sale) as total_sale
FROM retail_sale
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

   /* 9. Write SQL query to find no of unique customers who purchased items from each category */
SELECT 
 category,
 COUNT(DISTINCT(customer_id)) 
FROM retail_sale
GROUP BY category
