-- creating a database
CREATE DATABASE butwal_quickmart;

USE butwal_quickmart;
SHOW DATABASES;

-- creating table cusomters
CREATE TABLE customers (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR (100) NOT NULL,
email VARCHAR (100) NOT NULL UNIQUE,
phone VARCHAR (20) UNIQUE,
is_active BOOLEAN DEFAULT TRUE,
is_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- creating table products
CREATE TABLE products (
product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR (120) NOT NULL,
sku VARCHAR(120) NOT NULL UNIQUE,
price DECIMAL (10,2) NOT NULL,
stock_qty INT NOT NULL DEFAULT 0,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- insert data without column name
INSERT INTO customers VALUES
(NULL, 'Pawan Pandey', 'pawan@gmail.com', '9800000001', TRUE, DEFAULT);

-- insert data with column name
INSERT INTO customers (full_name, email, phone)
VALUES ('Rijan Karki', 'rijan@gmail.com', '970000000');

-- multiple insert
INSERT INTO products (product_name, sku, price, stock_qty)
VALUES 
('Biscuits', 'sku01', 500, 20),
('Noodels', 'sku02', 250, 10 ),
('Cheese', 'sku03', 300, 15),
('Butter', 'sku04', 700, 90);

SELECT * FROM customers;
SELECT * FROM products;

-- displaying all the customers records
SELECT * FROM customers;

-- displaying  full_name and eamil only 
SELECT full_name, email FROM customers;

-- qty_stock between 10 to 50
SELECT * FROM products 
WHERE stock_qty BETWEEN 10 AND 50;

-- like to find customers name starts with A
SELECT * FROM customers WHERE full_name LIKE 'A%';

-- name contain 'sh'
SELECT * FROM customers 
WHERE full_name LIKE '%sh%';

SELECT * FROM products
WHERE price > 500 AND stock_qty >= 5;

SELECT * FROM products
WHERE product_name LIKE '%Oil%' OR price < 200;

-- Task 6: Rename table
RENAME TABLE customers TO client_accounts;
SHOW TABLES;


-- Task 7: Alter tables
ALTER TABLE client_accounts
ADD address VARCHAR(255) NOT NULL DEFAULT 'Not Provided';
DESCRIBE client_accounts;

ALTER TABLE products
ADD category VARCHAR(50) DEFAULT 'General';
DESCRIBE products;

-- Task 8: Move column
ALTER TABLE products
MODIFY sku VARCHAR(50) FIRST;
DESCRIBE products;

-- Task 9: Integrity test
INSERT INTO products (product_name, sku, price, stock_qty)
VALUES ('Duplicate Item', 'SKU001', 400, 10);


INSERT INTO client_accounts (full_name, email, phone)
VALUES ('Fake User', 'pawan@gmail.com', '9800000099');


-- Task 10: Drop database
DROP DATABASE butwal_quickmart;
