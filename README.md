# SQL Database Management Project

## 📌 Project Overview
This project is based on SQL database management using MySQL. It demonstrates basic SQL operations such as creating tables, inserting records, updating data, deleting records, retrieving information, and using aggregate functions.

## 🛠️ Technologies Used
- MySQL
- SQL
- MySQL Workbench

## 🗄️ Database Name
`diggerdb`

## 📚 Project Tables

### 1. Customers Table
Stores customer information.

**Fields:**
- customer_id (Primary Key)
- customer_name
- customer_email
- customer_address

**Operations Performed:**
- Create Customers Table
- Insert 5 Sample Customers
- Update Customer Address
- Delete Customer Records
- Retrieve Customer Information

### 2. Orders Table
Stores customer order information.

**Fields:**
- OrderID (Primary Key)
- CustomerID
- OrderDate
- TotalAmount

**Operations Performed:**
- Create Orders Table
- Insert 5 Sample Orders
- Update Order Amount
- Delete Orders
- Retrieve Orders from the Last 30 Days
- Find Highest, Lowest and Average Order Amount

### 3. Products Table
Stores product information.

**Fields:**
- ProductID (Primary Key)
- ProductName
- Price
- Stock

**Operations Performed:**
- Create Products Table
- Insert 5 Sample Products
- Sort Products by Price in Descending Order
- Update Product Price
- Delete Out-of-Stock Products
- Retrieve Products Using BETWEEN
- Find Most Expensive and Cheapest Products

### 4. OrderDetails Table
Stores detailed information about customer orders and products.

**Fields:**
- OrderDetailID (Primary Key)
- OrderID
- ProductID
- Quantity
- SubTotal

**Operations Performed:**
- Create OrderDetails Table
- Insert 5 Sample Records
- Retrieve Details of a Specific Order
- Calculate Total Revenue Using SUM()
- Retrieve Top 3 Most Ordered Products
- Count Product Sales Using COUNT()

## 💻 SQL Concepts Practiced

- CREATE TABLE
- INSERT INTO
- SELECT
- UPDATE
- DELETE
- WHERE
- ORDER BY
- GROUP BY
- BETWEEN
- SUM()
- COUNT()
- MAX()
- MIN()
- AVG()
- LIMIT

## 🎯 Project Objectives

- Understand SQL database creation and management.
- Learn how to insert, update and delete records.
- Retrieve specific information using SQL queries.
- Practice aggregate functions.
- Understand sorting and grouping of data.
- Develop practical database management skills.

## 🚀 How to Run This Project

1. Open MySQL Workbench.
2. Create or select the database `diggerdb`.
3. Open the SQL script.
4. Execute the table creation queries in order.
5. Insert the sample records.
6. Execute the SELECT, UPDATE, DELETE and aggregate queries.
7. Check the results in the output panel.

## 👨‍💻 Author
**Nilanchal Behera**

## 📝 Conclusion
This project provides practical knowledge of SQL database management and helps develop a strong understanding of basic SQL commands and database operations using MySQL.
