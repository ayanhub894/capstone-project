CREATE TABLE IF NOT EXISTS Employees ( 
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    COMISSION_RATE DECIMAL(5,2),  
    CITY VARCHAR(500)
);
INSERT INTO Employees (EmployeeID, FirstName, LastName, COMISSION_RATE, CITY) VALUES
(1, 'John', 'Doe', 0.10, 'New York'),
(2, 'Jane', 'Smith', 0.15, 'Los Angeles'),
(3, 'Emily', 'Johnson', 0.12, 'Chicago'), 
(4, 'Michael', 'Brown', 0.08, 'Houston'); 

CREATE TABLE IF NOT EXISTS CUSTOMERS ( 
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),  
    CITY VARCHAR(50)
);  
INSERT INTO  CUSTOMERS (CustomerID, FirstName, LastName, CITY) VALUES
(1, 'Alice', 'Williams', 'Miami'),
(2, 'Bob', 'Jones', 'New York'),
(3, 'Charlie', 'Davis', 'Chicago'),
(4, 'Diana', 'Garcia', 'Texas');  

CREATE TABLE IF NOT EXISTS ORDERS( 
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerID INT,
    EmployeeID INT,
    Amount DECIMAL(10,2)
); 
INSERT INTO ORDERS (OrderID, OrderDate, CustomerID, EmployeeID, Amount) VALUES
(1, '2024-01-15', 1, 2, 250.00),
(2, '2024-02-20', 2, 1, 450.00),
(3, '2024-03-10', 3, 3, 300.00),
(4, '2024-04-05', 4, 4, 150.00);  
SELECT * FROM Employees; 
SELECT * FROM Customers; 
SELECT * FROM Orders;

SELECT Employees.EmployeeID, Employees.FirstName, Employees.LastName, CUSTOMERS.CustomerID, CUSTOMERS.FirstName, CUSTOMERS.LastName FROM Employees
JOIN CUSTOMERS ON Employees.EmployeeID = CUSTOMERS.CustomerID;



