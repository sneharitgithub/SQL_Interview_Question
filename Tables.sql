

CREATE TABLE Customers(
    customer_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(10),
    location VARCHAR(50),
    subscription_status VARCHAR(5),
    age_group VARCHAR(20)
);

INSERT INTO Customers
SELECT DISTINCT
    customer_id,
    age,
    gender,
    location,
    subscription_status,
    age_group
FROM customer_shopping_analysis;

CREATE TABLE Products(
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    item_purchased VARCHAR(100),
    category VARCHAR(50),
    size VARCHAR(10),
    color VARCHAR(30)
);

INSERT INTO Products
(item_purchased,category,size,color)

SELECT DISTINCT
item_purchased,
category,
size,
color

FROM customer_shopping_analysis;

CREATE TABLE Orders(

order_id INT AUTO_INCREMENT PRIMARY KEY,

customer_id INT,

product_id INT,

purchase_amount DECIMAL(8,2),

season VARCHAR(20),

review_rating DECIMAL(2,1),

shipping_type VARCHAR(30),

discount_applied VARCHAR(5),

payment_method VARCHAR(30),

previous_purchases INT,

frequency_of_purchases VARCHAR(30),

purchase_frequency_days DECIMAL(5,1),

FOREIGN KEY(customer_id)
REFERENCES Customers(customer_id),

FOREIGN KEY(product_id)
REFERENCES Products(product_id)

);

INSERT INTO Orders
(
customer_id,
product_id,
purchase_amount,
season,
review_rating,
shipping_type,
discount_applied,
payment_method,
previous_purchases,
frequency_of_purchases,
purchase_frequency_days
)

SELECT

c.customer_id,

p.product_id,

csa.purchase_amount,

csa.season,

csa.review_rating,

csa.shipping_type,

csa.discount_applied,

csa.payment_method,

csa.previous_purchases,

csa.frequency_of_purchases,

NULLIF(csa.purchase_frequency_days,'')

FROM customer_shopping_analysis csa

JOIN Customers c
ON c.customer_id=csa.customer_id

JOIN Products p
ON p.item_purchased=csa.item_purchased
AND p.category=csa.category
AND p.size=csa.size
AND p.color=csa.color;


SELECT COUNT(*) FROM Customers;

SELECT COUNT(*) FROM Products;

SELECT COUNT(*) FROM Orders;








