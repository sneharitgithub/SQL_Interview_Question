SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM customers;
SELECT * FROM orders;

#26	Display employee names along with their department names.	

    SELECT name, department_name
    FROM employees e
    JOIN departments d
    ON e.department_id=d.department_id;


#27	Display all departments, including those with zero employees.	
    SELECT d.department_name, e.name
    FROM departments d
    LEFT JOIN employees e
    ON e.department_id=d.department_id;

#28	Find employees who do not belong to any department.	
    SELECT
    e.name,
    e.department_id
    FROM employees e
    LEFT JOIN departments d
    ON e.department_id = d.department_id
    WHERE d.department_id IS NULL;
    



#29	Find departments that have no employees.	departments, employees
    SELECT
    d.department_id,
    d.department_name
    FROM departments d
    LEFT JOIN employees e
    ON d.department_id = e.department_id
    WHERE e.id IS NULL;
    



#30	Display customer names with their order IDs and order dates.	customers, orders
	SELECT name, order_id, order_date
    FROM customers c
    LEFT JOIN orders o
    ON c.customer_id=o.customer_id;



#31	Find customers who have never placed an order.	customers, orders
    SELECT c.name FROM customers c
    LEFT JOIN orders o
    ON c.customer_id=o.customer_id
    WHERE o.customer_id IS NULL;



#32	Display order IDs with product names and quantities.	orders, order_items, products
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
    SELECT o.order_id, oi.quantity, p.product_name
    FROM order_items oi
    JOIN orders o
    ON o.order_id=oi.order_id
    JOIN products p
    ON p.product_id=oi.product_id;



#33	Find products that have never been ordered.	products, order_items
    SELECT  p.product_name
    FROM products p
    LEFT JOIN order_items oi
    ON p.product_id=oi.product_id
    WHERE oi.product_id IS NULL;






#34	Display product names along with their category names.	products, categories
     SELECT * FROM products;
     SELECT * FROM categories;
	 SELECT
     p.product_name,
     c.category_name
     FROM products p
     JOIN categories c
     ON p.category_id = c.category_id;
     





#35	Find total order amount for each customer, including customers with no orders.	customers, orders
     SELECT * FROM customers;
     SELECT * FROM orders;
	SELECT
    c.customer_id,
    c.name,
    COALESCE(SUM(o.amount), 0) AS total_amount
	FROM customers c
    LEFT JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.name;
     


#36	Display employees and their manager names.	employees (self JOIN)
    SELECT * FROM employees;
    SELECT e1.name, e2.name as manager_name
    FROM employees e1
    LEFT JOIN employees e2
    ON e1.manager_id=e2.id;
    





#37	Find employees who earn more than their managers.	employees (self JOIN)
    SELECT e1.name,e1.salary as emp_salary,  e2.name as manager_name, e2.salary as manager_salary
    FROM employees e1
    JOIN employees e2
    ON e1.id = e2.manager_id
    WHERE e1.salary>e2.salary;





#38	Find employees who earn the same salary as their managers.	employees (self JOIN)
    SELECT e1.name,e1.salary as emp_salary,  e2.name as manager_name, e2.salary as manager_salary
    FROM employees e1
    JOIN employees e2
    ON e1.manager_id=e2.id
    WHERE e1.salary=e2.salary;


#39	Find pairs of employees working in the same department.	employees (self JOIN)
    SELECT * FROM employees;
    SELECT e1.name, e2.name
    FROM employees e1
    JOIN employees e2
    ON e1.department_id=e2.department_id
    WHERE e1.id>e2.id;
    
    





#40	Find employees who are not managing anyone.	employees (self JOIN)
    SELECT e1.name, e2.name
    FROM employees e1
    LEFT JOIN employees e2
    ON e1.manager_id=e2.id
    WHERE e2.id IS NULL;






#41	Display projects with their department names and manager names.	projects, departments, employees
     SELECT * FROM 	projects;
     SELECT * FROM project_assignments;
	 SELECT * FROM employees;
     SELECT project_name, department_name, name as manager_name
     FROM projects p
     JOIN departments d
     ON p.department_id=d.department_id
     JOIN employees e
     ON p.manager_id=e.id;
     



#42	Find employees who are not assigned to any project.	employees, project_assignments
    SELECT e.name
    FROM employees e
    LEFT JOIN project_assignments pa
    ON e.id=pa.employee_id
    WHERE pa.employee_id is null;





#43	Find employees assigned to more than one project.	employees, project_assignments
    
SELECT * FROM project_assignments;
	 SELECT * FROM employees;
     SELECT e.name
     FROM  employees e
     JOIN project_assignments pa
     ON e.id= pa.employee_id
     GROUP BY pa.employee_id, e.name
     HAVING COUNT(DISTINCT pa.project_id)>1;




#44	Display order IDs with shipment status and delivery date.	orders, shipments
SELECT * FROM orders;
SELECT * FROM shipments;
SELECT o.order_id, shipping_status,delivery_date
FROM orders o
JOIN shipments s
ON o.order_id=s.order_id;


    





#45	Find customers who have written product reviews, along with product names and ratings.
    SELECT * FROM customers; 
    SELECT * FROM product_reviews;
    SELECT * FROM products;
	SELECT  name, product_name, rating
    FROM customers c
    JOIN product_reviews pr
    ON c.customer_id=pr.customer_id
    JOIN products p
    ON pr.product_id=p.product_id;

 




