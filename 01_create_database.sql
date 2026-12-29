-- Grocery Store Management System
-- Database setup for MySQL 8.0+

CREATE DATABASE IF NOT EXISTS grocery_store_db;
USE grocery_store_db;

-- Drop child tables first when rebuilding the project.
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;

CREATE TABLE suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(255) NOT NULL,
    Address TEXT
);

CREATE TABLE categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(255) NOT NULL
);

CREATE TABLE employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    -- Source CSV dates use M/D/YYYY. Kept as text for straightforward CSV import;
    -- convert with STR_TO_DATE(HireDate, '%c/%e/%Y') for date analysis.
    HireDate VARCHAR(20)
);

CREATE TABLE customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Address TEXT
);

CREATE TABLE products (
    ProductID INT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    SupplierID INT NOT NULL,
    CategoryID INT NOT NULL,
    Price DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_products_supplier FOREIGN KEY (SupplierID)
        REFERENCES suppliers(SupplierID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_products_category FOREIGN KEY (CategoryID)
        REFERENCES categories(CategoryID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    EmployeeID INT NOT NULL,
    -- Source CSV dates use M/D/YYYY. Kept as text for straightforward CSV import;
    -- convert with STR_TO_DATE(OrderDate, '%c/%e/%Y') for date analysis.
    OrderDate VARCHAR(20) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (CustomerID)
        REFERENCES customers(CustomerID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_orders_employee FOREIGN KEY (EmployeeID)
        REFERENCES employees(EmployeeID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE order_details (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    PriceEach DECIMAL(12,2) NOT NULL,
    TotalPrice DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_order_details_order FOREIGN KEY (OrderID)
        REFERENCES orders(OrderID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_order_details_product FOREIGN KEY (ProductID)
        REFERENCES products(ProductID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_order_details_quantity CHECK (Quantity > 0),
    CONSTRAINT chk_order_details_prices CHECK (PriceEach >= 0 AND TotalPrice >= 0)
);

-- Import the CSV files using MySQL Workbench Table Data Import Wizard.
-- Import order (parents before children):
-- 1. suppliers.csv -> suppliers
-- 2. categories.csv -> categories
-- 3. Store_Employees.csv -> employees
-- 4. Customers.csv -> customers
-- 5. Products.csv -> products
-- 6. Orders.csv -> orders
-- 7. OrderDetails.csv -> order_details
-- Map CSV headers to the identically named table columns.
