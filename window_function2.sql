#Set 6 — Window functions
#Questions 71–95
#This is one of the most important sections for interviews. 
#Practice question	Tables to use
SELECT * FROM employees

#71	Rank employees by salary from highest to lowest.
SELECT ID,name, salary,
RANK() OVER (ORDER BY salary DESC) AS rnk
FROM employees;

#72	Rank employees by salary within each department.	employees
SELECT ID,name, salary, department_id,
RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS rnk
FROM employees;

#Think of it as:
#  PARTITION BY: create separate groups.
#  ORDER BY: rank records inside each group.


#73	Find the top 3 highest-paid employees in each department.
with ranked AS (SELECT *,
DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS rnk
FROM employees) 
SELECT name,department_id, rnk 
FROM ranked
WHERE rnk<=3;



#74	Find the second-highest salary in each department.	employees
SELECT name, id, department_id,rnk
FROM (SELECT *, DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS rnk
FROM employees) x
WHERE rnk=2;

#Remember:
# RANK() = ranking positions with gaps.
# DENSE_RANK() = ranking distinct values without gaps.

   
#75	Find the top 2 employees by salary in each department, including ties.	employees
SELECT name, department_id, rnk FROM ( SELECT *, DENSE_RANK() OVER( PARTITION BY department_id ORDER BY salary DESC) AS rnk
FROM employees) X
WHERE rnk<=2;


#76	Assign a unique row number to employees ordered by salary.	employees
 SELECT  id, name, salary , ROW_NUMBER() OVER(ORDER BY salary DESC,id
    ) AS row_num
FROM employees;


#77	Find the latest order placed by each customer.	orders, customers
SELECT * FROM orders;
 With cte as (SELECT *, ROW_NUMBER() OVER( PARTITION BY customer_id ORDER BY order_date DESC) as rnk
FROM orders) 
SELECT customer_id,rnk,order_date, order_id 
FROM cte
WHERE  rnk=1;

#78	Find the first order placed by each customer.	orders, customers
WITH CTE AS (SELECT *, ROW_NUMBER() OVER( PARTITION BY customer_id ORDER BY order_date ASC) as rnk
FROM orders) 
SELECT customer_id,order_date, order_id FROM CTE
WHERE  rnk=1;


#79	Retrieve the last 2 orders for each customer.	orders
WITH CTE AS (SELECT *, ROW_NUMBER() OVER( PARTITION BY customer_id ORDER BY order_date DESC) as rnk
FROM orders) 
SELECT customer_id,rnk,order_date, order_id 
FROM CTE
WHERE  rnk<=2;

#80	Calculate running total of sales for each customer.	sales, customers
   SELECT * FROM sales;
 SELECT sale_id,customer_id,  amount, SUM(amount) OVER (PARTITION BY customer_id
                                       ORDER BY sale_date, sale_id) as  Running_total
                                       FROM sales;
                                       

#81	Calculate running total of salaries within each department.	employees
   SELECT * FROM employees;
   SELECT name, salary, department_id, SUM(salary) OVER ( PARTITION BY department_id ORDER BY salary, id) AS running_total
   FROM employees;


#82	Find the difference between each employees salary and the previous employees salary.
	SELECT * FROM employees;
   SELECT id,name, salary, LAG(salary) OVER (ORDER BY id) as prev, LAG(salary) OVER (ORDER BY id) - salary as diff
   FROM employees;


#83	Find the difference between current months sales and previous months sales.	sales
   SELECT * FROM sales;
SELECT Month_name, month_sale, LAG(month_sale,1,0) OVER (ORDER BY sort_month) AS prev_sale, 
month_sale -  LAG(month_sale,1,0) OVER (ORDER BY sort_month) AS diff
 FROM
 (SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS sort_month,
	DATE_FORMAT(sale_date,'%m-%y') as Month_name,SUM(amount) AS month_sale
    FROM sales 
    GROUP BY DATE_FORMAT(sale_date,'%m-%y') ) as monthly_Sale, sort_month;

#84	Find each customers previous order date using LAG.	orders
 SELECT * FROM orders;
SELECT order_id, LAG(order_date) OVER(PARTITION BY customer_id ORDER BY order_date, order_id ) as prev
FROM orders;


#85	Find the next order date for each customer using LEAD.	orders
SELECT order_id, LEAD(order_date) OVER(PARTITION BY customer_id ORDER BY order_date, order_id ) as next
FROM orders;

