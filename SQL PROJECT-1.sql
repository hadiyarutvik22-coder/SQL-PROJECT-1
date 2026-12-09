USE DataDigger;

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Address VARCHAR(255)
);

CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(120) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);

CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);

INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@gmail.com', 'Surat'),
('Rahul', 'rahul@gmail.com', 'Ahmedabad'),
('Priya', 'priya@gmail.com', 'Vadodara'),
('Amit', 'amit@gmail.com', 'Rajkot'),
('Neha', 'neha@gmail.com', 'Navsari');


INSERT INTO Products (ProductName, Price, Stock) VALUES
('Keyboard', 750, 25),
('Mouse', 500, 40),
('Headphones', 1500, 15),
('USB Drive', 650, 30),
('Monitor', 8500, 10),
('Laptop Stand', 1200, 20);


INSERT INTO Orders
(CustomerID, OrderDate, TotalAmount) VALUES
(1, CURDATE() - INTERVAL 5 DAY, 1250),
(2, CURDATE() - INTERVAL 12 DAY, 1500),
(1, CURDATE() - INTERVAL 20 DAY, 8500),
(3, CURDATE() - INTERVAL 40 DAY, 1850),
(4, CURDATE() - INTERVAL 2 DAY, 2700),
(5, CURDATE() - INTERVAL 8 DAY, 2400);

INSERT INTO OrderDetails
(OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 1, 750),
(1, 2, 1, 500),
(2, 3, 1, 1500),
(3, 5, 1, 8500),
(4, 2, 1, 500),
(4, 4, 2, 1300),
(5, 6, 1, 1200),
(5, 3, 1, 1500),
(6, 1, 2, 1500),
(6, 2, 1, 500),
(6, 4, 1, 650);


SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Surat Gujarat'
WHERE CustomerID = 1;

SELECT * FROM Customers
WHERE Name = 'Alice';

SELECT * FROM Orders;

SELECT * FROM Orders
WHERE CustomerID = 1;

UPDATE Orders
SET TotalAmount = 1300
WHERE OrderID = 1;

-- DELETE FROM Orders
-- WHERE OrderID = 6;

SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
AND OrderDate <= CURDATE();

SELECT
MAX(TotalAmount) AS HighestAmount,
MIN(TotalAmount) AS LowestAmount,
AVG(TotalAmount) AS AverageAmount
FROM Orders;


SELECT * FROM Products
ORDER BY Price DESC;

UPDATE Products
SET Price = 800
WHERE ProductID = 1;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT * FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products);

SELECT * FROM Products
WHERE Price = (SELECT MIN(Price) FROM Products);


SELECT * FROM OrderDetails
WHERE OrderID = 1;

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

SELECT
Products.ProductName,
SUM(OrderDetails.Quantity) AS TotalQuantity
FROM OrderDetails
JOIN Products
ON OrderDetails.ProductID = Products.ProductID
GROUP BY Products.ProductID, Products.ProductName
ORDER BY TotalQuantity DESC
LIMIT 3;

SELECT
Products.ProductName,
COUNT(OrderDetails.OrderDetailID) AS TimesSold
FROM Products
LEFT JOIN OrderDetails
ON Products.ProductID = OrderDetails.ProductID
WHERE Products.ProductID = 1
GROUP BY Products.ProductID, Products.ProductName;


SELECT
Customers.CustomerID,
Customers.Name,
Orders.OrderID,
Orders.OrderDate,
Orders.TotalAmount
FROM Customers
JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

