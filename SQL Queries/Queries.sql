USE pharmacy_db;

-- 1. Get sales by customer and employee information --

SELECT s.sale_id, s.sale_date, s.total_amount,
       c.name AS customer_name,
       e.name AS employee_name
FROM sales s
INNER JOIN customers c ON c.customer_id = s.customer_id
INNER JOIN employees e ON e.employee_id = s.employee_id
ORDER BY s.sale_date;

-- 2. Find all customers and the number of sales made by each of them --

SELECT c.customer_id, c.name,
       COUNT(s.sale_id) AS total_sales
FROM customers c
LEFT JOIN sales s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_sales, c.name;

-- 3. Find all customers who's total purchases exceed a specific amount --

SELECT c.customer_id, c.name,
       SUM(s.total_amount) AS total_spent
FROM customers c
INNER JOIN sales s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING total_spent > 40
ORDER BY total_spent;

-- 4. Get the total number of sales and total sales amount for each employee --
SELECT e.employee_id, e.name,
       COUNT(s.sale_id) AS number_of_sales,
       SUM(s.total_amount) AS total_sales_amount
FROM employees e
LEFT JOIN sales s ON s.employee_id = e.employee_id
GROUP BY e.employee_id, e.name
ORDER BY total_sales_amount;

-- 5.Get the total inventory stock value of each supplier --

SELECT sup.supplier_id, sup.name AS supplier_name,
       SUM(m.quantity_in_stock * m.price) AS total_stock_value
FROM suppliers sup
INNER JOIN medicines m ON m.supplier_id = sup.supplier_id
GROUP BY sup.supplier_id, sup.name
ORDER BY total_stock_value;

-- 6. Find the top five best-selling medicines by the number of medicines sold, in the past year--

SELECT si.medicine_id,
       si.medicine_name,
       SUM(si.quantity) AS total_quantity_sold
FROM sale_items si
GROUP BY si.medicine_id, si.medicine_name
ORDER BY total_quantity_sold 
LIMIT 5;

-- 7.Get a complete list of medicines, including their categories and suppliers --

SELECT m.medicine_id,
       m.name AS medicine_name,
       mc.name AS category_name,
       sup.name AS supplier_name,
       m.price, m.quantity_in_stock
FROM medicines m
LEFT JOIN medicine_categories mc ON mc.category_id = m.category_id
LEFT JOIN suppliers sup ON sup.supplier_id = m.supplier_id
ORDER BY category_name, medicine_name;

-- 8.Get e-commerce sales by day exceeding a specific amount --

SELECT DATE(sale_date) AS sale_day,
       COUNT(*) AS number_of_sales,
       SUM(total_amount) AS total_sales_amount
FROM sales
GROUP BY DATE(sale_date)
HAVING total_sales_amount > 100
ORDER BY sale_day;
