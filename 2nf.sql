use admin;
CREATE TABLE OrdersRaw (
    OrderID INT,
    ProductID INT,
    ProductName VARCHAR(50),
    CustomerName VARCHAR(50),
    PRIMARY KEY (OrderID, ProductID)
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50)
);

CREATE TABLE OrderProducts (
    OrderID INT,
    ProductID INT,
    ProductName VARCHAR(50),
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
INSERT INTO Orders VALUES (1, 'Alice'), (2, 'Bob');
INSERT INTO OrderProducts VALUES
(1, 101, 'Keyboard'),
(1, 102, 'Mouse'),
(2, 103, 'Monitor');

SELECT * FROM Orders;
SELECT * FROM OrderProducts;
