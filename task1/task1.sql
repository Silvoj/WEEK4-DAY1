CREATE DATABASE SalesDB;


USE SalesDB;

CREATE TABLE Stores (
    StoreID INT PRIMARY KEY,
    StoreName VARCHAR(100)
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2)
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    StoreID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID)
);
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
INSERT INTO Stores VALUES
(1,'Hyderabad Store'),
(2,'Delhi Store');

INSERT INTO Products VALUES
(101,'Laptop',50000),
(102,'Mouse',500),
(103,'Keyboard',1000),
(104,'Monitor',12000),
(105,'Printer',8000);

INSERT INTO Orders VALUES
(1,1,'2025-01-10',50500),
(2,1,'2025-01-15',12000),
(3,2,'2025-01-20',8000);

INSERT INTO OrderDetails VALUES
(1,1,101,1),
(2,1,102,1),
(3,2,104,1),
(4,3,105,1);

DELIMITER //

CREATE PROCEDURE sp_TotalSalesPerStore(IN StoreID INT)
BEGIN
    SELECT 
        StoreID,
        SUM(IFNULL(TotalAmount,0)) AS TotalSales
    FROM Orders
    WHERE Orders.StoreID = StoreID
    GROUP BY StoreID;
END 
//DELIMITER ;

DELIMITER //

CREATE PROCEDURE sp_GetOrdersByDateRange(
    IN StartDate DATE,
    IN EndDate DATE
)
BEGIN
    SELECT 
        OrderID,
        StoreID,
        OrderDate,
        TotalAmount
    FROM Orders
    WHERE OrderDate BETWEEN StartDate AND EndDate
    ORDER BY OrderDate;
END //

DELIMITER ;

DELIMITER //

CREATE FUNCTION fn_CalculateDiscountPrice(
    Price DECIMAL(10,2),
    DiscountPercent DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE FinalPrice DECIMAL(10,2);

    SET FinalPrice = Price - (Price * IFNULL(DiscountPercent,0) / 100);

    RETURN FinalPrice;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE sp_Top5SellingProducts()
BEGIN
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalSold
    FROM OrderDetails
    GROUP BY ProductID
    ORDER BY TotalSold DESC
    LIMIT 5;
END //

DELIMITER ;

