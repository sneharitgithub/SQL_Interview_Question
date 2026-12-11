#	Practice question	Tables to use
#61	Use a CTE to calculate average salary by department.	employees, departments
SELECT * FROM employees;
SELECT * FROM departments;
with cte as (SELECT d.department_id, d.department_name, AVG(e.salary) AS average_salary
             FROM employees e
             JOIN departments d
             ON e.department_id=d.department_id
             GROUP BY d.department_id, d.department_name)
SELECT department_id, department_name, ROUND(average_salary,2) AS average_salary
FROM cte;
             
             
     
#62	Use a CTE to find the top 3 highest-paid employees in the company.	employees
With cte as ( SELECT id, name, salary,  DENSE_RANK() OVER ( ORDER BY salary DESC) AS  rnk
FROM employees) 
SELECT id, name, salary
FROM cte 
WHERE rnk<=3;


#63	Use multiple CTEs to calculate monthly sales and monthly order counts.	sales, orders
SELECT * FROM sales;
SELECT * FROM orders;
WITH monthly_sales as( SELECT YEAR(sale_date) sales_year,MONTH(sale_date) as sales_month, SUM(amount) as total_sales
FROM sales
GROUP BY  sales_year, sales_month),  
monthly_order_counts as( SELECT MONTH(order_date) as order_month, YEAR(order_date) as order_year, COUNT(order_date) as order_count
FROM orders
GROUP BY  order_year, order_month)
SELECT ms.sales_year, ms.sales_month, ms.total_sales, mo.order_count
FROM  monthly_sales ms
JOIN monthly_order_counts mo
ON ms.sales_year=mo.order_year and ms.sales_month=mo.order_month
ORDER BY ms.sales_year, ms.sales_month;


#64	Find customers whose total spending is greater than ₹50,000 using a CTE.	customers, sales
SELECT * FROM customers;
SELECT * FROM sales;

WITH cte as (SELECT customer_id, SUM(amount) AS total_spending
FROM sales
GROUP BY customer_id)
SELECT customer_id, total_spending
FROM cte 
WHERE total_spending> 50000;



#65	Find the highest-selling product using a CTE.	sales, products
SELECT * FROM products;
WITH cte as(SELECT p.product_id, p.product_name, SUM(s.amount) as total_sale, RANK() OVER(ORDER BY SUM(s.amount)  DESC ) AS rnk
FROM sales s
JOIN products p
ON s.product_id=p.product_id
GROUP BY p.product_id, p.product_name)
SELECT product_name, total_sale, rnk
FROM cte
WHERE rnk=1;



#66	Find the department with the maximum number of employees using a CTE.	employees, departments
SELECT * FROM employees;
SELECT * FROM departments;
WITH CTE as( SELECT d.department_id,d.department_name, COUNT(e.id) as emp, RANK() OVER(ORDER BY COUNT(e.id) DESC) AS rnk
FROM employees e
JOIN departments d
ON e.department_id=d.department_id
GROUP BY d.department_id,d.department_name)
SELECT department_id,department_name, emp
FROM  CTE
WHERE rnk=1;



#67	Find employees who earn above their department average using a CTE.	employees, departments
WITH CTE as(SELECT e.id, e.name, e.salary, d.department_id, d.department_name, AVG(e.salary) OVER ( PARTITION BY d.department_id)  as dept_avg
FROM employees e
JOIN departments d
ON e.department_id=d.department_id)
SELECT id, name, salary, dept_avg
FROM  CTE
WHERE salary > dept_avg;


#68	Find customers whose first order was in 2024.	customers, orders
SELECT * FROM customers;
SELECT * FROM orders;
WITH cte as (SELECT c.customer_id, c.name, o.order_id,
        o.order_date, Row_number() OVER (PARTITION BY c.customer_id ORDER BY o.order_date, o.order_id ASC) AS rnk
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id)
SELECT name, customer_id, order_date
FROM cte
WHERE rnk=1 AND YEAR(order_date) = 2024;



#69	Calculate the percentage contribution of each product to total revenue using a CTE.	sales, products
SELECT * FROM sales;
SELECT * FROM products;

WITH product_revenue AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(s.amount) AS total_revenue
    FROM products p
    JOIN sales s
        ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
),
revenue_percentage AS (
    SELECT
        product_id,
        product_name,
        total_revenue,
        SUM(total_revenue) OVER () AS grand_total
    FROM product_revenue
)
SELECT
    product_id,
    product_name,
    total_revenue,
    ROUND(
        total_revenue * 100.0 / grand_total,
        2
    ) AS revenue_percentage
FROM revenue_percentage;




#70	Create a CTE to identify orders with a total item quantity greater than 1.	orders, order_items
SELECT * FROM orders;
SELECT * FROM order_items;
with cte as (SELECT order_id, SUM(quantity) AS total_item 
FROM order_items
GROUP BY order_id)
SELECT order_id, total_item 
FROM cte
WHERE total_item >1;





