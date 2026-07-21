#ROW_NUMBER() (Easy)
#Assign a row number to every order based on the highest purchase amount.
SELECT Order_ID, Purchase_Amount, 
Row_Number() OVER (ORDER BY Purchase_Amount DESC) AS Row_NumberR
FROM Orders;

#Assign row numbers within each category.
SELECT p.category,p.item_purchased,o.Purchase_Amount,
Row_Number() OVER (PARTITION BY p.category ORDER BY o.Purchase_Amount DESC) AS Row_NumberR
FROM Orders o
JOIN Products p
ON o.product_id=p.product_id;

#Assign row numbers for customers within each location ordered by purchase amount.
SELECT c.customer_id,c.location, o.purchase_amount,
Row_Number() OVER (PARTITION BY c.location ORDER BY o.Purchase_Amount ) AS Row_NumberR
FROM Customers c
JOIN Orders o
ON c.customer_id=o.customer_id;

#Display the first customer from every location.
SELECT customer_id,location
FROM
(
SELECT customer_id,location,
Row_Number() OVER (PARTITION BY location ORDER BY customer_id ) AS Row_NumberR
FROM Customers )t
WHERE Row_NumberR=1;

#Assign row numbers to products within each category.
SELECT category,item_purchased,
Row_Number() OVER (PARTITION BY category ORDER BY item_purchased) AS Row_NumberR
FROM Products;

#PART B — RANK() (Medium)
#Rank customers based on purchase amount.
SELECT  purchase_amount,customer_id,
RANK() OVER(ORDER BY purchase_amount DESC) AS Rnk
FROM Orders;

#Rank products according to purchase amount.
SELECT product_id,
MAX(purchase_amount) AS max_purchase,
RANK() OVER(ORDER BY MAX(purchase_amount) DESC) AS Rnk
FROM Orders
GROUP BY product_id;

#Rank customers inside each location.
SELECT
    c.location,
    c.customer_id,
    o.purchase_amount,
    RANK() OVER(
        PARTITION BY c.location
        ORDER BY o.purchase_amount DESC
    ) AS Rnk
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

#Rank products inside each category.
SELECT category,item_purchased,
RANK() OVER(PARTITION BY  category ORDER BY item_purchased) AS Rnk
FROM 
( 
SELECT DISTINCT category,item_purchased
FROM Products
)p;

#Rank customers based on review rating.
SELECT customer_id,review_rating,
RANK() OVER(ORDER BY review_rating DESC) AS Rnk
FROM Orders;


#PART C — DENSE_RANK() (Medium)
#Assign a dense rank to customers by purchase amount.
SELECT customer_id,purchase_amount,
DENSE_RANK() OVER( ORDER BY purchase_amount DESC) AS Rnk
FROM Orders;
#Assign a dense rank to products within each category.
SELECT item_purchased,category,
DENSE_RANK() OVER(PARTITION BY category ORDER BY item_purchased ) AS Rnk
FROM Products;

#Dense rank locations by total revenue.
SELECT (c.location),SUM(o.purchase_amount) as total_revenue,
DENSE_RANK() OVER(ORDER BY SUM(o.purchase_amount) DESC) AS Rnk
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.location;
#Dense rank shipping types by average purchase amount.
SELECT shipping_type,AVG(purchase_amount) AS average_purchase_amount,
DENSE_RANK() OVER(ORDER BY AVG(purchase_amount) DESC) AS Rnk
FROM Orders o
GROUP BY shipping_type;

#Dense rank payment methods by total revenue.
SELECT payment_method,SUM(purchase_amount) as total_revenue,
DENSE_RANK() OVER(ORDER BY SUM(purchase_amount) DESC) AS Rnk
FROM Orders o
GROUP BY payment_method;

#PART D — Real Interview Questions
#Find the highest purchase in every category.
SELECT * FROM 
(SELECT purchase_amount,category, 
RANK() OVER(PARTITION BY category ORDER BY purchase_amount DESC) AS Rnk
FROM (
SELECT DISTINCT p.category, o.purchase_amount
FROM Products p
JOIN Orders o
ON p.product_id=o.product_id)x
) as Ranked
WHERE Rnk=1;

#Find the top 3 purchases in every category.
SELECT *
FROM (
SELECT o.purchase_amount,p.category, 
RANK() OVER(PARTITION BY p.category ORDER BY o.purchase_amount DESC) AS Rnk
FROM Products p
JOIN Orders o
ON p.product_id=o.product_id)x
WHERE Rnk<=3;

#Find the highest purchase made in every location.
SELECT location,purchase_amount
FROM
(SELECT location,purchase_amount,
RANK() OVER( PARTITION BY location ORDER BY purchase_amount DESC) AS rnk
FROM Customers c
JOIN Orders o
on  c.customer_id = o.customer_id)t
WHERE rnk=1;

#Find the highest-rated purchase in every season.
SELECT season,review_rating,
RANK() OVER (PARTITION BY season ORDER BY review_rating DESC) as rnk
FROM Orders;

#Find the top 2 customers by purchase amount in every location.
SELECT customer_id,location,purchase_amount
FROM
(SELECT c.customer_id,c.location,o.purchase_amount,
DENSE_RANK() OVER (PARTITION BY c.location ORDER BY o.purchase_amount DESC) AS rnk
FROM Customers c
JOIN Orders o
on  c.customer_id = o.customer_id)t
WHERE rnk<=2;




