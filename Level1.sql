SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
#Display every customer with the item they purchased.
SELECT c.customer_id,age,gender, item_purchased, category, purchase_amount
FROM Customers c
JOIN Orders o
ON o.customer_id= o.customer_id
JOIN Products p
ON o.product_id=p.product_id;

#Order the result by highest purchase amount.
select c.customer_id,
location,
purchase_amount
FROM Customers c
JOIN Orders o
ON c.customer_id=o.customer_id
GROUP BY c.customer_id,location
ORDER BY purchase_amount DESC;

#Display all customers who spent more than ₹80.
select c.customer_id,
gender,
purchase_amount
FROM Customers c
JOIN Orders o
ON c.customer_id=o.customer_id
Where purchase_amount>80.00;

#Display:Customer Name (customer_id), Product, Category, Season, Shipping Type Sort by season.
SELECT c.customer_id, p.item_purchased, Category, Season, Shipping_type
FROM Customers c
JOIN Orders o
ON c.customer_id= o.customer_id
JOIN Products p
ON o.product_id=p.product_id
ORDER BY Season;

#Find customers whose subscription status is Yes.
SELECT c.customer_id,item_purchased,
purchase_amount
FROM Customers c
JOIN Orders o
ON c.customer_id= o.customer_id
JOIN Products p
ON o.product_id=p.product_id
Where subscription_status='Yes';

#Display all products that belong to the Clothing category.
SELECT product_id,
item_purchased,
size,
color
FROM Products
WHERE category='Clothing';

#Show every customer and the product they purchased.Even if a customer hasn't purchased anything, they should still appear.
SELECT c.customer_id, item_purchased
FROM Customers c
LEFT JOIN Orders o
ON o.customer_id= o.customer_id
LEFT JOIN Products p
ON o.product_id=p.product_id;

#Find customers who did not purchase anything.
SELECT c.customer_id
FROM Customers c
JOIN Orders o
ON c.customer_id= o.customer_id
JOIN Products p
ON o.product_id=p.product_id
WHERE o.customer_id IS NULL;

#Count how many products were purchased in each category.
Select category, COUNT(item_purchased) AS Total_Purchases
FROM Products 
GROUP BY category
Order by Total_Purchases DESC;

#Find the total purchase amount for each location.
Select location, SUM(purchase_amount) as Total_Revenue
FROM Customers c
JOIN Orders o
ON c.customer_id= o.product_id
GROUP BY location;






