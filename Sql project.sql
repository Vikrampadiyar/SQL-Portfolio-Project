use classicmodels;

-- a.	Fetch the employee number, first name and last name of those employees who are working as Sales Rep reporting to employee with employeenumber 1102 

SELECT employeeNumber, firstName, lastName
FROM employees
WHERE jobTitle = 'Sales Rep' 
  AND reportsTo = 1102;
  
  -- 	Show the unique productline values containing the word cars at the end
  
SELECT DISTINCT productLine
FROM products
WHERE productLine LIKE '%cars';

-- Using a CASE statement, segment customers into three categories based on their country

select customerNumber, customerName, case
when country in (" USA","Canada") then "North America"
when Country in ("UK","France","Germany") then "Europe"
else "Others" 
end as CustomerSegment from Customers;

-- top 10 products (by productCode) with the highest total order quantity across all orders.

select productcode,sum(quantityordered) as totalquantity from orderdetails group by productcode order by totalquantity desc
limit 10;

/* Company wants to analyse payment frequency by month. Extract the month name from the payment date to count the total number of payments for each month and include only those months with a payment count exceeding 20.
 Sort the results by total number of payments in descending order. */
 
SELECT 
MONTHNAME(paymentDate) AS monthName,
COUNT(*) AS totalPayments
FROM 
Payments
GROUP BY 
MONTHNAME(paymentDate), MONTH(paymentDate)
having
totalPayments > 20
ORDER BY 
totalPayments DESC;

-- Create a table named Customers to store customer information. Include the following columns:

create database Customers_Orders;
use Customers_orders;
create table Customers( 
                      customer_id Int primary key auto_increment,
                      First_Name varchar(50) not null,
                      Last_Name varchar(50) not null,
                      Email varchar(255) unique, 
                      Phone_number varchar (20));
desc Customers;

-- b.	Create a table named Orders to store information about customer orders. Include the following columns

create table orders(
                    Order_id integer primary key auto_increment,
                    Customer_id integer, Foreign key (customer_id) references Customers(Customer_id),
                    Order_date date,
                    Total_amount decimal( 10,2), check( total_amount>0));
alter table  orders modify column total_amount decimal(10,2) check (total_amount>0);
desc orders;

-- . List the top 5 countries (by order count) that Classic Models ships to

SELECT c.country, COUNT(o.orderNumber) AS order_count
FROM Customers as c
JOIN Orders as  o ON c.customerNumber = o.customerNumber
GROUP BY c.country
ORDER BY order_count DESC
LIMIT 5;

-- Create a table project.Find out the names of employees and their related managers.

create table project(EmployeeID integer primary key auto_increment,
                     FUllName varchar(50) not null,
                     Gender enum ( "Male","Female"),
                     Managerid integer);
insert into project value ( 1,"Pranya","Male",3);
insert into project value ( 2, "Priyanka","Female",1);
insert into project value ( 3, "Preety", "Female",null);
insert into project value ( 4, "Anurag", "Male",1);
insert into project value ( 5, "Sambit", "Male",1);
insert into project value ( 6, "Rajesh", "Male",3);
insert into project value ( 7, "Hina", "Female",3);
select * from project;
SELECT 
    m.FullName AS ManagerName,
    e.FullName AS EmployeeName
 FROM Project  as e
JOIN Project as m ON e.ManagerID = m.EmployeeID;

-- Create table facility.
-- Alter the table by adding the primary key and auto increment to Facility_ID column.

create table facility (Facility_ID int , Name varchar (100), State varchar (100),Country varchar (100));
alter table Facility modify column facility_ID int primary key auto_increment;
alter table facility add column city  varchar(100) not null after name ;
desc facility;

-- Create a view named product_category_sales that provides insights into sales performance by product category.

select * from product_category_sales;

-- Stored Procedures in SQL with parameters

CALL Get_country_payments(2003, 'France');

-- . Window functions - Rank, dense_rank, lead and lag
SELECT 
    c.customerName AS CustomerName,
    COUNT(o.orderNumber) AS Order_count,
    RANK() OVER (ORDER BY COUNT(o.orderNumber) DESC) AS  order_frequency
FROM Customers c
JOIN Orders o ON c.customerNumber = o.customerNumber
GROUP BY c.customerNumber, c.customerName
ORDER BY order_frequency;

-- Calculate year wise, month name wise count of orders and year over year (YoY) percentage change. Format the YoY values in no decimals and show in % sign.
SELECT 
    YEAR(orderDate) AS "Year", 
    MONTHNAME(orderDate) AS "Month",
    COUNT(orderNumber) AS "Total Orders",
    CONCAT(ROUND(((COUNT(orderNumber) - LAG(COUNT(orderNumber),1) OVER()) / LAG(COUNT(orderNumber),1) OVER())*100), "%") AS "% YoY Change"
FROM Orders
group by  YEAR(orderDate), MONTHname(orderDate);   

-- Subqueries and their applications

SELECT 
    p.productLine AS ProductLine,
    COUNT(p.productCode) AS ProductCount
FROM Products as p
WHERE p.buyPrice > (SELECT AVG(buyPrice) FROM Products)
GROUP BY p.productLine
ORDER BY ProductCount DESC;

-- ERROR HANDLING in SQL

CREATE TABLE Emp_EH (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    EmailAddress VARCHAR(100)
);
CALL InsertIntoEmp_EH(1, 'John Doe', 'john.doe@example.com');
CALL InsertIntoEmp_EH(1, 'Jane Smith', 'jane.smith@example.com');

-- TRIGGERS

CREATE TABLE Emp_BIT (
    Name VARCHAR(100),
    Occupation VARCHAR(100),
    Working_date DATE,
    Working_hours INT
);
INSERT INTO Emp_BIT (Name, Occupation, Working_date, Working_hours) VALUES
('Robin', 'Scientist', '2020-10-04', 12),
('Warner', 'Engineer', '2020-10-04', 10),
('Peter', 'Actor', '2020-10-04', 13),
('Marco', 'Doctor', '2020-10-04', 14),
('Brayden', 'Teacher', '2020-10-04', 12),
('Antonio', 'Business', '2020-10-04', 11);




