use diggerdb;
-- -- ============================================================Q-1==============================================================
CREATE table customers(
customer_id int PRIMARY KEY,
customer_name VARCHAR(20),
customer_email VARCHAR(20),
customer_address VARCHAR(40)
);

INSERT into customers(customer_id,customer_name,customer_email,customer_address)
VALUES (1,"SHIVAJI","shivaji123@gmail.com","SACHIN");

INSERT into customers(customer_id,customer_name,customer_email,customer_address)
VALUES (2,"NIDHESH","nidhesh732@gmail.com","UNN");

INSERT into customers(customer_id,customer_name,customer_email,customer_address)
VALUES (3,"YASH","yash543@gmail.com","VESU");

INSERT into customers(customer_id,customer_name,customer_email,customer_address)
VALUES (4,"AMIT","amit814@gmail.com","BESTAN");

INSERT into customers(customer_id,customer_name,customer_email,customer_address)
VALUES (5,"ANKUL","ankul635@gmail.com","SURAT");

UPDATE customers SET customer_address = "udhana" WHERE customer_id = 2;

DELETE FROM customers WHERE customer_id = 3;

SELECT * FROM customers WHERE customer_name = "YASH";


-- ============================================================Q-2==============================================================

CREATE TABLE orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2)
);

INSERT INTO orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2026-01-10', 2500.00),
(102, 2, '2026-01-12', 1500.00),
(103, 3, '2026-01-15', 3500.00),
(104, 1, '2026-01-18', 4500.00),
(105, 4, '2026-01-20', 2000.00);


UPDATE orders SET TotalAmount = 3000.00 WHERE Orderid = 102;

DELETE FROM orders WHERE OrderID = 105;

SELECT * FROM orders WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

SELECT MAX(TotalAmount) AS Highest_Amount, MIN(TotalAmount) AS Lowest_Amount, AVG(TotalAmount) AS Average_Amount FROM orders;



-- ============================================================Q-3==============================================================



CREATE TABLE products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);


INSERT INTO products (ProductID, ProductName, Price, Stock)
VALUES
(1, 'Laptop', 55000.00, 10),
(2, 'Mobile', 18000.00, 15),
(3, 'Keyboard', 1200.00, 20),
(4, 'Mouse', 500.00, 0),
(5, 'Monitor', 12000.00, 8);


UPDATE products SET Price = 60000 WHERE ProductID = 1;

DELETE FROM products WHERE Stock = 0;

SELECT * FROM products WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(price) AS highest_price, MIN(price) AS lowest_price FROM products;



-- ============================================================Q-4==============================================================


CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2)
);

INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 101, 1, 2, 110000.00),
(2, 102, 2, 1, 18000.00),
(3, 103, 3, 3, 3600.00),
(4, 104, 4, 2, 1000.00),
(5, 105, 5, 1, 12000.00);

SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails WHERE OrderID = 101;

SELECT SUM(SubTotal) AS Total_Revenue FROM OrderDetails;

SELECT ProductID,SUM(Quantity) AS Total_Ordered FROM OrderDetails GROUP BY ProductID ORDER BY Total_Ordered DESC LIMIT 3;

SELECT COUNT(*) AS Total_Sales FROM OrderDetails WHERE ProductID = 1;