#86	Calculate cumulative sales percentage by product.	sales, products
SELECT * FROM sales;
SELECT * FROM products;
With cte as (SELECT product_id, SUM(amount) AS total_sales 
FROM sales
GROUP BY product_id),
cumulative_sum as (SELECT product_id,total_sales, SUM(total_sales) OVER (ORDER BY total_sales DESC, product_id) AS running_sum, 
 SUM(total_sales) OVER () AS grand_total
 FROM cte)
 SELECT product_id, ROUND(running_sum*100/ grand_total,2) AS sales_percentage
 FROM cumulative_sum
 ORDER BY total_sales DESC ,product_id;


#87	Calculate a moving average of the last 3 sales records.	sales
SELECT * FROM sales;
SELECT sale_id, ROUND(AVG(amount) OVER(ORDER BY sale_date ASC,sale_id ASC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW ),2) AS moving_average
FROM sales;

#88	Divide employees into 4 salary groups using NTILE.	employees
SELECT * FROM employees;
SELECT id, name, salary, NTILE(4) OVER( ORDER BY salary DESC ) AS bucket
FROM employees;


#89	Find employees in the top 10% salary group in each department.	employees
SELECT * FROM employees;
WITH cte as (SELECT name, department_id, salary,  ROUND( PERCENT_RANK() OVER ( PARTITION BY department_id ORDER BY salary DESC),2) as dist
FROM employees)
SELECT name, department_id, salary, dist
FROM cte
WHERE  dist<= 0.10;



#90	Calculate PERCENT_RANK of employee salaries within each department.	employees
  SELECT name, salary, ROUND(PERCENT_RANK () OVER (PARTITION BY department_id ORDER BY salary),2) AS percentage_rank
  FROM employees;



#91	Calculate CUME_DIST of employee salaries.	employees
     SELECT * FROM employees;
     SELECT name, salary, ROUND(CUME_DIST() OVER (ORDER BY salary),2) AS salary_cume_dist
     FROM employees;





#92	Find the most recent salary-history record for every employee.	salary_history, employees
SELECT * FROM salary_history;
SELECT * FROM employees;
with ranked as (SELECT employee_id,new_salary, ROW_NUMBER() OVER( PARTITION BY employee_id ORDER BY change_date DESC) AS rn
FROM salary_history)
SELECT employee_id, new_salary, rn
FROM ranked
WHERE rn=1;


#93	Find the highest-selling product in each category.	sales, products, categories
SELECT * FROM sales;
SELECT * FROM products;
SELECT * FROM categories;

WITH cte as (SELECT c.category_id, c.category_name,p.product_id, p.product_name, SUM(s.amount) as Total_sale,
RANK() OVER (PARTITION BY c.category_id  ORDER BY SUM(s.amount) DESC) AS rnk
FROM sales s
JOIN products p
ON s.product_id=p.product_id
JOIN categories c
ON s.category_id=c.category_id
GROUP BY c.category_id, c.category_name, p.product_id, p.product_name)

SELECT product_id, product_name, category_id, category_name, Total_sale
FROM cte
WHERE rnk=1;


#94	Rank customers by their total spending.	sales, customers
SELECT * FROM sales;
SELECT * FROM customers;

SELECT c.customer_id,c.name, SUM(amount) AS total_spending, RANK() OVER (ORDER BY SUM(amount) DESC) AS rnk
FROM customers c
JOIN sales s
ON c.customer_id=s.customer_id
GROUP BY c.customer_id,c.name;


#95	Find products whose sales increased compared with their previous sale record.
	SELECT * FROM  sales;
    SELECT * FROM  products;

WITH previous_sales AS 
(SELECT p.product_id, p.product_name, s.sale_date, s.amount, 
LAG(amount) OVER (PARTITION BY p.product_id ORDER BY s.sale_date, s.sale_id) as Previous
FROM products p
JOIN sales s
ON p.product_id=s.product_id
order by product_id ASC, sale_date ASC)

SELECT product_id, product_name, amount, Previous
FROM previous_sales 
WHERE amount>Previous;


#96 RANK customers based on their total sales
   SELECT customer_id, SUM(amount) AS total_sales, RANK() OVER (ORDER BY SUM(amount) DESC) as sales_rank
   FROM sales
   GROUP BY customer_id;
   
   











