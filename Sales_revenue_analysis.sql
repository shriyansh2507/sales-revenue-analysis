-- Sales & Revenue Intelligence Analysis Project
-- Author: Shriyansh
-- Tool: MySQL

CREATE TABLE orders (
    order_id INT,
    product VARCHAR(50),
    category VARCHAR(50),
    city VARCHAR(50),
    order_date DATE,
    quantity INT,
    price INT
);

INSERT INTO orders VALUES
(1,'Laptop','Electronics','Delhi','2025-01-05',2,50000),
(2,'Phone','Electronics','Mumbai','2025-01-10',3,25000),
(3,'Shoes','Fashion','Delhi','2025-01-12',5,3000),
(4,'T-Shirt','Fashion','Bangalore','2025-02-01',8,1000),
(5,'Headphones','Electronics','Mumbai','2025-02-05',4,2000),
(6,'Watch','Accessories','Delhi','2025-02-10',3,5000),
(7,'Laptop','Electronics','Bangalore','2025-03-01',1,50000),
(8,'Shoes','Fashion','Mumbai','2025-03-08',6,3000),
(9,'Phone','Electronics','Delhi','2025-03-12',2,25000),
(10,'Watch','Accessories','Bangalore','2025-03-15',4,5000),
(11,'T-Shirt','Fashion','Delhi','2025-04-01',10,1000),
(12,'Headphones','Electronics','Mumbai','2025-04-05',5,2000),
(13,'Laptop','Electronics','Delhi','2025-04-10',1,50000),
(14,'Shoes','Fashion','Bangalore','2025-04-15',4,3000),
(15,'Phone','Electronics','Mumbai','2025-05-01',3,25000);


-- 1. View all orders

SELECT * FROM orders;

-- Insight:
--The dataset contains sales transactions across multiple cities, categories, and products from January to May 2025.

-- 2. Revenue by Category

SELECT category,
SUM(quantity * price) AS revenue
FROM orders
GROUP BY category;

-- Insight:
--Electronics generated the highest revenue (₹418000).
--Accessories generated the lowest revenue (₹35000).

-- 3. Revenue by City

SELECT city,
SUM(quantity * price) AS revenue
FROM orders
GROUP BY city;

-- Insight:
--Delhi generated the highest revenue (₹240000), followed by Mumbai (₹186000).
--Bangalore showed the lowest revenue performance.

-- 4. Top Products by Revenue

SELECT product,
SUM(quantity * price) AS revenue
FROM orders
GROUP BY product
ORDER BY revenue DESC;

-- Insight:
--Laptop is the highest revenue-generating product.
--Phone ranks second in revenue contribution.
--T-Shirt and Watch contribute comparatively less revenue.

-- 5. Top 3 Products

SELECT product,
SUM(quantity * price) AS revenue
FROM orders
GROUP BY product
ORDER BY revenue DESC
LIMIT 3;

-- Insight:
--The top three products contribute a significant share of total business revenue.
--These products should receive priority in inventory planning and marketing campaigns.

--6. Average Revenue per Product

SELECT product,
AVG(quantity * price) AS avg_revenue
FROM orders
GROUP BY product
ORDER BY avg_revenue DESC;

-- Insight:
--Laptop has the highest average revenue per order.
--Premium products generate more revenue despite fewer sales.

--7. Total Quantity Sold by Product

SELECT product,
SUM(quantity) AS total_quantity
FROM orders
GROUP BY product
ORDER BY total_quantity DESC;

-- Insight:
--Some low-priced products sell in higher quantities.
--Sales volume and revenue are not always the same.

--8. Lowest Performing Products

SELECT product,
SUM(quantity * price) AS revenue
FROM orders
GROUP BY product
ORDER BY revenue ASC
LIMIT 3;

-- Insight:
--These products contribute the least revenue.
--Business should review pricing, marketing or inventory strategy for these products.

--9. Monthly Revenue Analysis

SELECT MONTH(order_date) AS month,
SUM(quantity * price) AS revenue
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month;

-- Insight:
--Revenue varies across months.
--High-performing months can be used to identify seasonal demand patterns.

--10. Category-wise Product Count

SELECT category,
COUNT(product) AS product_count
FROM orders
GROUP BY category;

-- Insight:
--Electronics dominates the dataset.
--Category diversity affects overall revenue distribution.

--11. Revenue Above ₹50,000 

SELECT product,
SUM(quantity * price) AS revenue
FROM orders
GROUP BY product
HAVING revenue > 50000;

-- Insight:
--Only a few products generate substantial revenue.
--These products are critical for business growth.

--12. Product Performance Classification 

SELECT product,
SUM(quantity * price) AS revenue,
CASE
    WHEN SUM(quantity * price) >= 100000 THEN 'High Performer'
    WHEN SUM(quantity * price) >= 50000 THEN 'Medium Performer'
    ELSE 'Low Performer'
END AS performance
FROM orders
GROUP BY product;

-- Insight:
--Products are categorized based on revenue contribution.
--High-performing products should receive priority in promotions and stock management.

-- FINAL BUSINESS INSIGHTS

--1. Electronics is the highest revenue-generating category.
--2. Delhi is the strongest performing market.
--3. Laptop and Phone contribute the majority of revenue.
--4. Several products are underperforming and may require marketing or pricing improvements.
--5. Business should focus investment on high-performing products and cities.


