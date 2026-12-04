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

