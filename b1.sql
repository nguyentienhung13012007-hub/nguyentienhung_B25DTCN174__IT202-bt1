CREATE DATABASE mini_mart;
USE mini_mart;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);


CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);


CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0900000001', 'HCM', 'VIP'),
('Tran Thi B', '0900000002', 'HCM', 'Normal'),
('Le Van C', '0900000003', 'Ha Noi', 'VIP'),
('Pham Thi D', '0900000004', 'Da Nang', 'Normal'),
('Hoang Van E', '0900000005', 'HCM', 'Normal'),
('Do Thi F', '0900000006', 'Can Tho', 'Normal'),
('Bui Van G', '0900000007', 'Hue', 'Normal');
INSERT INTO products (product_name, category, price, stock) VALUES
('Milk', 'Food', 20000, 50),
('Bread', 'Food', 15000, 100),
('Apple', 'Food', 30000, 80),
('Shampoo', 'Personal Care', 120000, 30),
('Soap', 'Personal Care', 25000, 0), -- hết hàng
('Toothpaste', 'Personal Care', 40000, 60),
('Notebook', 'Stationery', 15000, 200),
('Pen', 'Stationery', 5000, 300),
('Pencil', 'Stationery', 3000, 150),
('Eraser', 'Stationery', 2000, 120);
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'completed'),
(4, '2026-04-04', 'cancelled'),
(5, '2026-04-05', 'completed');
UPDATE products
SET stock = stock - 5
WHERE id = 1;