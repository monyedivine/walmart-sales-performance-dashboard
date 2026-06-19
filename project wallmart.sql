SELECT * FROM `monye divine`.walmart_sales_data;
-- how many unique cities does the data have
SELECT COUNT(DISTINCT city) AS unique_cities
FROM walmart_sales_data;

-- in which city is each branch
SELECT DISTINCT branch,
                city
FROM walmart_sales_data
ORDER BY branch;

-- how many unique product lines does the data have 
SELECT COUNT(DISTINCT product_line) AS unique_product_lines
FROM walmart_sales_data;

-- what is the most selling product line?
SELECT product_line,
       SUM(quantity) AS total_quantity_sold
FROM walmart_sales_data
GROUP BY product_line
ORDER BY total_quantity_sold DESC
LIMIT 1;

-- what is total revenue by month
SELECT month_name,
       ROUND(SUM(total),2) AS total_revenue
FROM walmart_sales_data
GROUP BY month_name
ORDER BY total_revenue DESC;

-- what month had the largest COGS
SELECT month_name,
       ROUND(SUM(cogs),2) AS total_cogs
FROM walmart_sales_data
GROUP BY month_name
ORDER BY total_cogs DESC
LIMIT 1;

-- what product line had the largest revenue?
SELECT product_line,
       ROUND(SUM(total),2) AS revenue
FROM walmart_sales_data
GROUP BY product_line
ORDER BY revenue DESC
LIMIT 1;

-- what is the city with the largest revenue?
SELECT city,
       ROUND(SUM(total),2) AS revenue
FROM walmart_sales_data
GROUP BY city
ORDER BY revenue DESC
LIMIT 1;

-- what product line had the largest VAT?
SELECT product_line,
       ROUND(SUM(tax_pct),2) AS total_vat
FROM walmart_sales_data
GROUP BY product_line
ORDER BY total_vat DESC
LIMIT 1;

-- which branch sold more products than the average product sold?
SELECT branch,
       SUM(quantity) AS total_products_sold
FROM walmart_sales_data
GROUP BY branch
HAVING SUM(quantity) >
(
    SELECT AVG(quantity) * COUNT(DISTINCT branch)
    FROM walmart_sales_data
);

-- what is the most common products line by gender 
SELECT gender,
       product_line,
       COUNT(*) AS total_sales
FROM walmart_sales_data
GROUP BY gender, product_line
ORDER BY gender, total_sales DESC;

-- what is the average rating of each product line?
SELECT product_line,
       ROUND(AVG(rating),2) AS average_rating
FROM walmart_sales_data
GROUP BY product_line
ORDER BY average_rating DESC;

-- how many unique customer types does the data have?
SELECT COUNT(DISTINCT customer_type) AS unique_customer_types
FROM walmart_sales_data;

-- how many unique payment methods does the data have?
SELECT COUNT(DISTINCT customer_type) AS unique_customer_types
FROM walmart_sales_data;

-- what is the most common customer type?
SELECT customer_type,
       COUNT(*) AS total_customers
FROM walmart_sales_data
GROUP BY customer_type
ORDER BY total_customers DESC
LIMIT 1;

-- which customer type buys the most?
SELECT customer_type,
       SUM(quantity) AS total_quantity
FROM walmart_sales_data
GROUP BY customer_type
ORDER BY total_quantity DESC
LIMIT 1;

-- what is the gender of the most of the customers?
SELECT gender,
       COUNT(*) AS total_customers
FROM walmart_sales_data
GROUP BY gender
ORDER BY total_customers DESC
LIMIT 1;

-- what is the gender distribution per branch?
SELECT branch,
       gender,
       COUNT(*) AS total_customers
FROM walmart_sales_data
GROUP BY branch, gender
ORDER BY branch;

-- which time of the day do the customers give most ratings?
SELECT time_of_day,
       ROUND(AVG(rating),2) AS avg_rating
FROM walmart_sales_data
GROUP BY time_of_day
ORDER BY avg_rating DESC;

-- which time of the day do the customer give most ratings per branch?
SELECT branch,
       time_of_day,
       ROUND(AVG(rating),2) AS avg_rating
FROM walmart_sales_data
GROUP BY branch, time_of_day
ORDER BY branch, avg_rating DESC;

-- which day of the week has the best average ratings?
SELECT day_name,
       ROUND(AVG(rating),2) AS avg_rating
FROM walmart_sales_data
GROUP BY day_name
ORDER BY avg_rating DESC
LIMIT 1;

-- which day of the week has the best rating per branch?
SELECT branch,
       day_name,
       ROUND(AVG(rating),2) AS avg_rating
FROM walmart_sales_data
GROUP BY branch, day_name
ORDER BY branch, avg_rating DESC;

-- number of sales made in each time of the day per weekday
SELECT day_name,
       time_of_day,
       COUNT(*) AS total_sales
FROM walmart_sales_data
GROUP BY day_name, time_of_day
ORDER BY day_name, total_sales DESC;

-- which customer type brings the most revenue?
SELECT customer_type,
       ROUND(SUM(total),2) AS revenue
FROM walmart_sales_data
GROUP BY customer_type
ORDER BY revenue DESC
LIMIT 1;

-- which city has the largest tax/VAT percent?
SELECT city,
       ROUND(AVG(tax_pct),2) AS avg_vat
FROM walmart_sales_data
GROUP BY city
ORDER BY avg_vat DESC
LIMIT 1;

-- which customer type pays the most in VAT?
SELECT customer_type,
       ROUND(SUM(tax_pct),2) AS total_vat
FROM walmart_sales_data
GROUP BY customer_type
ORDER BY total_vat DESC
LIMIT 1;