CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Product (
	ProductID VARCHAR(100) PRIMARY KEY,
	ProductName VARCHAR(100),
    Manufacturer  VARCHAR(100),
    Price Decimal(10,2),
    Stock INT
);
CREATE TABLE Customer (
	CustomerID VARCHAR(100) PRIMARY KEY,
	FullName VARCHAR(100),
    Email  VARCHAR(100),
    Phone VARCHAR(15),
    Address VARCHAR(255)
);
CREATE TABLE Orders (
	OrderID VARCHAR(100) PRIMARY KEY,
	OrderDate Date,
    TotalAmount  Decimal(10,2),
    CustomerID VARCHAR(100),
	CONSTRAINT FOREIGN KEY (CustomerID)  REFERENCES Customer(CustomerID)
  
);
CREATE TABLE Order_Detail (
	OrderID VARCHAR(100) ,
	ProductID VARCHAR(100),
    Quantity INT,
	Price Decimal(10,2),
	PRIMARY KEY (OrderID,ProductID),
	CONSTRAINT FOREIGN KEY (OrderID)  REFERENCES Orders(OrderID),
    CONSTRAINT FOREIGN KEY (ProductID)  REFERENCES Product(ProductID)
  
);
ALTER TABLE Orders ADD Note TEXT;
ALTER TABLE Product CHANGE Manufacturer NhaSanXuat VARCHAR(100);
DROP TABLE Order_Detail;
DROP TABLE Orders;
-- Product
-- Product
INSERT INTO Product VALUES
('P001','MacBook Air M2','Apple',25000000,10),
('P002','iPhone 14','Apple',20000000,15),
('P003','Samsung S23','Samsung',18000000,20),
('P004','Dell XPS 13','Dell',22000000,8),
('P005','Asus TUF','Asus',15000000,12);

-- Customer
INSERT INTO Customer VALUES
('C001','Nguyen Van A','a@gmail.com','0123456789','HCM'),
('C002','Tran Thi B','b@gmail.com',NULL,'HN'),
('C003','Le Van C','c@gmail.com','0987654321','DN'),
('C004','Pham Thi D','d@gmail.com','0111111111','CT'),
('C005','Hoang Van E','e@gmail.com','0222222222','HP');

-- Orders
INSERT INTO Orders VALUES
('DH001','2026-03-10',45000000,'C001',NULL),
('DH002','2026-03-15',20000000,'C003',NULL),
('DH003','2026-02-20',18000000,'C004',NULL),
('DH004','2026-03-25',22000000,'C005',NULL),
('DH005','2026-01-10',15000000,'C001',NULL);

-- Order Detail
INSERT INTO Order_Detail VALUES
('DH001','P001',1,25000000),
('DH001','P002',1,20000000),
('DH002','P002',1,20000000),
('DH003','P003',1,18000000),
('DH004','P004',1,22000000);
UPDATE Product 
Set Price = Price * 1.1
WHERE NhaSanXuat = 'Apple';
DELETE FROM Cutomer
WHERE Phone IS NULL;

SELECT * 
FROM Product
WHERE Product BETWEEN 10000000 AND 20000000;

SELECT p.ProductName
From Product p
JOIN Order_Detail od
ON p.ProductID = od.ProductID
WHERE od.OrderID = 'DH001';

SELECT DISTINCT c.*
FROM Customer c
JOIN Orders o 
ON c.CustomerID = o.CustomerID
JOIN Order_Detail od ON o.OrderID = od.OrderID
JOIN Product p ON od.ProductID = p.ProductID 
WHERE p.ProductName = 'MacBook Air M2';


