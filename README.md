# 🗃️ Data Transformer — MySQL Project

<p align="center">
  <b>A practical SQL project for data transformation, analysis, and relational database operations.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge&logo=mysql" alt="MySQL">
  <img src="https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge" alt="SQL">
  <img src="https://img.shields.io/badge/Project-Data%20Analysis-success?style=for-the-badge" alt="Data Analysis">
</p>

## 📌 About the Project

**Data Transformer** is a MySQL project that demonstrates how to create and manage relational tables, insert records, transform text and date values, combine data from multiple tables, and analyze information using SQL queries.

The project uses three main tables:

- **Customers** — customer details and registration dates.
- **Orders** — customer orders, order dates, and total amounts.
- **Employees** — employee details, departments, hire dates, and salaries.

## 🎯 Project Objectives

- Create a database and relational tables.
- Insert and retrieve records using SQL.
- Transform text using string functions.
- Combine related tables using different JOIN operations.
- Use subqueries to filter records.
- Extract and format date values.
- Calculate running totals and ranks with window functions.
- Categorize orders and employee salaries using `CASE`.

## 🧰 Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database management |
| SQL | Data querying and transformation |
| MySQL Workbench | Writing and executing SQL queries |

## 🗂️ Database Structure

### 1. Customers Table

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT (Primary Key) | Unique customer ID |
| FirstName | VARCHAR(50) | Customer first name |
| LastName | VARCHAR(50) | Customer last name |
| Email | VARCHAR(100) | Customer email |
| RegistrationDate | DATE | Registration date |

### 2. Orders Table

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT (Primary Key) | Unique order ID |
| CustomerID | INT (Foreign Key) | Related customer ID |
| OrderDate | DATE | Order date |
| TotalAmount | DECIMAL(10,2) | Order amount |

### 3. Employees Table

| Column | Data Type | Description |
|---|---|---|
| EmployeesID | INT (Primary Key) | Unique employee ID |
| FirstName | VARCHAR(50) | Employee first name |
| LastName | VARCHAR(50) | Employee last name |
| Department | VARCHAR(50) | Department |
| HireDate | DATE | Joining date |
| Salary | DECIMAL(10,2) | Employee salary |

## ⚙️ SQL Concepts Covered

| No. | Concept | Example / Use |
|---:|---|---|
| 1 | Database & Table Creation | `CREATE DATABASE`, `CREATE TABLE` |
| 2 | Data Insertion | `INSERT INTO` |
| 3 | Data Retrieval | `SELECT` |
| 4 | String Functions | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()` |
| 5 | JOIN Operations | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `UNION` |
| 6 | Subqueries | Customers with orders above average amount |
| 7 | Date Functions | `YEAR()`, `MONTH()`, `DATEDIFF()`, `DATE_FORMAT()` |
| 8 | Aggregate & Window Functions | `AVG()`, `SUM() OVER()`, `RANK() OVER()` |
| 9 | Conditional Logic | `CASE` statements |
| 10 | Data Analysis | Above-average salary and discount categories |

## 🧪 Example Queries

### Combine First Name and Last Name

```sql
SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;
```

### Join Customers and Orders

```sql
SELECT *
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;
```

### Calculate Running Total

```sql
SELECT
    OrderID,
    TotalAmount,
    SUM(TotalAmount) OVER(ORDER BY OrderID) AS RunningTotal
