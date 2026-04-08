CREATE TABLE sales (
    id INT PRIMARY KEY,
    product VARCHAR(50),
    amount DECIMAL(10,2)
);

INSERT INTO sales VALUES
(1, 'Laptop', 50000),
(2, 'Mobile', 20000),
(3, 'Tablet', 20000),
(4, 'Headphones', 5000),
(5, 'Monitor', 15000);

SELECT 
    id, product, amount,
    ROW_NUMBER() OVER (ORDER BY amount DESC) AS row_num
FROM sales;

SELECT 
    id, product, amount,
    RANK() OVER (ORDER BY amount DESC) AS rank_num
FROM sales;

SELECT 
    id, product, amount,
    DENSE_RANK() OVER (ORDER BY amount DESC) AS dense_rank
FROM sales;

SELECT 
    id, product, amount,
    SUM(amount) OVER (ORDER BY id) AS running_total
FROM sales;

WITH avg_sales AS (
    SELECT AVG(amount) AS avg_amount FROM sales
)
SELECT s.*
FROM sales s, avg_sales a
WHERE s.amount > a.avg_amount;