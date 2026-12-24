CREATE DATABASE RetailInventoryDB;

USE RetailInventoryDB;

CREATE TABLE Category (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Supplier (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    SupplierPhone VARCHAR(15) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Warehouse (
    WarehouseID INT AUTO_INCREMENT PRIMARY KEY,
    WarehouseName VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Product (
    SKU VARCHAR(20) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,

    FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (SupplierID)
        REFERENCES Supplier(SupplierID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Inventory (
    SKU VARCHAR(20),
    WarehouseID INT,
    Quantity INT NOT NULL CHECK (Quantity >= 0),
    ReorderLevel INT NOT NULL DEFAULT 0,

    PRIMARY KEY (SKU, WarehouseID),

    FOREIGN KEY (SKU)
        REFERENCES Product(SKU)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (WarehouseID)
        REFERENCES Warehouse(WarehouseID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;
SHOW TABLES;