FROM Orders;
```

### Rank Orders by Amount

```sql
SELECT
    OrderID,
    TotalAmount,
    RANK() OVER(ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;
```

### Categorize Employee Salaries

```sql
SELECT
    EmployeesID,
    FirstName,
    LastName,
    Salary,
    CASE
        WHEN Salary > 60000 THEN 'High'
        WHEN Salary >= 40000 THEN 'Medium'
        ELSE 'Low'
    END AS Salary_Status
FROM Employees;
```

## ▶️ How to Run the Project

1. Install and open **MySQL Workbench**.
2. Open the `Data Transformer.sql` file.
3. Connect to your MySQL server.
4. Execute the database and table creation statements.
5. Run the insert statements to add sample records.
6. Execute the SELECT queries one by one to view the results.

> **Note:** Run the table creation and INSERT statements only once. If the tables already exist, MySQL may show an “already exists” error. Select the `data_transformer` database before running queries.

## 📸 Screenshots

Add your MySQL Workbench screenshots to the repository and name them as shown below. The images should be placed in a folder named `screenshots`.

### Part 1 — Database & Table Creation

![Screenshot 1 — Database Creation](screenshots/screenshot-1.png)

### Part 2 — Customer Records

![Screenshot 2 — Customer Table](screenshots/screenshot-2.png)

### Part 3 — String Functions

![Screenshot 3 — String Transformation](screenshots/screenshot-3.png)

### Part 4 — Orders Table

![Screenshot 4 — Orders Table](screenshots/screenshot-4.png)

### Part 5 — JOIN Operations

![Screenshot 5 — SQL Joins](screenshots/screenshot-5.png)

### Part 6 — Subqueries & Date Functions

![Screenshot 6 — Subqueries and Date Functions](screenshots/screenshot-6.png)

### Part 7 — Window Functions

![Screenshot 7 — Running Total and Ranking](screenshots/screenshot-7.png)

### Part 8 — Employees Table & Salary Analysis

![Screenshot 8 — Employee Records](screenshots/screenshot-8.png)

### Part 9 — CASE Statements & Final Output

![Screenshot 9 — Final SQL Output](screenshots/screenshot-9.png)

## 📁 Repository Structure

```text
Data-Transformer/
│
├── Data Transformer.sql
├── README.md
└── screenshots/
    ├── screenshot-1.png
    ├── screenshot-2.png
    ├── screenshot-3.png
    ├── screenshot-4.png
    ├── screenshot-5.png
    ├── screenshot-6.png
    ├── screenshot-7.png
    ├── screenshot-8.png
    └── screenshot-9.png
```

## 📄 Complete SQL Code

The complete SQL script used for this project is included below.

```sql
CREATE DATABASE data_transformer;
USE data_transformer;
SELECT * FROM Customers;

CREATE TABLE Customers (

    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customers VALUES
(1,'Riya','Patel','riya.patel@gmail.com','2022-04-15'),
(2,'Meet','Shah','meet.shah@gmail.com','2022-08-12'),
(3,'Krisha','Desai','krisha.desai@gmail.com','2023-02-10'),
(4,'Dev','Mehta','dev.mehta@gmail.com','2023-07-20'),
(5,'Mira','Joshi','mira.joshi@gmail.com','2024-01-05');
SELECT * FROM Customers;


-------FIRSTNAME AND LASTNAME------------

SELECT CONCAT(FirstName,' ',LastName) AS FullName
FROM Customers;


-------------JOHN WITH JONATHAN------------

SELECT REPLACE(FirstName,'Rahul','Rohan') AS NewName
FROM Customers;


--------- UPPERCASE AND LASTNAME LOWERCASE------------

SELECT
UPPER(FirstName) AS FirstName,
LOWER(LastName) AS LastName
FROM Customers;


-----------REMOVE EXTRA SPACES FROM EMAIL----------

SELECT TRIM(Email) AS CleanEmail
FROM Customers;


---------------Order Table----------

CREATE DATABASE data_transformer;
USE data_transformer;
SELECT * FROM Orders;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(101,1,'2023-01-15',1200),
(102,2,'2023-02-20',750),
(103,1,'2023-03-10',450),
(104,3,'2023-04-05',1500),
(105,4,'2023-05-12',600),
(106,2,'2023-06-18',2000);
SELECT * FROM Orders;

-------------INNER JOIN------------

SELECT *
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

------------ LEFT JOIN----------

SELECT *
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


------------ RIGHT JOIN---------------

SELECT *
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


----------- FULL OUTER JOIN----------------

SELECT *
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

UNION

SELECT *
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


---------------CUSTOMERS WITH ORDERS ABOVE AVERAGE AMOUNT-------

SELECT *
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);


--------YEAR AND MONTH FROM ORDERDATE---------

SELECT
OrderID,
YEAR(OrderDate) AS OrderYear,
MONTH(OrderDate) AS OrderMonth
FROM Orders;


--------- DIFFERENCE BETWEEN ORDER DATE AND CURRENT DATE------------

SELECT
OrderID,
OrderDate,
DATEDIFF(CURDATE(),OrderDate) AS DaysDifference
FROM Orders;


-------------FORMAT ORDERDATE----------------

SELECT
OrderID,
DATE_FORMAT(OrderDate,'%d-%b-%Y') AS FormattedDate
FROM Orders;


-------------- RUNNING TOTAL OF TOTALAMOUNT------------

SELECT
OrderID,
TotalAmount,
SUM(TotalAmount) OVER(ORDER BY OrderID) AS RunningTotal
FROM Orders;


--------------RANK ORDERS BY TOTALAMOUNT-------------

SELECT
OrderID,
TotalAmount,
RANK() OVER(ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;


------------- ASSIGN DISCOUNT------------

SELECT
OrderID,
TotalAmount,
CASE
    WHEN TotalAmount > 1000 THEN '10% Discount'
    WHEN TotalAmount > 500 THEN '5% Discount'
    ELSE 'No Discount'
END AS Discount
FROM Orders;


-----------------Employees table------------

CREATE DATABASE data_transformer;

USE data_transformer;
SELECT * FROM Employees;

CREATE TABLE Employees (
    EmployeesID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(6,'Riya','Patel','HR','2023-05-10',45000),
(7,'Meet','Shah','IT','2022-08-15',65000),
(8,'Krisha','Desai','Sales','2024-01-20',40000),
(9,'Dev','Mehta','Finance','2021-06-12',55000),
(10,'Mira','Joshi','IT','2023-09-05',70000);
SELECT * FROM Employees;

-------------EMPLOYEES WITH SALARY ABOVE AVERAGE-----------

SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);


-------------SALARY CATEGORY HIGH, MEDIUM AND LOW------------

SELECT
EmployeeID,
FirstName,
LastName,
Salary,
CASE
    WHEN Salary > 60000 THEN 'High'
    WHEN Salary >= 40000 THEN 'Medium'
    ELSE 'Low'
END AS Salary_Status
FROM Employees;
```

## 🎓 Learning Outcomes

Through this project, I practised relational database creation, SQL data manipulation, string and date transformations, JOIN operations, subqueries, conditional statements, and window functions.

## 👩‍💻 Author

**Your Name**

If you find this project useful, feel free to ⭐ the repository!
