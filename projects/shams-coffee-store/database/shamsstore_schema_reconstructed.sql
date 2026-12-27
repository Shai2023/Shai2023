-- SHAMS Coffee Beans Store
-- Reconstructed schema based on the project report and README.
-- This is not the original shamsstore_fixed.sql file.
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS shamsstore
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE shamsstore;

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(255) NOT NULL,
    Phone VARCHAR(30),
    Address TEXT,
    UNIQUE KEY uq_customers_email (Email)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(150) NOT NULL,
    Description TEXT,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL DEFAULT 0,
    Category VARCHAR(100),
    CONSTRAINT chk_products_price CHECK (Price >= 0),
    CONSTRAINT chk_products_stock CHECK (StockQuantity >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer
      FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
      ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS OrderItems (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_orderitems_quantity CHECK (Quantity > 0),
    CONSTRAINT chk_orderitems_price CHECK (UnitPrice >= 0),
    CONSTRAINT fk_orderitems_order
      FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
      ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_orderitems_product
      FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
      ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentDate DATETIME,
    PaymentMethod VARCHAR(60),
    PaymentStatus VARCHAR(60),
    CONSTRAINT uq_payments_order UNIQUE (OrderID),
    CONSTRAINT fk_payments_order
      FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
      ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Shipments (
    ShipmentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ShipmentDate DATETIME,
    ShippingAddress TEXT,
    ShippingStatus VARCHAR(60),
    CONSTRAINT uq_shipments_order UNIQUE (OrderID),
    CONSTRAINT fk_shipments_order
      FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
      ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE OR REPLACE VIEW OrderTotals AS
SELECT
    o.OrderID,
    o.CustomerID,
    o.OrderDate,
    COALESCE(SUM(oi.Quantity * oi.UnitPrice), 0.00) AS TotalAmount
FROM Orders AS o
LEFT JOIN OrderItems AS oi ON oi.OrderID = o.OrderID
GROUP BY o.OrderID, o.CustomerID, o.OrderDate;

-- Add sample records and the original sixteen-query exercise separately.
-- The original project ZIP and SQL files were not available in the recovered files.
