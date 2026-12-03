#	Practice question	Tables to use
#46	Find the second-highest salary in the company.	employees
    USE sql_interview_lab;
    SELECT * FROM employees;
    SELECT SUBSTRING(TRIM(name),2, 4) FROM employees;
    
    SELECT MAX(salary) AS SecondHighestSalary FROM employees WHERE salary < (SELECT MAX(salary) FROM employees); 
    
#47	Find the third-highest distinct salary.	employees
    SELECT DISTINCT salary AS third_highest_salary FROM (
    select salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk from employees) AS RANKED
    WHERE rnk=3;

#48	Find employees earning more than the company-wide average salary.
	SELECT name, salary
    FROM employees
    WHERE salary > ( SELECT AVG(salary) AS Avg_salary FROM employees);
 ;

#49	Find employees earning more than their department average salary.	   employees
       
    SELECT e1.name, e1.salary, ROUND(e2.avg_salary,2) AS avg_salary
    FROM employees e1
    JOIN (SELECT department_id, AVG(salary) as avg_salary
    FROM employees 
    GROUP BY department_id) e2
    ON  e1.department_id=e2.department_id
    WHERE e1.salary> e2.avg_salary;
    
#50	Find departments whose average salary is greater than the company average salary.	employees, departments
    SELECT * FROM employees;
    SELECT * FROM departments;
	SELECT d.department_name, ROUND(AVG(salary),2) as avg_salary
	FROM employees e
    JOIN departments d 
    ON e.department_id = d.department_id 
    GROUP BY d.department_id,  d.department_name
    HAVING avg_salary > ( SELECT AVG(salary) FROM employees);
    




#51	Find the department with the highest average salary.	employees, departments
	SELECT d.department_name, ROUND(AVG(salary),2) as avg_salary
	FROM employees e
    JOIN departments d 
    ON e.department_id = d.department_id 
    GROUP BY d.department_id
    ORDER BY avg_salary DESC
    LIMIT 1; 


#52	Find employees earning more than the highest-paid employee in the Sales department.	employees, departments
    SELECT name, salary FROM employees
    WHERE salary > (SELECT MAX(e.salary) as  highest_paid
    FROM employees e
    JOIN departments d
    ON e.department_id = d.department_id
    WHERE d.department_name= 'Sales');




#53	Find customers whose order amount is greater than the average order amount.	orders, customers
    SELECT * FROM orders;
    SELECT * FROM customers;
    
    SELECT c.customer_id, name, SUM(o.amount) as order_amount
    FROM customers c
    JOIN orders o
    ON c.customer_id=o.customer_id
    GROUP BY o.customer_id
    HAVING  SUM(o.amount) > (SELECT AVG(o.amount)
                           FROM ( SELECT SUM(o.amount) as avg_amount 
						   FROM orders
                           GROUP BY o.customer_id
                           ) as x
                           );
    





#54	Find products priced above the average product price.	products
    SELECT * FROM products;
	 SELECT product_name, price
     FROM products 
     WHERE price> (SELECT AVG(price) as average_price
    FROM products);




#55	Find customers who have placed more orders than the average number of orders per customer.	customers, orders
    SELECT * FROM customers;
    SELECT * FROM orders;
    
    SELECT o.customer_id, c.name, COUNT(o.order_id) as max_order
    FROM customers c
    LEFT JOIN orders o
    ON c.customer_id=o.customer_id
    GROUP BY o.customer_id, c.name
    HAVING  COUNT(o.order_id) > (SELECT AVG(tol_order) 
                                FROM (SELECT COUNT(o1.order_id) as tol_order
                                FROM customers c1
								LEFT JOIN orders o1
								ON c1.customer_id=o1.customer_id
                                GROUP BY o1.customer_id) x
                                );
   
    
   

#56	Find employees who have never received a bonus.	employees, bonuses
    SELECT * FROM employees;
    SELECT * FROM bonuses;
    SELECT e.id,e.name
    FROM employees e
    WHERE NOT EXISTS(
    SELECT 1
    FROM bonuses b
	WHERE e.id=b.employee_id);
    

#57	Find employees who have no salary-history records.	employees, salary_history
    SELECT * FROM employees;
    SELECT * FROM salary_history;
    SELECT id, name
    FROM employees e
    LEFT JOIN salary_history sh
    ON e.id=sh.employee_id
    WHERE sh.history_id is null;
    

#58	Find products that have never appeared in a sale.	products, sales
    SELECT * FROM products;
    SELECT * FROM sales;
    SELECT product_name
    FROM products p
    LEFT JOIN sales s
    ON p.product_id=s.product_id
    WHERE s.sale_id IS NULL;





#59	Find customers who purchased products from every available category.	customers, sales, categories
    SELECT * FROM customers;
    SELECT * FROM sales;
    SELECT * FROM  categories;
    
    SELECT c.customer_id, c.name, COUNT(DISTINCT s.category_id)
    FROM customers c
    JOIN sales s
    ON c.customer_id=s.customer_id
    GROUP BY c.customer_id, c.name
    HAVING COUNT(DISTINCT s.category_id)= (SELECT COUNT(*) FROM categories);
    

#60	Find employees who have received a promotion.
    SELECT * FROM employees;
    SELECT * FROM promotions;
    SELECT name
    FROM employees e
    JOIN promotions p
    ON  e.id=p.employee_id;
    
    
    










