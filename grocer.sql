CREATE DATABASE IF NOT EXISTS Grocer;
USE Grocer;

CREATE TABLE IF NOT EXISTS customer (
	customerID INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    address_street VARCHAR(100) NOT NULL,
	address_city VARCHAR(50) NOT NULL,
	address_state VARCHAR(50) NOT NULL,
    pincode INT NOT NULL,
    phone_no BIGINT UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(10)
);


CREATE TABLE IF NOT EXISTS admin (
	adminID INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(50) NOT NULL,
    name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS productCategory (
	categoryID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    noOfProducts BIGINT NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS product (
	productID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0 CHECK (stock>=0),
    brand VARCHAR(50) NOT NULL,
    qty_bought INT NOT NULL DEFAULT 0,
    description VARCHAR(200) NOT NULL DEFAULT "A High-Quality Product.",
    prod_image VARCHAR(200) NOT NULL,
    categoryID INT NOT NULL,
    FOREIGN KEY (categoryID) REFERENCES productCategory(categoryID) ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS store (
	storeID INT AUTO_INCREMENT PRIMARY KEY,
    address_street VARCHAR(100) NOT NULL,
    address_city VARCHAR(50) NOT NULL,
    address_state VARCHAR(50) NOT NULL,
    pincode INT NOT NULL
);

CREATE TABLE IF NOT EXISTS `order` (
	orderID INT AUTO_INCREMENT PRIMARY KEY,
    status VARCHAR(20) NOT NULL DEFAULT "Confirmed",
    total_price DECIMAL(10, 2) NOT NULL,
    time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(255) NOT NULL,
    customerID INT NOT NULL,
    FOREIGN KEY (customerID) REFERENCES customer(customerID)
);

CREATE TABLE IF NOT EXISTS wallet (
	customerID INT NOT NULL,
    balance DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (balance>=0),
    raastID VARCHAR(100) NOT NULL,
    rewardPoints INT NOT NULL DEFAULT 0,
    FOREIGN KEY (customerID) REFERENCES customer(customerID) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS addsToCart (
    customerID INT NOT NULL,
    productID INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity >= 1),
    PRIMARY KEY (customerID, productID),
    FOREIGN KEY (customerID) REFERENCES customer(customerID) ON DELETE CASCADE,
    FOREIGN KEY (productID) REFERENCES product(productID) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS orderConsistsProduct (
    orderID INT NOT NULL,
    productID INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity >= 1),
    PRIMARY KEY (orderID, productID),
    FOREIGN KEY (orderID) REFERENCES `order`(orderID) ON DELETE CASCADE,
    FOREIGN KEY (productID) REFERENCES product(productID) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS storeContainsProduct (
    storeID INT NOT NULL,
    productID INT NOT NULL,
    quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    PRIMARY KEY (productID, storeID),
    FOREIGN KEY (storeID) REFERENCES store(storeID) ON DELETE CASCADE,
    FOREIGN KEY (productID) REFERENCES product(productID) ON DELETE CASCADE
);

SHOW TABLES;

INSERT INTO admin (email, password, name) VALUES
("musa@grocer.com", "musa@2003", "Muhammad Musa");

SELECT * FROM admin;

INSERT INTO productCategory (name, noOfProducts) VALUES
('Milk & Dairy', 100),
('Fruits & Vegetables', 100),
('Edible Oils & Ghee', 50),
('Spices & Herbs', 100),
('Snacks & Munchies', 100),
('Tea, Cold Drinks & Juices', 100),
('Dry Fruit & Nuts', 50),
('Laundry Care', 50),
('Personal Care', 100),
('Health and Wellness', 50);

SELECT * FROM productCategory;

INSERT INTO product (name, price, stock, brand, qty_bought, description, prod_image, categoryID) VALUES
("Olper's Full Cream Milk", 350.00, 50, 'Olpers', 0, "Olper's Full Cream Milk 1 Litre", "olpers.png", 1),
('Pizza Cheese', 1275.00, 50, 'Adams', 0, 'Adams Pizza Cheese (400g)', "cheese.png", 1),
('Onion', 80.00, 50, 'Grocer', 0, 'Fresh Onion 0.95 - 1 kg Mix Size Pack', "onion.png", 2),
('Kinnow', 300.00, 50, 'Grocer', 0, 'Kinnow Polish 0.9 - 1 kg', "kinnow.png", 2),
('Cooking Oil', 1905.00, 50, 'Sufi', 0, 'Sufi Sunflower Oil Bottle (3 Ltr.)', "cooking-oil.png", 3),
('Biryani Masala', 360.00, 50, 'Shan Foods', 0, 'Shan Special Bombay Biryani Masala', "biryani-masala.png", 4),
('Qasuri Methi', 75.00, 50, 'Shan Foods', 0, 'Shan Qasuri Methi Leaves', "qasuri-methi.png", 4),
('Nimko Mix', 60.00, 50, 'Super Crisp', 0, 'Super Crisp Nimko Mix Spicy', "nimko.png", 5),
('Kurkure', 40.00, 50, 'Pepsi', 0, 'Kurkure Red Chilli Chatpata', "kurkure.png", 5),
('Danedar Tea', 380.00, 50, 'Tapal', 0, 'Tapal Danedar Black Leaf Tea 450g', "tea.png", 6),
('Nestle FRUITA VITALS', 155.00, 50, 'Nestle', 0, 'Nestle FRUITA VITALS Apple Juice 200ml', "fruita-vitals.png", 6),
('Ajwa Dates', 2958.00, 50, 'Golden Bite', 0, 'Golden Bite Premium Ajwa Dates (500g)', "khajoor.png", 7),
('Surf Excel', 620.00, 50, 'Unilever', 0, 'Surf Excel Matic Front Load 1kg Washing Powder', "washing-powder.png", 8),
('Body Lotion', 370.00, 50, 'Vaseline', 0, 'Vaseline Cocoa Radiant Glow Lotion 100ml', "lotion.png", 9),
('Liquid Handwash', 320.00, 50, 'Palmolive', 0, 'Palmolive Naturals Liquid Handwash Aloe & Chamomile 225ml', "handwash.png", 9),
('SaniPlast', 105.00, 50, 'Abbott', 0, 'SaniPlast Large Wound Care Bandage', "saniplast.png", 10);

SELECT * FROM product;

INSERT INTO store (address_street, address_city, address_state, pincode) VALUES
('Main Boulevard Gulberg', 'Lahore', 'Punjab', 54660),
('Tariq Road', 'Karachi', 'Sindh', 74400),
('Jinnah Avenue F-7', 'Islamabad', 'Islamabad Capital Territory', 44000),
('Murree Road Saddar', 'Rawalpindi', 'Punjab', 46000);

SELECT * FROM store;

INSERT INTO storeContainsProduct (storeID, productID, quantity) VALUES
(1, 1, 15), (2, 1, 15), (3, 1, 10), (4, 1, 10),
(1, 2, 15), (2, 2, 15), (3, 2, 10), (4, 2, 10),
(1, 3, 15), (2, 3, 15), (3, 3, 10), (4, 3, 10),
(1, 4, 15), (2, 4, 15), (3, 4, 10), (4, 4, 10),
(1, 5, 15), (2, 5, 15), (3, 5, 10), (4, 5, 10),
(1, 6, 15), (2, 6, 15), (3, 6, 10), (4, 6, 10),
(1, 7, 15), (2, 7, 15), (3, 7, 10), (4, 7, 10),
(1, 8, 15), (2, 8, 15), (3, 8, 10), (4, 8, 10),
(1, 9, 15), (2, 9, 15), (3, 9, 10), (4, 9, 10),
(1, 10, 15), (2, 10, 15), (3, 10, 10), (4, 10, 10),
(1, 11, 15), (2, 11, 15), (3, 11, 10), (4, 11, 10),
(1, 12, 15), (2, 12, 15), (3, 12, 10), (4, 12, 10),
(1, 13, 15), (2, 13, 15), (3, 13, 10), (4, 13, 10),
(1, 14, 15), (2, 14, 15), (3, 14, 10), (4, 14, 10),
(1, 15, 15), (2, 15, 15), (3, 15, 10), (4, 15, 10),
(1, 16, 15), (2, 16, 15), (3, 16, 10), (4, 16, 10);

SELECT * FROM storeContainsProduct;