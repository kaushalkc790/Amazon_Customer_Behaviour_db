-- CREATE DATABASE amazon;
USE amazon;

-- A)Create
-- B)INSERT
-- C)DROP/DELETE
-- D)UPDATE
-- E)ALTER
-- F)Grouping
-- G)Joins
-- H)DATE Functions
-- I)AND/OR
-- J)IFNULL
-- K)Simple Queries (Basic Insights)
-- L)Subqueries
-- M)CASE
-- N)View-Based Questions
-- O)Common Table Expressions (CTEs)
-- P)Constraints
-- Q)Indexing
-- R)Intermediate Queries (Behavioral Insights)
-- S)Stored Procedure-Based Questions
-- T)Function-Based Questions
-- U)Window Function-Based Questions
-- V)Behavior and Interaction Insights
-- W)Trigger-Based Questions
-- X)Combination Questions


-- 1. Core customer table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    age INT CHECK (age BETWEEN 13 AND 120),
    gender ENUM('Male', 'Female', 'Non-binary', 'Prefer not to say'),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    registration_date DATE NOT NULL,
    customer_segment VARCHAR(50),
    location_state VARCHAR(50),
    location_country VARCHAR(50),
    is_prime_member BOOLEAN DEFAULT FALSE,
    -- disallow(generate when needed) -> account_age_months INT GENERATED ALWAYS AS (TIMESTAMPDIFF(MONTH, registration_date, CURDATE())) STORED,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_prime_members (is_prime_member),
    INDEX idx_location (location_country, location_state)
);

INSERT INTO customers (age, gender, email, phone, registration_date, customer_segment, location_state, location_country, is_prime_member)
VALUES
(28, 'Male', 'john.doe@example.com', '123-456-7890', '2022-03-12', 'Regular', 'California', 'USA', TRUE),
(35, 'Female', 'jane.smith@example.com', '234-567-8901', '2021-11-15', 'VIP', 'Texas', 'USA', FALSE),
(45, 'Non-binary', 'alex.jones@example.com', '345-678-9012', '2020-06-25', 'Regular', 'Florida', 'USA', FALSE),
(25, 'Female', 'lisa.brown@example.com', '456-789-0123', '2023-01-10', 'New', 'New York', 'USA', TRUE),
(38, 'Male', 'michael.wilson@example.com', '567-890-1234', '2019-04-02', 'Regular', 'Nevada', 'USA', FALSE),
(50, 'Female', 'emily.miller@example.com', '678-901-2345', '2018-09-14', 'VIP', 'California', 'USA', TRUE),
(33, 'Prefer not to say', 'chris.davis@example.com', '789-012-3456', '2022-02-20', 'Regular', 'Illinois', 'USA', FALSE),
(29, 'Male', 'daniel.martin@example.com', '890-123-4567', '2021-07-07', 'New', 'Ohio', 'USA', FALSE),
(60, 'Female', 'susan.lee@example.com', '901-234-5678', '2016-11-10', 'Regular', 'Washington', 'USA', FALSE),
(24, 'Male', 'matthew.garcia@example.com', '012-345-6789', '2023-05-20', 'New', 'Michigan', 'USA', TRUE),
(29, 'Female', 'hannah.rodriguez@example.com', '123-987-6543', '2020-02-28', 'VIP', 'Georgia', 'USA', TRUE),
(41, 'Non-binary', 'pat.ramirez@example.com', '234-876-5432', '2017-03-15', 'Regular', 'Arizona', 'USA', FALSE),
(53, 'Female', 'karen.smith@example.com', '345-765-4321', '2015-10-04', 'VIP', 'California', 'USA', TRUE),
(40, 'Male', 'steven.johnson@example.com', '456-654-3210', '2021-08-25', 'Regular', 'Oregon', 'USA', FALSE),
(18, 'Female', 'olivia.lee@example.com', '567-543-2109', '2023-03-09', 'New', 'North Carolina', 'USA', FALSE),
(34, 'Non-binary', 'ryan.martinez@example.com', '678-432-1098', '2020-11-12', 'Regular', 'Tennessee', 'USA', TRUE),
(47, 'Male', 'kevin.hernandez@example.com', '789-321-0987', '2018-04-18', 'VIP', 'Texas', 'USA', TRUE),
(56, 'Female', 'sandra.perez@example.com', '890-210-9876', '2019-09-30', 'Regular', 'New York', 'USA', FALSE),
(30, 'Male', 'johnathan.taylor@example.com', '901-109-8765', '2022-07-19', 'Regular', 'Florida', 'USA', FALSE),
(26, 'Non-binary', 'blake.jackson@example.com', '012-987-6543', '2023-05-02', 'New', 'Michigan', 'USA', TRUE),
(22, 'Female', 'charlotte.martin@example.com', '123-876-5432', '2023-02-15', 'New', 'North Carolina', 'USA', TRUE),
(31, 'Male', 'nick.james@example.com', '234-765-4321', '2019-05-10', 'VIP', 'Ohio', 'USA', TRUE),
(44, 'Female', 'alice.wilson@example.com', '345-654-3210', '2021-11-08', 'Regular', 'Georgia', 'USA', FALSE),
(36, 'Non-binary', 'avery.brown@example.com', '456-543-2109', '2020-07-06', 'Regular', 'California', 'USA', TRUE),
(50, 'Male', 'joseph.anderson@example.com', '567-432-1098', '2019-12-23', 'VIP', 'Nevada', 'USA', FALSE);

-- 2. Product catalog (now with more details)
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    subcategory VARCHAR(100),
    price DECIMAL(10,2) NOT NULL,
    brand VARCHAR(100),
    avg_rating DECIMAL(3,2),
    total_reviews INT DEFAULT 0,
    stock_quantity INT DEFAULT 0,
    is_prime_eligible BOOLEAN DEFAULT FALSE,
    release_date DATE,
    INDEX idx_category (category, subcategory),
    INDEX idx_brand (brand),
    INDEX idx_price_range (price)
);

INSERT INTO products (product_name, category, subcategory, price, brand, avg_rating, total_reviews, stock_quantity, is_prime_eligible, release_date)
VALUES
('Apple iPhone 13', 'Electronics', 'Smartphones', 799.99, 'Apple', 4.5, 1245, 100, TRUE, '2021-09-24'),
('Samsung Galaxy S21', 'Electronics', 'Smartphones', 699.99, 'Samsung', 4.4, 982, 200, TRUE, '2021-01-14'),
('Sony Noise Cancelling Headphones', 'Electronics', 'Headphones', 348.99, 'Sony', 4.7, 654, 50, TRUE, '2020-10-20'),
('Dell XPS 13 Laptop', 'Electronics', 'Laptops', 1099.99, 'Dell', 4.6, 1321, 75, TRUE, '2021-07-02'),
('Nike Air Max 270', 'Footwear', 'Sneakers', 149.99, 'Nike', 4.3, 567, 150, FALSE, '2020-04-15'),
('Adidas Ultraboost 21', 'Footwear', 'Sneakers', 180.00, 'Adidas', 4.5, 321, 120, TRUE, '2021-03-01'),
('Fitbit Charge 5', 'Electronics', 'Wearables', 179.95, 'Fitbit', 4.3, 432, 100, TRUE, '2021-08-25'),
('Amazon Echo Dot (4th Gen)', 'Electronics', 'Smart Home', 49.99, 'Amazon', 4.7, 3450, 500, TRUE, '2020-10-22'),
('Dyson V11 Torque Drive Vacuum', 'Home Appliances', 'Vacuum Cleaners', 599.99, 'Dyson', 4.8, 870, 80, TRUE, '2021-05-12'),
('KitchenAid Stand Mixer', 'Home Appliances', 'Kitchen Appliances', 379.99, 'KitchenAid', 4.6, 1023, 60, TRUE, '2020-06-30'),
('Samsung 55-Inch 4K TV', 'Electronics', 'TVs', 699.99, 'Samsung', 4.4, 560, 85, TRUE, '2020-11-15'),
('Apple MacBook Air', 'Electronics', 'Laptops', 999.99, 'Apple', 4.6, 789, 120, TRUE, '2021-04-10'),
('Bose SoundLink Revolve', 'Electronics', 'Speakers', 199.99, 'Bose', 4.5, 672, 100, TRUE, '2020-08-22'),
('Canon EOS Rebel T7', 'Electronics', 'Cameras', 549.99, 'Canon', 4.3, 420, 200, TRUE, '2020-05-01'),
('Oculus Quest 2', 'Electronics', 'Virtual Reality', 299.99, 'Oculus', 4.6, 820, 130, TRUE, '2020-10-13'),
('Nike Dri-FIT T-shirt', 'Clothing', 'Activewear', 25.99, 'Nike', 4.4, 800, 200, TRUE, '2021-03-05'),
('Levi’s 501 Original Fit Jeans', 'Clothing', 'Jeans', 59.99, 'Levi\'s', 4.2, 987, 150, FALSE, '2021-02-20'),
('The North Face Jacket', 'Clothing', 'Outerwear', 129.99, 'The North Face', 4.6, 675, 100, TRUE, '2020-11-30'),
('Harman Kardon Onyx Studio 5', 'Electronics', 'Speakers', 449.95, 'Harman Kardon', 4.4, 560, 90, TRUE, '2020-12-01'),
('GoPro HERO10 Black', 'Electronics', 'Cameras', 499.99, 'GoPro', 4.7, 600, 80, TRUE, '2021-09-16'),
('Razer DeathAdder V2', 'Electronics', 'Computer Peripherals', 69.99, 'Razer', 4.5, 789, 150, TRUE, '2021-04-22'),
('Bose QuietComfort 35 II', 'Electronics', 'Headphones', 299.99, 'Bose', 4.6, 789, 100, TRUE, '2019-08-15'),
('Herschel Little America Backpack', 'Accessories', 'Backpacks', 99.99, 'Herschel', 4.5, 1030, 200, TRUE, '2020-07-19'),
('Sony PlayStation 5', 'Electronics', 'Gaming Consoles', 499.99, 'Sony', 4.8, 2350, 50, TRUE, '2020-11-12'),
('Tiffany & Co. Silver Bracelet', 'Jewelry', 'Bracelets', 425.00, 'Tiffany & Co.', 4.5, 300, 30, FALSE, '2021-01-10'),
('Michael Kors Women’s Watch', 'Jewelry', 'Watches', 249.99, 'Michael Kors', 4.4, 600, 60, TRUE, '2020-09-23'),
('Lego Creator 3-in-1 Toy Set', 'Toys', 'Building Toys', 29.99, 'Lego', 4.7, 450, 100, TRUE, '2020-11-14'),
('Nintendo Switch', 'Electronics', 'Gaming Consoles', 299.99, 'Nintendo', 4.7, 1240, 150, TRUE, '2020-03-03');

-- 3. Orders master table (enhanced)
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL,
    order_status ENUM('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled', 'Returned') NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    shipping_method VARCHAR(50),
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    INDEX idx_order_date (order_date),
    INDEX idx_order_status (order_status),
    INDEX idx_customer_orders (customer_id, order_date)
);

INSERT INTO orders (customer_id, order_date, order_status, total_amount, payment_method, shipping_method, estimated_delivery_date, actual_delivery_date)
VALUES
(1, '2025-04-01 10:15:23', 'Delivered', 149.99, 'Credit Card', 'Standard Shipping', '2025-04-05', '2025-04-04'),
(2, '2025-04-02 14:20:31', 'Shipped', 99.50, 'PayPal', 'Expedited Shipping', '2025-04-06', '2025-04-05'),
(3, '2025-04-02 16:45:00', 'Pending', 59.99, 'Credit Card', 'Standard Shipping', '2025-04-08', NULL),
(4, '2025-04-03 11:33:21', 'Delivered', 249.99, 'Debit Card', 'Two-Day Shipping', '2025-04-06', '2025-04-06'),
(5, '2025-04-03 18:40:11', 'Cancelled', 120.00, 'Credit Card', 'Standard Shipping', '2025-04-07', NULL),
(6, '2025-04-04 08:15:43', 'Shipped', 189.95, 'Credit Card', 'Expedited Shipping', '2025-04-08', '2025-04-07'),
(7, '2025-04-04 09:50:02', 'Pending', 89.75, 'PayPal', 'Standard Shipping', '2025-04-09', NULL),
(8, '2025-04-05 13:25:19', 'Delivered', 349.50, 'Debit Card', 'Standard Shipping', '2025-04-10', '2025-04-09'),
(9, '2025-04-05 16:00:45', 'Shipped', 199.99, 'Credit Card', 'One-Day Shipping', '2025-04-06', '2025-04-06'),
(10, '2025-04-06 11:20:12', 'Shipped', 79.99, 'PayPal', 'Expedited Shipping', '2025-04-08', '2025-04-07'),
(11, '2025-04-06 12:30:08', 'Returned', 139.99, 'Credit Card', 'Standard Shipping', '2025-04-09', NULL),
(12, '2025-04-07 14:10:54', 'Pending', 399.99, 'Debit Card', 'Two-Day Shipping', '2025-04-09', NULL),
(13, '2025-04-08 09:45:23', 'Delivered', 159.90, 'Credit Card', 'Standard Shipping', '2025-04-12', '2025-04-11'),
(14, '2025-04-08 15:20:05', 'Shipped', 239.99, 'PayPal', 'Expedited Shipping', '2025-04-10', '2025-04-09'),
(15, '2025-04-09 08:35:19', 'Delivered', 99.50, 'Debit Card', 'Two-Day Shipping', '2025-04-11', '2025-04-10'),
(16, '2025-04-09 13:12:47', 'Shipped', 69.99, 'Credit Card', 'Standard Shipping', '2025-04-12', '2025-04-11'),
(17, '2025-04-10 09:25:09', 'Cancelled', 129.99, 'PayPal', 'Expedited Shipping', '2025-04-14', NULL),
(18, '2025-04-10 17:18:36', 'Delivered', 89.95, 'Debit Card', 'One-Day Shipping', '2025-04-11', '2025-04-10'),
(19, '2025-04-11 08:40:55', 'Pending', 179.90, 'Credit Card', 'Standard Shipping', '2025-04-15', NULL),
(20, '2025-04-11 13:32:19', 'Returned', 59.99, 'PayPal', 'Expedited Shipping', '2025-04-14', NULL),
(21, '2025-04-12 09:10:01', 'Shipped', 129.99, 'Debit Card', 'Standard Shipping', '2025-04-14', '2025-04-13'),
(22, '2025-04-12 15:45:25', 'Delivered', 249.50, 'Credit Card', 'Two-Day Shipping', '2025-04-14', '2025-04-12'),
(23, '2025-04-13 11:20:56', 'Shipped', 109.99, 'PayPal', 'Expedited Shipping', '2025-04-15', '2025-04-14'),
(24, '2025-04-13 14:45:10', 'Shipped', 189.75, 'Debit Card', 'One-Day Shipping', '2025-04-14', '2025-04-13'),
(25, '2025-04-14 10:15:33', 'Pending', 349.99, 'Credit Card', 'Two-Day Shipping', '2025-04-16', NULL);

-- 4. Order items (links orders to products with more details)
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,
    discount_amount DECIMAL(10,2) DEFAULT 0.00,
    tax_amount DECIMAL(10,2) DEFAULT 0.00,
    shipping_cost DECIMAL(10,2) DEFAULT 0.00,
    gift_wrapping BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_sales (product_id),
    INDEX idx_order_details (order_id, product_id)
);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_amount, shipping_cost, gift_wrapping)
VALUES
(1, 1, 2, 79.99, 5.00, 10.00, 5.99, FALSE),
(2, 2, 1, 59.99, 3.00, 7.00, 4.99, TRUE),
(2, 3, 3, 29.99, 0.00, 4.00, 3.50, FALSE),
(3, 4, 1, 49.99, 2.50, 6.00, 5.00, TRUE),
(4, 5, 1, 199.99, 10.00, 20.00, 7.00, FALSE),
(4, 6, 2, 39.99, 0.00, 5.00, 3.99, FALSE),
(5, 7, 4, 24.99, 0.00, 3.00, 2.99, TRUE),
(6, 8, 1, 99.99, 5.00, 10.00, 6.00, TRUE),
(6, 9, 2, 49.99, 0.00, 7.00, 4.50, FALSE),
(7, 10, 1, 79.99, 4.00, 8.00, 5.00, TRUE),
(8, 11, 3, 89.99, 5.00, 9.00, 3.99, FALSE),
(8, 12, 1, 139.99, 0.00, 12.00, 6.50, TRUE),
(9, 13, 2, 69.99, 3.00, 8.00, 4.99, FALSE),
(10, 14, 1, 159.99, 8.00, 15.00, 5.50, TRUE),
(11, 15, 2, 89.99, 0.00, 7.00, 3.99, FALSE),
(12, 16, 4, 29.99, 1.50, 4.00, 3.00, TRUE),
(12, 17, 1, 59.99, 2.00, 6.00, 4.50, FALSE),
(13, 18, 2, 49.99, 0.00, 6.00, 3.50, TRUE),
(14, 19, 1, 149.99, 10.00, 13.00, 5.99, TRUE),
(15, 20, 3, 69.99, 5.00, 8.00, 4.00, FALSE),
(15, 21, 1, 119.99, 7.00, 10.00, 6.00, TRUE),
(16, 22, 2, 29.99, 0.00, 4.00, 3.00, FALSE),
(17, 23, 1, 199.99, 15.00, 18.00, 7.50, TRUE),
(19, 24, 4, 89.99, 0.00, 9.00, 5.00, TRUE),
(21, 25, 1, 109.99, 4.00, 11.00, 6.99, FALSE);

-- 5. Customer browsing behavior (detailed)
CREATE TABLE browsing_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    session_start DATETIME NOT NULL,
    session_end DATETIME,
    device_type ENUM('Desktop', 'Mobile', 'Tablet', 'App'),
    referrer_url VARCHAR(255),
    ip_address VARCHAR(45),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    INDEX idx_session_times (session_start, session_end)
);

INSERT INTO browsing_sessions (customer_id, session_start, session_end, device_type, referrer_url, ip_address)
VALUES
(1, '2025-05-01 08:00:00', '2025-05-01 09:30:00', 'Desktop', 'https://www.example.com/home', '192.168.1.1'),
(2, '2025-05-01 09:05:00', '2025-05-01 09:45:00', 'Mobile', 'https://www.example.com/product/1', '192.168.1.2'),
(3, '2025-05-01 10:00:00', '2025-05-01 11:15:00', 'Tablet', 'https://www.example.com/contact', '192.168.1.3'),
(4, '2025-05-01 11:30:00', '2025-05-01 12:00:00', 'App', 'https://www.example.com/special-offer', '192.168.1.4'),
(5, '2025-05-01 12:10:00', '2025-05-01 13:30:00', 'Desktop', 'https://www.example.com/cart', '192.168.1.5'),
(6, '2025-05-01 14:00:00', '2025-05-01 15:00:00', 'Mobile', 'https://www.example.com/home', '192.168.1.6'),
(7, '2025-05-01 15:10:00', '2025-05-01 16:20:00', 'Tablet', 'https://www.example.com/product/5', '192.168.1.7'),
(8, '2025-05-01 16:25:00', '2025-05-01 17:00:00', 'App', 'https://www.example.com/checkout', '192.168.1.8'),
(9, '2025-05-01 17:30:00', '2025-05-01 18:00:00', 'Desktop', 'https://www.example.com/blog', '192.168.1.9'),
(10, '2025-05-01 18:10:00', '2025-05-01 18:45:00', 'Mobile', 'https://www.example.com/product/3', '192.168.1.10'),
(11, '2025-05-01 19:00:00', '2025-05-01 19:30:00', 'Tablet', 'https://www.example.com/categories', '192.168.1.11'),
(12, '2025-05-01 20:00:00', '2025-05-01 21:30:00', 'App', 'https://www.example.com/product/2', '192.168.1.12'),
(13, '2025-05-01 21:45:00', '2025-05-01 22:30:00', 'Desktop', 'https://www.example.com/wishlist', '192.168.1.13'),
(14, '2025-05-02 08:10:00', '2025-05-02 09:00:00', 'Mobile', 'https://www.example.com/offer', '192.168.2.1'),
(15, '2025-05-02 09:15:00', '2025-05-02 10:00:00', 'Tablet', 'https://www.example.com/contact', '192.168.2.2'),
(16, '2025-05-02 10:20:00', '2025-05-02 11:00:00', 'App', 'https://www.example.com/home', '192.168.2.3'),
(17, '2025-05-02 11:15:00', '2025-05-02 12:10:00', 'Desktop', 'https://www.example.com/blog', '192.168.2.4'),
(18, '2025-05-02 12:20:00', '2025-05-02 13:30:00', 'Mobile', 'https://www.example.com/product/4', '192.168.2.5'),
(19, '2025-05-02 14:00:00', '2025-05-02 14:45:00', 'Tablet', 'https://www.example.com/categories', '192.168.2.6'),
(20, '2025-05-02 15:00:00', '2025-05-02 15:30:00', 'App', 'https://www.example.com/checkout', '192.168.2.7'),
(21, '2025-05-02 16:10:00', '2025-05-02 16:45:00', 'Desktop', 'https://www.example.com/product/7', '192.168.2.8'),
(22, '2025-05-02 17:00:00', '2025-05-02 17:40:00', 'Mobile', 'https://www.example.com/cart', '192.168.2.9'),
(23, '2025-05-02 18:00:00', '2025-05-02 18:50:00', 'Tablet', 'https://www.example.com/product/6', '192.168.2.10'),
(24, '2025-05-02 19:00:00', '2025-05-02 20:00:00', 'App', 'https://www.example.com/wishlist', '192.168.2.11'),
(25, '2025-05-02 20:30:00', '2025-05-02 21:15:00', 'Desktop', 'https://www.example.com/special-offer', '192.168.2.12');

-- 6. Browsing history (links sessions to products)
CREATE TABLE browsing_history (
    browsing_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    product_id INT NOT NULL,
    view_start DATETIME NOT NULL,
    view_duration_seconds INT,
    source ENUM('Search', 'Recommendation', 'Category', 'Deal', 'External', 'Wishlist', 'Cart') NOT NULL,
    FOREIGN KEY (session_id) REFERENCES browsing_sessions(session_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_views (product_id, view_start),
    INDEX idx_session_views (session_id, view_start)
);

INSERT INTO browsing_history (session_id, product_id, view_start, view_duration_seconds, source) VALUES
(1, 1, '2025-05-01 10:00:00', 120, 'Search'),
(1, 2, '2025-05-01 10:05:00', 150, 'Search'),
(2, 3, '2025-05-01 11:00:00', 200, 'Recommendation'),
(2, 4, '2025-05-01 11:15:00', 180, 'Recommendation'),
(3, 5, '2025-05-01 12:00:00', 100, 'Category'),
(3, 6, '2025-05-01 12:05:00', 80, 'Category'),
(4, 7, '2025-05-01 13:00:00', 90, 'Deal'),
(4, 8, '2025-05-01 13:10:00', 110, 'Deal'),
(5, 9, '2025-05-01 14:00:00', 140, 'External'),
(5, 10, '2025-05-01 14:15:00', 160, 'External'),
(6, 11, '2025-05-01 15:00:00', 200, 'Wishlist'),
(6, 12, '2025-05-01 15:20:00', 220, 'Wishlist'),
(7, 13, '2025-05-01 16:00:00', 300, 'Cart'),
(8, 14, '2025-05-01 16:30:00', 180, 'Cart'),
(9, 15, '2025-05-01 17:00:00', 120, 'Search'),
(10, 16, '2025-05-01 17:15:00', 150, 'Search'),
(11, 17, '2025-05-01 18:00:00', 200, 'Recommendation'),
(11, 18, '2025-05-01 18:10:00', 220, 'Recommendation'),
(12, 19, '2025-05-01 19:00:00', 90, 'Category'),
(13, 20, '2025-05-01 19:05:00', 80, 'Category'),
(14, 21, '2025-05-01 20:00:00', 130, 'Deal'),
(15, 22, '2025-05-01 20:15:00', 110, 'Deal'),
(16, 23, '2025-05-01 21:00:00', 150, 'External'),
(17, 24, '2025-05-01 21:15:00', 140, 'External'),
(20, 25, '2025-05-01 22:00:00', 180, 'Wishlist'),
(21, 25, '2025-05-01 22:15:00', 170, 'Wishlist');

-- 7. Shopping cart (with cart items)
CREATE TABLE shopping_carts (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_updated DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    INDEX idx_active_carts (customer_id, is_active)
);

INSERT INTO shopping_carts (customer_id, created_at, last_updated, is_active) VALUES
(20, '2025-04-29 08:01:00', '2025-05-01 08:01:00', TRUE),
(12, '2025-04-21 08:01:00', '2025-04-25 08:01:00', FALSE),
(19, '2025-04-06 08:01:00', '2025-04-11 08:01:00', TRUE),
(25, '2025-04-05 08:01:00', '2025-04-09 08:01:00', TRUE),
(2, '2025-04-29 08:01:00', '2025-05-04 08:01:00', TRUE),
(23, '2025-04-04 08:01:00', '2025-04-07 08:01:00', TRUE),
(9, '2025-04-09 08:01:00', '2025-04-10 08:01:00', FALSE),
(5, '2025-04-12 08:01:00', '2025-04-16 08:01:00', FALSE),
(6, '2025-04-20 08:01:00', '2025-04-22 08:01:00', FALSE),
(20, '2025-04-09 08:01:00', '2025-04-14 08:01:00', TRUE),
(4, '2025-04-22 08:01:00', '2025-04-24 08:01:00', TRUE),
(20, '2025-04-18 08:01:00', '2025-04-22 08:01:00', FALSE),
(4, '2025-04-11 08:01:00', '2025-04-13 08:01:00', TRUE),
(4, '2025-04-29 08:01:00', '2025-04-30 08:01:00', FALSE),
(25, '2025-04-27 08:01:00', '2025-04-29 08:01:00', FALSE),
(22, '2025-04-24 08:01:00', '2025-04-28 08:01:00', TRUE),
(7, '2025-04-18 08:01:00', '2025-04-20 08:01:00', FALSE),
(2, '2025-04-11 08:01:00', '2025-04-15 08:01:00', FALSE),
(12, '2025-04-15 08:01:00', '2025-04-20 08:01:00', TRUE),
(25, '2025-04-06 08:01:00', '2025-04-08 08:01:00', TRUE),
(1, '2025-04-19 08:01:00', '2025-04-22 08:01:00', FALSE),
(14, '2025-04-07 08:01:00', '2025-04-11 08:01:00', FALSE),
(24, '2025-04-13 08:01:00', '2025-04-15 08:01:00', TRUE),
(2, '2025-04-12 08:01:00', '2025-04-17 08:01:00', FALSE),
(21, '2025-05-02 08:01:00', '2025-05-07 08:01:00', TRUE);

-- 8. Cart items (many-to-many between carts and products)
CREATE TABLE cart_items (
    cart_item_id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    added_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_saved_for_later BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (cart_id) REFERENCES shopping_carts(cart_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    UNIQUE KEY uk_cart_product (cart_id, product_id, is_saved_for_later),
    INDEX idx_cart_contents (cart_id, added_at)
);

INSERT INTO cart_items (cart_id, product_id, quantity, added_at, is_saved_for_later) VALUES
(1, 3, 2, '2025-05-01 10:05:00', FALSE),
(2, 5, 1, '2025-05-01 11:00:00', FALSE),
(3, 7, 1, '2025-05-02 09:15:00', TRUE),
(4, 1, 3, '2025-05-02 14:22:00', FALSE),
(5, 10, 2, '2025-05-03 13:00:00', FALSE),
(6, 2, 1, '2025-05-03 15:45:00', TRUE),
(7, 8, 4, '2025-05-03 16:30:00', FALSE),
(8, 6, 2, '2025-05-03 17:00:00', FALSE),
(9, 11, 1, '2025-05-03 17:20:00', TRUE),
(10, 13, 1, '2025-05-04 08:30:00', FALSE),
(11, 4, 2, '2025-05-04 09:10:00', FALSE),
(12, 14, 1, '2025-05-04 09:45:00', TRUE),
(13, 16, 2, '2025-05-04 10:30:00', FALSE),
(14, 15, 1, '2025-05-04 11:00:00', FALSE),
(15, 12, 3, '2025-05-04 11:15:00', FALSE),
(16, 17, 1, '2025-05-04 11:30:00', TRUE),
(17, 18, 2, '2025-05-04 12:00:00', FALSE),
(18, 19, 1, '2025-05-04 12:20:00', FALSE),
(19, 9, 2, '2025-05-04 12:45:00', FALSE),
(20, 20, 1, '2025-05-04 13:00:00', TRUE),
(21, 21, 1, '2025-05-04 13:10:00', FALSE),
(22, 22, 2, '2025-05-04 13:30:00', FALSE),
(23, 23, 1, '2025-05-04 13:45:00', TRUE),
(24, 24, 2, '2025-05-04 14:00:00', FALSE),
(25, 25, 1, '2025-05-04 14:15:00', FALSE);

-- 9. Product reviews (enhanced)
CREATE TABLE product_reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_id INT,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_title VARCHAR(255),
    review_text TEXT,
    review_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    helpful_votes INT DEFAULT 0,
    verified_purchase BOOLEAN DEFAULT FALSE,
    is_media_review BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    INDEX idx_product_ratings (product_id, rating),
    INDEX idx_review_dates (review_date)
);

INSERT INTO product_reviews (customer_id, product_id, order_id, rating, review_title, review_text, review_date, helpful_votes, verified_purchase, is_media_review) VALUES
(1, 5, 2, 5, 'Excellent product', 'Loved the quality and performance!', '2025-05-01 10:00:00', 12, TRUE, FALSE),
(2, 7, 3, 4, 'Very good', 'Works as expected.', '2025-05-01 11:20:00', 5, TRUE, TRUE),
(3, 2, 1, 3, 'Average', 'It is okay for the price.', '2025-05-01 12:00:00', 3, FALSE, FALSE),
(4, 4, 2, 5, 'Fantastic!', 'Exceeded my expectations.', '2025-05-02 09:45:00', 8, TRUE, TRUE),
(5, 8, 4, 2, 'Disappointed', 'Stopped working after a week.', '2025-05-02 14:30:00', 0, FALSE, FALSE),
(6, 9, NULL, 1, 'Terrible experience', 'Don’t buy this product.', '2025-05-03 08:15:00', 1, FALSE, FALSE),
(7, 6, 3, 4, 'Good value', 'Decent features at this price.', '2025-05-03 13:00:00', 4, TRUE, FALSE),
(8, 3, NULL, 5, 'Highly recommended', 'I’ll buy this again.', '2025-05-03 17:30:00', 10, TRUE, TRUE),
(9, 10, 5, 4, 'Satisfied', 'Delivered on time and works great.', '2025-05-04 09:00:00', 6, TRUE, FALSE),
(10, 1, NULL, 3, 'Mixed feelings', 'Has pros and cons.', '2025-05-04 10:10:00', 2, FALSE, FALSE),
(11, 12, 6, 5, 'Perfect!', 'Everything I hoped for.', '2025-05-04 11:30:00', 11, TRUE, TRUE),
(12, 11, 4, 2, 'Not great', 'Disappointing experience.', '2025-05-04 12:00:00', 0, FALSE, FALSE),
(13, 14, NULL, 4, 'Nice design', 'Looks very stylish.', '2025-05-04 12:45:00', 5, TRUE, TRUE),
(14, 15, 6, 1, 'Poor build', 'Broke after few days.', '2025-05-04 13:00:00', 0, FALSE, FALSE),
(15, 13, NULL, 3, 'Average quality', 'Neither good nor bad.', '2025-05-04 13:30:00', 2, FALSE, FALSE),
(16, 16, 8, 5, 'Great product', 'Absolutely love it!', '2025-05-04 14:00:00', 15, TRUE, TRUE),
(17, 18, NULL, 4, 'Good enough', 'Serves the purpose.', '2025-05-04 14:15:00', 3, TRUE, FALSE),
(18, 17, 9, 5, 'Amazing', 'Highly functional and reliable.', '2025-05-04 15:00:00', 9, TRUE, TRUE),
(19, 19, 10, 2, 'Could be better', 'Expected more features.', '2025-05-04 15:30:00', 1, FALSE, FALSE),
(20, 20, 11, 1, 'Very bad', 'Total waste of money.', '2025-05-04 16:00:00', 0, FALSE, FALSE),
(21, 21, NULL, 4, 'Nice and compact', 'Fits well and easy to use.', '2025-05-04 16:30:00', 4, TRUE, FALSE),
(22, 22, 12, 5, 'Excellent service', 'Fast delivery and top product.', '2025-05-04 17:00:00', 7, TRUE, TRUE),
(23, 23, NULL, 3, 'Just okay', 'Does its job.', '2025-05-04 17:20:00', 2, FALSE, FALSE),
(24, 24, 13, 4, 'Pretty good', 'No complaints so far.', '2025-05-04 17:45:00', 3, TRUE, FALSE),
(25, 25, NULL, 2, 'Not impressed', 'Wouldn’t buy again.', '2025-05-04 18:00:00', 1, FALSE, FALSE);

-- 10. Wishlist (with priority and notes)
CREATE TABLE wishlists (
    wishlist_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    wishlist_name VARCHAR(100) DEFAULT 'My Wishlist',
    is_public BOOLEAN DEFAULT FALSE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    INDEX idx_customer_wishlists (customer_id)
);

INSERT INTO wishlists (customer_id, wishlist_name, is_public, created_at) VALUES
(1, 'Birthday Wishlist', TRUE, '2024-12-01 10:00:00'),
(2, 'My Wishlist', FALSE, '2024-11-15 12:34:00'),
(3, 'Gadgets to Buy', TRUE, '2024-10-10 14:22:30'),
(4, 'Holiday Shopping', FALSE, '2024-09-25 16:45:00'),
(5, 'My Wishlist', FALSE, '2024-09-01 08:00:00'),
(6, 'Books I Love', TRUE, '2024-08-20 11:11:11'),
(7, 'Future Upgrades', FALSE, '2024-08-18 09:00:00'),
(8, 'Tech Wishlist', TRUE, '2024-08-10 13:13:13'),
(9, 'Wish for Wedding', FALSE, '2024-07-07 07:07:07'),
(10, 'Fitness Gear', TRUE, '2024-06-30 15:30:00'),
(11, 'My Wishlist', FALSE, '2024-06-15 14:00:00'),
(12, 'Kids Wishlist', TRUE, '2024-06-01 12:00:00'),
(13, 'Home Upgrade', FALSE, '2024-05-20 18:20:00'),
(14, 'My Wishlist', TRUE, '2024-05-10 10:10:10'),
(15, 'Game Night', FALSE, '2024-04-25 19:00:00'),
(16, 'Music Wishlist', TRUE, '2024-04-10 20:20:20'),
(17, 'Photography Gear', FALSE, '2024-03-30 11:00:00'),
(18, 'My Wishlist', FALSE, '2024-03-15 10:00:00'),
(19, 'College Essentials', TRUE, '2024-03-01 09:30:00'),
(20, 'Kitchen Dreams', FALSE, '2024-02-20 08:45:00'),
(21, 'Baby Essentials', TRUE, '2024-02-05 13:00:00'),
(22, 'Camping Gear', FALSE, '2024-01-25 14:25:00'),
(23, 'Office Supplies', TRUE, '2024-01-10 15:45:00'),
(24, 'Luxury Items', FALSE, '2024-01-01 10:10:00'),
(25, 'My Wishlist', TRUE, '2023-12-15 16:00:00');

-- 11. Wishlist items (many-to-many between wishlists and products)
CREATE TABLE wishlist_items (
    wishlist_item_id INT AUTO_INCREMENT PRIMARY KEY,
    wishlist_id INT NOT NULL,
    product_id INT NOT NULL,
    added_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    priority ENUM('High', 'Medium', 'Low') DEFAULT 'Medium',
    notes TEXT,
    desired_quantity INT DEFAULT 1,
    FOREIGN KEY (wishlist_id) REFERENCES wishlists(wishlist_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    UNIQUE KEY uk_wishlist_product (wishlist_id, product_id),
    INDEX idx_wishlist_contents (wishlist_id, added_date)
);

INSERT INTO wishlist_items (wishlist_id, product_id, added_date, priority, notes, desired_quantity) VALUES
(1, 1, '2024-12-02 10:00:00', 'High', 'Birthday gift idea', 1),
(2, 2, '2024-11-16 12:00:00', 'Medium', 'Compare with similar items', 2),
(3, 3, '2024-10-11 14:00:00', 'Low', 'Optional upgrade', 1),
(4, 4, '2024-09-26 16:00:00', 'High', 'For holiday season', 1),
(5, 5, '2024-09-02 08:00:00', 'Medium', 'Discount expected soon', 3),
(6, 6, '2024-08-21 11:30:00', 'Low', 'Not urgent', 1),
(7, 7, '2024-08-19 09:15:00', 'High', 'Top of wishlist', 2),
(8, 8, '2024-08-11 13:00:00', 'Medium', 'Useful for work', 1),
(9, 9, '2024-07-08 07:30:00', 'Low', 'Can wait', 1),
(10, 10, '2024-06-30 16:00:00', 'High', 'Birthday present', 1),
(11, 11, '2024-06-16 14:00:00', 'Medium', 'Looks good', 1),
(12, 12, '2024-06-02 12:30:00', 'Low', 'Might change mind', 1),
(13, 13, '2024-05-21 18:30:00', 'High', 'Priority for renovation', 2),
(14, 14, '2024-05-11 10:15:00', 'Medium', 'Matches kitchen style', 1),
(15, 15, '2024-04-26 19:00:00', 'High', 'Board game night', 3),
(16, 16, '2024-04-11 20:00:00', 'Low', 'Just for fun', 1),
(17, 17, '2024-03-31 11:30:00', 'High', 'Photography essential', 2),
(18, 18, '2024-03-16 10:10:00', 'Medium', 'Good reviews', 1),
(19, 19, '2024-03-02 09:40:00', 'Low', 'Useful but not needed soon', 1),
(20, 20, '2024-02-21 08:50:00', 'High', 'Must have for kitchen', 1),
(21, 21, '2024-02-06 13:30:00', 'Medium', 'For baby shower', 2),
(22, 22, '2024-01-26 14:30:00', 'Low', 'Nice to have', 1),
(23, 23, '2024-01-11 15:50:00', 'High', 'For home office', 1),
(24, 24, '2024-01-02 10:20:00', 'Medium', 'Luxury item', 1),
(25, 25, '2023-12-16 16:10:00', 'High', 'Year-end gift to self', 1);

-- 12. Product recommendations (complex relationships)
CREATE TABLE product_recommendations (
    recommendation_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    source_product_id INT,
    recommended_product_id INT NOT NULL,
    recommendation_type ENUM('Frequently Bought Together', 'Customers Who Viewed', 
                            'Similar Items', 'Based on Your History', 'Sponsored') NOT NULL,
    recommendation_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    position INT NOT NULL,
    was_clicked BOOLEAN DEFAULT FALSE,
    resulted_in_purchase BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (source_product_id) REFERENCES products(product_id),
    FOREIGN KEY (recommended_product_id) REFERENCES products(product_id),
    INDEX idx_recommendation_performance (recommendation_type, was_clicked, resulted_in_purchase),
    INDEX idx_customer_recommendations (customer_id, recommendation_date)
);

INSERT INTO product_recommendations 
(customer_id, source_product_id, recommended_product_id, recommendation_type, recommendation_date, position, was_clicked, resulted_in_purchase) 
VALUES
(1, 1, 2, 'Frequently Bought Together', '2024-04-01 10:00:00', 1, TRUE, TRUE),
(2, 2, 3, 'Customers Who Viewed', '2024-04-02 11:15:00', 2, FALSE, FALSE),
(3, 3, 4, 'Similar Items', '2024-04-03 12:30:00', 3, TRUE, FALSE),
(4, 4, 5, 'Based on Your History', '2024-04-04 09:45:00', 1, TRUE, TRUE),
(5, 5, 6, 'Sponsored', '2024-04-05 14:00:00', 2, FALSE, FALSE),
(6, 6, 7, 'Frequently Bought Together', '2024-04-06 13:10:00', 1, TRUE, FALSE),
(7, 7, 8, 'Customers Who Viewed', '2024-04-07 15:30:00', 3, FALSE, FALSE),
(8, 8, 9, 'Similar Items', '2024-04-08 10:20:00', 2, TRUE, TRUE),
(9, 9, 10, 'Based on Your History', '2024-04-09 16:00:00', 1, FALSE, FALSE),
(10, 10, 11, 'Sponsored', '2024-04-10 08:50:00', 2, TRUE, TRUE),
(11, 11, 12, 'Frequently Bought Together', '2024-04-11 09:10:00', 3, FALSE, FALSE),
(12, 12, 13, 'Customers Who Viewed', '2024-04-12 11:30:00', 1, TRUE, TRUE),
(13, 13, 14, 'Similar Items', '2024-04-13 12:45:00', 2, FALSE, FALSE),
(14, 14, 15, 'Based on Your History', '2024-04-14 10:05:00', 1, TRUE, TRUE),
(15, 15, 16, 'Sponsored', '2024-04-15 14:30:00', 2, TRUE, FALSE),
(16, 16, 17, 'Frequently Bought Together', '2024-04-16 13:15:00', 1, FALSE, FALSE),
(17, 17, 18, 'Customers Who Viewed', '2024-04-17 15:40:00', 3, TRUE, TRUE),
(18, 18, 19, 'Similar Items', '2024-04-18 10:25:00', 2, FALSE, FALSE),
(19, 19, 20, 'Based on Your History', '2024-04-19 16:10:00', 1, TRUE, TRUE),
(20, 20, 21, 'Sponsored', '2024-04-20 08:55:00', 2, FALSE, FALSE),
(21, 21, 22, 'Frequently Bought Together', '2024-04-21 09:20:00', 3, TRUE, TRUE),
(22, 22, 23, 'Customers Who Viewed', '2024-04-22 11:35:00', 1, FALSE, FALSE),
(23, 23, 24, 'Similar Items', '2024-04-23 12:50:00', 2, TRUE, FALSE),
(24, 24, 25, 'Based on Your History', '2024-04-24 10:15:00', 1, TRUE, TRUE),
(25, 25, 1, 'Sponsored', '2024-04-25 14:45:00', 2, FALSE, FALSE);

-- 13. Customer service interactions (with multiple relationships)
CREATE TABLE customer_service_cases (
    case_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_id INT,
    product_id INT,
    case_type ENUM('Delivery', 'Returns', 'Product Info', 'Account', 'Payment', 'Technical') NOT NULL,
    case_status ENUM('Open', 'In Progress', 'Resolved', 'Escalated') NOT NULL DEFAULT 'Open',
    opened_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_date DATETIME,
    resolution_code VARCHAR(50),
    satisfaction_rating INT CHECK (satisfaction_rating BETWEEN 1 AND 5),
    notes TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_case_types (case_type, case_status),
    INDEX idx_customer_cases (customer_id, opened_date)
);

INSERT INTO customer_service_cases (customer_id, order_id, product_id, case_type, case_status, opened_date, resolved_date, resolution_code, satisfaction_rating, notes) VALUES
(1, 1, 2, 'Delivery', 'Resolved', '2024-05-01 10:00:00', '2024-05-02 12:30:00', 'DEL_OK', 4, 'Package arrived late.'),
(2, 3, 5, 'Returns', 'Open', '2024-05-02 09:00:00', NULL, NULL, NULL, 'Requesting a return for wrong item.'),
(3, NULL, NULL, 'Account', 'Resolved', '2024-05-03 14:00:00', '2024-05-03 15:00:00', 'ACC_FIX', 5, 'Issue with login credentials.'),
(4, 4, 6, 'Product Info', 'In Progress', '2024-05-04 11:00:00', NULL, NULL, NULL, 'Clarification about product warranty.'),
(5, 6, 7, 'Technical', 'Resolved', '2024-05-05 08:00:00', '2024-05-05 10:00:00', 'TECH_RES', 3, 'App not syncing with product.'),
(6, 7, NULL, 'Payment', 'Open', '2024-05-06 13:00:00', NULL, NULL, NULL, 'Card was charged twice.'),
(7, 8, 8, 'Returns', 'Resolved', '2024-05-06 10:00:00', '2024-05-08 14:00:00', 'RET_OK', 5, 'Return processed successfully.'),
(8, NULL, NULL, 'Account', 'Escalated', '2024-05-07 09:00:00', NULL, NULL, NULL, 'Account was locked without reason.'),
(9, 9, 10, 'Delivery', 'Open', '2024-05-07 12:00:00', NULL, NULL, NULL, 'Package not yet delivered.'),
(10, 10, 12, 'Product Info', 'Resolved', '2024-05-08 13:00:00', '2024-05-08 14:00:00', 'INFO_PROVIDED', 4, 'Needed user manual.'),
(1, 11, NULL, 'Payment', 'Resolved', '2024-05-09 09:00:00', '2024-05-09 10:00:00', 'PAY_FIX', 4, 'Refund issued.'),
(2, 12, 13, 'Technical', 'Open', '2024-05-10 08:00:00', NULL, NULL, NULL, 'Error while setting up.'),
(3, 13, 14, 'Delivery', 'In Progress', '2024-05-11 07:00:00', NULL, NULL, NULL, 'Damaged product received.'),
(4, 14, NULL, 'Account', 'Resolved', '2024-05-11 15:00:00', '2024-05-11 16:00:00', 'ACC_RECOVERED', 5, 'Password reset issue.'),
(5, 15, 15, 'Returns', 'Resolved', '2024-05-12 10:00:00', '2024-05-13 11:00:00', 'RET_PROCESSED', 5, 'Return label sent.'),
(6, 16, 16, 'Product Info', 'Open', '2024-05-13 12:00:00', NULL, NULL, NULL, 'Size chart missing.'),
(7, 17, 17, 'Delivery', 'Resolved', '2024-05-14 11:00:00', '2024-05-14 13:00:00', 'DEL_SUCCESS', 4, 'Package rerouted successfully.'),
(8, 18, 18, 'Technical', 'Escalated', '2024-05-15 08:00:00', NULL, NULL, NULL, 'Repeated disconnection issue.'),
(9, NULL, NULL, 'Account', 'Open', '2024-05-16 09:00:00', NULL, NULL, NULL, 'Need to update email.'),
(10, 19, 19, 'Payment', 'Resolved', '2024-05-16 10:00:00', '2024-05-16 11:00:00', 'PAY_OK', 5, 'Transaction verified.'),
(1, 20, 20, 'Returns', 'In Progress', '2024-05-17 08:00:00', NULL, NULL, NULL, 'Initiated return.'),
(2, 21, 21, 'Technical', 'Open', '2024-05-17 09:00:00', NULL, NULL, NULL, 'Unable to install driver.'),
(3, 22, 22, 'Product Info', 'Resolved', '2024-05-18 10:00:00', '2024-05-18 10:30:00', 'INFO_OK', 5, 'Provided feature list.'),
(4, 23, 23, 'Payment', 'In Progress', '2024-05-19 08:00:00', NULL, NULL, NULL, 'Unable to apply discount code.'),
(5, 24, 24, 'Delivery', 'Escalated', '2024-05-20 07:00:00', NULL, NULL, NULL, 'Item stuck in transit.');


-- ACTUAL SQL BEGINS HERE


-- A)CREATE
-- 1)Write a query to create a new_orders table with columns for order_id, customer_id, order_date, total_amount, and order_status, where order_status can be 'Pending', 'Shipped', or 'Delivered'.

show tables;
show columns from customers;
create table new_orders(
order_id int auto_increment primary key,
customer_id int not null,
order_date date,
total_amount  decimal(10,2),
order_status enum('Pending', 'Shipped','Delivered'),
foreign key (customer_id) references customers(customer_id)
);
show columns from customers;

-- 2)How would you create a stored procedure that retrieves all products in the products table based on the category and price_range provided as input parameters?

show columns from products;
select * from products;
drop procedure if exists get_all_products;
delimiter $
create procedure get_all_products(
in _category varchar(100),
in _min_price decimal(10,2),
in _max_price decimal(10,2)
)
begin
select * from products where category = _category
	and price between _min_price and _max_price;
end $
delimiter ;
call get_all_products('Electronics',500, 700);

-- 3)Write a query to create an index on the actual_delivery_date column of the orders table to improve query performance when searching for actual_delivery by date.

select * from orders;
show columns from orders;
-- drop index order_by_date on orders;
create index idx_actual_delivery_date on orders(actual_delivery_date);


-- B)INSERT
-- 4)Write a query to insert a new row into the shopping_carts table for a customer with customer_id 10, where the is_active status is TRUE.

select * from shopping_carts;
show columns from shopping_carts;
insert into shopping_carts(customer_id, is_active) values(10, true);

-- 5)How would you insert a new record into the product_reviews table, giving a 5-star rating for a product with product_id 2 and a customer_id of 15, along with a review title and text?

select * from product_reviews;
delete from product_reviews where customer_id = 15 and product_id = 2;
insert into product_reviews(customer_id, product_id, rating, review_title, review_text)
values (15, 2, 5, 'Kaushal\'s review', 'Kaushal really likes it');

-- 6)Write an INSERT statement to add 2 new item to a customer's wishlist in the wishlist_items table, including the wishlist_id, product_id, priority as 'High','medium', and desired_quantity as 2,3 respectively.

select * from wishlist_items;
insert into wishlist_items(wishlist_id, product_id,priority,desired_quantity) values
(23,20, 'High',2),
(11,21, 'Medium',3);

-- C)DROP/DELETE
-- 7)How would you delete all records from the customer_service_cases table where the case_status is 'Resolved' and the satisfaction_rating is less than 4?

select * from customer_service_cases where case_status = 'Resolved' and satisfaction_rating < 4;
delete from customer_service_cases where case_status = 'Resolved' and satisfaction_rating < 4;

-- 8)Write a query to drop the new_orders  table from the database permanently.

select * from new_orders;
drop table new_orders;

-- 9)How would you delete a specific product from the products table and remove all related entries in the wishlist_items and cart_items tables using cascading deletes?

select * from products;
select * from wishlist_items;
select * from cart_items;
SELECT
  CONSTRAINT_NAME,
  TABLE_NAME,
  COLUMN_NAME,
  REFERENCED_TABLE_NAME,
  REFERENCED_COLUMN_NAME
FROM
  information_schema.KEY_COLUMN_USAGE
WHERE
  TABLE_NAME = 'product_reviews '
  AND REFERENCED_TABLE_NAME = 'products';
alter table wishlist_items drop foreign key wishlist_items_ibfk_2;
alter table wishlist_items add constraint wishlist_items_ibfk_2
	foreign key (product_id) references products (product_id)
	on delete cascade;
alter table cart_items drop foreign key cart_items_ibfk_2;
alter table cart_items add constraint cart_items_ibfk_2
	foreign key (product_id) references products (product_id)
    on delete cascade;
ALTER TABLE browsing_history DROP FOREIGN KEY browsing_history_ibfk_2;
ALTER TABLE browsing_history
ADD CONSTRAINT browsing_history_ibfk_2
	FOREIGN KEY (product_id) REFERENCES products(product_id)
	ON DELETE CASCADE;
alter table order_items drop foreign key order_items_ibfk_2;
alter table order_items add constraint order_items_ibfk_2
	foreign key (product_id) references products (product_id)
    on delete cascade;
ALTER TABLE product_recommendations DROP FOREIGN KEY product_recommendations_ibfk_2;
ALTER TABLE product_recommendations DROP FOREIGN KEY product_recommendations_ibfk_3;
ALTER TABLE product_recommendations 
	ADD CONSTRAINT product_recommendations_ibfk_2
	FOREIGN KEY (source_product_id) REFERENCES products(product_id)
	ON DELETE CASCADE;
ALTER TABLE product_recommendations 
	ADD CONSTRAINT product_recommendations_ibfk_3
	FOREIGN KEY (recommended_product_id) REFERENCES products(product_id)
	ON DELETE CASCADE;
ALTER TABLE product_reviews DROP FOREIGN KEY product_reviews_ibfk_2;
ALTER TABLE product_reviews 
	ADD CONSTRAINT product_reviews_ibfk_2
	FOREIGN KEY (product_id) REFERENCES products(product_id)
	ON DELETE CASCADE;	
delete from products where product_id = 25; -- there must be on delete cascase in wishlist_items,cart_items and ... related tables


-- D)UPDATE
-- 10)Write an UPDATE statement to set the is_active status to FALSE for all shopping_carts that have not been updated in the last 12 hours.

select * from shopping_carts;
update shopping_carts set is_active = false where last_updated < now() - interval 12 hour;

-- 11)How would you use UPDATE to apply a 10% discount to all products in the products table where the category is 'Electronics'?

start transaction;
select * from products;
update products set price = round(price - (0.1*price),2) where category = 'Electronics';
-- rollback;
commit;

-- 12)Write an UPDATE query to change the status to 'Resolved' in the customer_service_cases table where the case_id is 2 and the case_status is 'Open'.

select * from customer_service_cases;
start transaction;
update customer_service_cases set case_status = 'Resolved' where case_id = 2 and case_status = 'Open';
commit;

-- 13)How would you update the priority field to 'High' in the wishlist_items table for items added in the last 1 day?

select * from wishlist_items;
start transaction;
SELECT * FROM wishlist_items 
	WHERE added_date > NOW() - INTERVAL 1 DAY;
update wishlist_items set priority = 'High' where added_date > now() - interval 1 day;
-- rollback;
commit;

-- 14)Write an UPDATE query to set the quantity in the cart_items table to 2 for all products added by customers in the customer_segment 'VIP'.

select * from cart_items;
select * from customers;
select * from shopping_carts;
start transaction;
update cart_items c
	inner join shopping_carts s on c.cart_id = s.cart_id
	inner join customers cu on s.customer_id = cu.customer_id
set c.quantity = 2
where cu.customer_segment = 'VIP';
commit;


-- E)ALTER
-- 15)How would you use the ALTER statement to add a last_purchase_date column (of type DATETIME) to the customers table to track the date of the customer’s last purchase?

select * from customers;
alter table customers add last_purchase_date datetime default null on update current_timestamp;
describe customers;

-- 16)How would you modify the orders table to change the payment method column type from VARCHAR(50) to ENUM('Credit Card', 'Debit Card', 'PayPal') using the ALTER statement?

select * from orders;
describe orders;
alter table orders modify column payment_method enum('Credit Card', 'Debit Card', 'PayPal') null;

-- 17)How would you add a new index on the order_item_id and order_id columns in the order_items table using ALTER to optimize query performance?

select * from order_items;
alter table order_items 
	add index idx_order_id_item (order_item_id, order_id);
show indexes from order_items;

-- 18)How would you use ALTER to rename the order_date column to order_done_at in the orders table?

 select * from orders;
 describe orders;
 alter table orders rename column order_date to order_done_at;

-- 19)How would you use ALTER to modify the quantity column in the cart_items table to allow values from 1 to 100 (instead of the previous constraint)?

describe cart_items;
select * from cart_items;
alter table cart_items modify quantity int check(quantity between 1 and 100);
show create table cart_items; -- check
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (3, 23,101);  -- check

-- F)Grouping
-- 20)How can you use GROUP BY to calculate the total number of products purchased by each customer from the order_items table?

select * from order_items;
select * from customers;
select * from orders;
select c.customer_id, substring_index(c.email, '.', 1) as first_name, sum(oi.quantity) as total_quantity
-- SELECT LEFT(email, LOCATE('.', email) - 1) AS first_name 
from order_items oi
inner join orders o 
using (order_id)
inner join customers c
using (customer_id)
group by customer_id;

-- 21)How would you group the customer_service_cases table by case_type and calculate the number of cases per type?

select * from customer_service_cases;
select count(*) as number_of_cases, case_type from customer_service_cases
group by case_type
order by number_of_cases desc;

-- 22)How would you use GROUP BY to find the average order value for each customer in the orders table?

select * from orders;
select * from customers;
update orders set customer_id = 1 where customer_id = 2;
update orders set customer_id = 4 where customer_id = 3;
update orders set customer_id = 5 where customer_id = 4;
update orders set customer_id = 7 where customer_id = 8;
update orders set customer_id = 12 where customer_id = 13;
update orders set customer_id = 24 where customer_id = 25;
select c.customer_id, substring_index(c.email, '.', 1) as first_name, avg(o.total_amount) as AOV
from orders o
inner join customers c
using (customer_id)
group by c.customer_id
order by AOV desc;

-- 23)How can you use GROUP BY with HAVING to filter out customers who have placed less than 4 orders in the order_items table?

select * from orders;
select * from customers;
select * from order_items;
select c.customer_id, substring_index(c.email, '.', 1) as first_name, sum(oi.quantity) as number_of_orders
from customers c
inner join orders o
using (customer_id)
inner join order_items oi
using (order_id)
group by customer_id
having number_of_orders < 4
order by number_of_orders desc;

-- 24)How can you use GROUP BY to count the number of cases in each case_status in the customer_service_cases table?

select * from customer_service_cases;
select case_status, count(*) as number_of_cases from customer_service_cases
group by case_status
order by number_of_cases desc;

-- G)Joins
-- 25)How would you perform an inner join between the orders and order_items tables to get details of all products in an order?

select * from orders 
inner join order_items 
using (order_id);

-- 26)How can you join the products table with the product_recommendations table to get the list of recommended products for a given product?

update product_recommendations set recommended_product_id = 2 where recommended_product_id = 3;
select * from products;
select * from product_recommendations;
SELECT 
    p.product_id AS main_product_id, 
    p.product_name AS main_product_name, 
    rp.recommendation_id, 
    rp.recommended_product_id, 
    rp.recommendation_type, 
    rp.resulted_in_purchase,
    r.product_name AS recommended_product_name
FROM products p
INNER JOIN product_recommendations rp 
    ON p.product_id = rp.source_product_id
INNER JOIN products r 
    ON rp.recommended_product_id = r.product_id;

-- 27)How would you use a left join to get a list of all customers and their corresponding service cases from the customers and customer_service_cases tables?

select * from customers;
select * from customer_service_cases;
select c.customer_id, c.age, c.gender, substring_index(c.email, '.', 1) as first_name, cs.case_type, cs.case_status
from customers c
left join customer_service_cases cs
using (customer_id)
order by c.customer_id;

-- 28)How would you join the orders and products tables to find out which products were bought in the most recent orders?

select * from orders;
select * from order_items;
select * from products;
select p.product_id,p.product_name, o.order_done_at as recent_orders
from products p 
inner join order_items oi
using (product_id)
inner join orders o
using (order_id)
order by recent_orders desc
limit 5;

-- 29)How would you use a self-join in the product_recommendations table to find all pairs of products that were recommended together?

select * from product_recommendations;
select * from products;
select p.product_name as main_product, r.product_name as recommendated_product
from products p
inner join product_recommendations pr
on pr.source_product_id = p.product_id
inner join products r
on pr.recommended_product_id = r.product_id;

-- H)DATE Functions
-- 30)How would you use the DATE_ADD() function to calculate the calculated_delivery_date for each order in the orders table, assuming the delivery lead time is 7 days from the order_done_at?

select * from orders;
select order_id, order_done_at, date_add(order_done_at, interval 7 day) as calculated_delivery_date
from orders;

-- 31)Write a query using the DATEDIFF() function to find the number of days between the order_done_at and the actual_delivery_date in the orders table for all orders.

select order_done_at, actual_delivery_date, datediff(actual_delivery_date, order_done_at) as days_between from orders;

-- 32)How would you use the Day() function to get the total number of orders placed by customers in each day from the orders table?

select * from orders;
select count(*) as total_order, day(order_done_at) as Day_of_month
from orders
group by Day_of_month
order by total_order;

-- I)AND/OR
-- 33)Write a query that retrieves all customer_service_cases where the case_type is 'Delivery' and the case_status is 'Open'.

select * from customer_service_cases 
where case_type = 'Delivery' and case_status = 'open';

-- 34)Write a query to find all products in the products table that are either in the 'Electronics' category or have a price greater than 400.

select * from products
where category = 'Electronics' or price > 400
order by price desc;

-- 35)How would you write a query to find all shopping_carts where the is_active is TRUE and the customer_id is 10?

select * from shopping_carts
where is_active = True and customer_id = 10;

-- J)IFNULL
-- 36)How would you use the IFNULL() function to replace NULL values in the actual_delivery_date column of the orders table with 'Date Not Provided'?

select *, ifnull(actual_delivery_date,'Date Not Provided') as actual_delivery_date_updated from orders;

-- 37)Write a query that uses the COALESCE() function to replace NULL values in the resolution_code of the customer_service_cases with 'code not provided' permanently.

select * from customer_service_cases;
update customer_service_cases
set resolution_code = coalesce(resolution_code, 'code not provided');

-- 38)How can you use the IFNULL() function to display 'N/A' for actual_delivery_date column in the orders table if there is null values?

select * from orders;
select 
	order_id, actual_delivery_date, 
	ifnull(actual_delivery_date, 'N/A') as updated_actual_delivery_date, 
	isnull(actual_delivery_date) Is_null
from orders;


-- K)Simple Queries (Basic Insights)
-- 39)How many customers are there in the system?

select count(*) as total_customers from customers;

-- 40)How many products are listed in the database?

select * from products;
select count(*) as total_products from products;

-- 41)How many shopping carts are active?

select * from shopping_carts;
select count(cart_id) as total_active_carts from shopping_carts
where is_active = True;

-- 42)How many orders have been completed?

select * from orders;
select count(order_id) as total_completed_orders
from orders
where order_status = 'Delivered';

-- 43)Which are the top 5 most purchased products by total quantity?

select * from products;
select * from order_items;
update order_items set product_id = 9 where product_id = 10;
select p.product_name, sum(oi.quantity) as total_quantity_sold
from products p
inner join order_items oi
using (product_id)
group by product_name
order by total_quantity_sold desc
limit 5;

-- 44)How many product reviews have a 5-star rating?

select * from product_reviews;
select count(*) as total_5_stat_rating from product_reviews
where rating = 5;

-- 45)How many wishlist items does each customer have?

select * from wishlists;
select * from customers;
update wishlists set customer_id = 21 where customer_id = 20;
select substring_index(c.email, '.', 1) as first_name,count(w.wishlist_id) as total_wishlist_by_customer
from customers c
inner join wishlists w
using (customer_id)
group by w.customer_id
order by total_wishlist_by_customer desc;

-- 46)How many products are there in a customer's cart?

select * from cart_items;
select count(distinct product_id) total_distinct_products, sum(quantity) as total_all_products from cart_items;

-- 47)How many wishlist items exist for a specific product?

select * from wishlist_items;
select * from products;
select 
	p.product_name,
	count(*) as wishlist_specific_product 
from wishlist_items w
inner join products p
using (product_id)
group by p.product_id, p.product_name
order by wishlist_specific_product desc;

-- 48)How many customer service cases have been opened 1 year earlier?

select * from customer_service_cases;
select count(*) as total_cases_opened from customer_service_cases
where date(opened_date) < curdate() - interval 1 year;

-- L)Subqueries
-- 49)How would you use a subquery to find the customer_id of customers who have placed more than 1 orders?

select * from order_items;
select * from orders;
select * from customers;
select
	c.customer_id, substring_index(c.email, '.', 1) as first_name
from customers c
where customer_id in (
select o.customer_id
from orders o
group by o.customer_id
having count(o.order_id) > 1
)
order by customer_id;

-- 50)How would you use a subquery to find the product with top 5 highest number of sales from the order_items table?

select * from order_items;
select * from products;
select p.product_id, p.product_name, p.brand, p.price
from products p
join(
select product_id
from order_items
group by product_id
order by sum(quantity) desc
limit 5
) top_orders on p.product_id = top_orders.product_id;

-- 51)How can you use a subquery to find the order_id of order_items that include a specific product(Nike Air Max 270) in the product table?

select * from orders;
select * from order_items;
select * from products;
select order_id
from order_items
where product_id = (
select product_id 
from products
where product_name = 'Nike Air Max 270'
);

-- 52)How would you use a subquery to calculate the total value of orders for top 5 customers in the orders table?

select * from orders;
select * from customers;
select customer_id, sum(total_amount) as total_value_orders from orders
group by customer_id
order by total_value_orders desc;
select 
	concat(substring_index(email, '.', 1), ' ',substring_index(substring_index(email, '@', 1),'.',-1)) as full_name,
    total_order_value
from customers
join(
select customer_id, sum(total_amount) as total_order_value from orders
group by customer_id
order by total_order_value desc
) top_5_TOV on customers.customer_id = top_5_TOV.customer_id
limit 5;
-- adding full_name permanently in customers table
alter table customers 
add full_name varchar(200);

update customers
set full_name = concat(substring_index(email, '.', 1), ' ',substring_index(substring_index(email, '@', 1),'.',-1));

-- 53)How would you use a correlated subquery to find customers who have a satisfaction rating of 4 or higher for their service cases in the customer_service_cases table?

select * from customers;
select * from customer_service_cases;
select customer_id, full_name
from customers
where customer_id in (
select customer_id
from customer_service_cases
where satisfaction_rating > 4
)
order by customer_id;

SELECT c.customer_id, c.full_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM customer_service_cases cs
    WHERE cs.customer_id = c.customer_id
    AND cs.satisfaction_rating > 4
)
ORDER BY c.customer_id;


-- M)CASE
-- 54)How would you use a CASE statement in the orders table to categorize orders as 'Late_delivery', 'OnTime_delivery' and Early_delivery  based on the order_done_at and actual_delivery_date?

select 
	*,datediff(actual_delivery_date, order_done_at) as diff,
    case
		when actual_delivery_date is null then null
		when datediff(actual_delivery_date, order_done_at) <=1 then 'Early_delivery'
        when datediff(actual_delivery_date, order_done_at) between 2 and 3  then 'OnTime_delivery'
        else 'Late_delivery'
	end as Delivery_Catogories
from orders;

-- 55)Write a query using CASE to calculate the discounted_price for each product in the order_items table based on whether the product is on sale.

describe order_items;
alter table order_items change column gift_wrapping on_sale tinyint;
select * from order_items;
select 
	*,
	case
		when on_sale = 1 then (unit_price - discount_amount)
        else unit_price
	end as discounted_price_on_sale
from order_items;

-- 56)How can you use CASE to classify customers in the customers table as 'Prime' or 'Regular' based on their is_prime_member status?

select * from customers;
select
	*,
    case
		when is_prime_member = 1 then 'Prime Member'
        when is_prime_member = 0 then 'Regular Member'
	end as member_categories
from customers;

-- 57)Write a query using CASE to assign each product in the products table a status of 'Large Stock', 'Medium Stock' and 'Low Stock' based on the quantity_in_stock column.

select * from products;
select 
	*,
    case 
		when stock_quantity between 1 and 80 then 'Low Stock'
        when stock_quantity between 81 and 150 then 'Medium Stock'
        when stock_quantity > 150 then 'Large Stock'
	end as stock_categories
from products;

-- 58)How would you use a CASE statement in the product_reviews table to show 'Verified' or 'Unverified' for each review based on the verified_purchase column?

select 
	*,
    case
		when verified_purchase = 1 then 'Verified'
        else 'Unverified'
	end as verification_status
from product_reviews;

-- N)View-Based Questions
-- 59)How can you create a view to display a customer's complete information, including order details?

select * from customers;
select * from orders;
drop view customer_order_Detail;

create view customer_order_detail as
select * 
from customers c
inner join orders o
using (customer_id);

describe customers;
update customers set phone = '321-456-7890' where customer_id = 1;

select * from customer_order_detail;

-- 60)How can you create a view that shows total sales, total quantity sold, and the number of orders per product?

select * from products;
select * from order_items;
select * from orders;

create view product_sales_summary as
select 
	p.product_id, p.product_name, 
	sum(o.total_amount) as total_sales, sum(oi.quantity) as total_quantity_sold, 
    count(*) as number_of_orders
from products p
inner join order_items oi
using (product_id)
inner join orders o
using (order_id)
group by product_id, product_name
order by total_sales desc;

select * from products;
select * from order_items;
select * from orders;
select * from product_sales_summary;

-- 61)How can you create a view to display customer service cases status and case type along with customer name and phone number?

create view case_customer_info as
select c.full_name, c.phone, csc.case_status, csc.case_type
from customers c inner join customer_service_cases csc
using (customer_id);
select * from case_customer_info;

-- 62)How can you create a view to show all products added to a wishlist, including their priority and notes?

select * from wishlist_items;
select * from products;
select * from product_wishlist_info;
create view product_wishlist_info as
select 
	p.product_id, p.product_name,
    w.priority, w.notes
from products p
left join wishlist_items w
using (product_id);
select * from product_wishlist_info;

-- 63)How can you create a view that summarizes each customer’s orders with total amounts spent?

select * from customers;
select * from orders;

create view customer_order_summary as
select 
	c.customer_id, c.full_name, c.location_state,
    sum(o.total_amount) as total_amount_spend, count(*) as total_number_of_orders
from customers c inner join orders o
using (customer_id)
group by customer_id
order by total_amount_spend desc;

select * from customer_order_summary;


-- O)Common Table Expressions (CTEs)
-- 64)How would you use a CTE to calculate the total number of cases per case type in the customer_service_cases table?

select * from customer_service_cases;
with cte as (
select case_type, count(*) as totalCase_by_caseType
from customer_service_cases
group by case_type
)
select case_type, totalCase_by_caseType
from cte
order by totalCase_by_caseType desc;

-- 65)How can you implement a recursive CTE to list all recommended products for a given product based on the product_recommendations table?

select * from product_recommendations;
select * from products;
-- normal cte
with cte as (
select p.product_id as source_product, p.product_name, pr.recommended_product_id, r.product_name as recommended_product
from products p
inner join product_recommendations pr 
on p.product_id = pr.source_product_id
inner join products r 
on r.product_id = pr.recommended_product_id
)
select * from cte;

WITH RECURSIVE product_recommendations_path AS (
    -- Base case: Get all products and their direct recommendations
    SELECT 
        p.product_id AS source_product_id,
        p.product_name AS source_product,
        pr.recommended_product_id,
        r.product_name AS recommended_product,
        1 AS recommendation_level,
        CAST(CONCAT('/', p.product_id, '/', pr.recommended_product_id, '/') AS CHAR(5000)) AS path,
        FALSE AS is_cycle
    FROM 
        products p
    JOIN 
        product_recommendations pr ON p.product_id = pr.source_product_id
    JOIN 
        products r ON r.product_id = pr.recommended_product_id
    
    UNION ALL
    
    -- Recursive part: Find recommendations of recommendations
    SELECT 
        prp.source_product_id,  -- Keep original source
        prp.source_product,     -- Keep original product name
        pr.recommended_product_id,
        r.product_name AS recommended_product,
        prp.recommendation_level + 1,
        CAST(CONCAT(prp.path, pr.recommended_product_id, '/') AS CHAR(5000)),
        LOCATE(CONCAT('/', pr.recommended_product_id, '/'), prp.path) > 0 AS is_cycle
    FROM 
        product_recommendations_path prp
    JOIN 
        product_recommendations pr ON prp.recommended_product_id = pr.source_product_id
    JOIN 
        products r ON r.product_id = pr.recommended_product_id
    WHERE 
        -- Prevent cycles and limit recursion depth
        LOCATE(CONCAT('/', pr.recommended_product_id, '/'), prp.path) = 0
        AND prp.recommendation_level < 10  -- Safety limit
)
SELECT 
    source_product_id,
    source_product,
    recommended_product_id,
    recommended_product,
    recommendation_level,
    path AS recommendation_path
FROM 
    product_recommendations_path
ORDER BY 
    source_product_id, 
    recommendation_level, 
    recommended_product_id;

-- 66)How would you use a CTE to calculate the total revenue for each product sold by joining the order_items and products tables?

select * from products;
select * from order_items;
with total_revenue_by_product as (
select p.product_id, p.product_name, sum(p.price * oi.quantity) as total_revenue
from products p inner join order_items oi
using (product_id)
group by p.product_id, p.product_name
)
select * from total_revenue_by_product
order by total_revenue desc;

-- 67)How would you implement a CTE to get the most recent order for each customer in the orders table?

select * from orders;
select * from customers;
with recent_orders_by_customers as(
select c.customer_id, c.full_name, o.order_done_at,
	row_number() over(partition by c.customer_id order by o.order_done_at desc) as row_num
from customers c inner join orders o
using (customer_id)
)
select customer_id, full_name, order_done_at from recent_orders_by_customers
where row_num = 1
order by order_done_at desc;

-- 68)How would you use a CTE to find the average satisfaction rating per customer for all their service cases in the customer_service_cases table?

select * from customer_service_cases;
select * from customers;
with cte as (
select c.customer_id, c.full_name, avg(csc.satisfaction_rating)
from customers c inner join customer_service_cases csc
using (customer_id)
group by c.customer_id, c.full_name
)
select * from cte;

-- P)Constraints
-- 69)How would you enforce referential integrity between orders and customers using a foreign key constraint?

select * from orders;
select * from customers;
select 
	constraint_name,
    TABLE_NAME, 
    COLUMN_NAME, 
    REFERENCED_TABLE_NAME, 
    REFERENCED_COLUMN_NAME
from information_schema.key_column_usage
where table_name = 'orders'
and column_name = 'customer_id';

alter table orders drop foreign key orders_ibfk_1;
alter table orders add constraint orders_ibfk_1
foreign key (customer_id)
references customers (customer_id)
on delete cascade
on update cascade;

-- 70)How can you use a CHECK constraint to ensure that the satisfaction_rating in the customer_service_cases table is between 1 and 5?

show create table customer_service_cases;
-- INSERT INTO customer_service_cases (customer_id,satisfaction_rating)
-- VALUES (2,6); -- violated

-- 71)How can you enforce a UNIQUE constraint to ensure that a customer can leave only one review per product in the product_reviews table?

select * from product_reviews;
alter table product_reviews add constraint uni_review
unique (customer_id, product_id);

-- INSERT INTO product_reviews (customer_id, product_id, review_text,rating)
-- VALUES (1, 5, 'Great product!',4); -- testing

-- Q)Indexing
-- 72)What type of index would you create on the registration_date field in the customers table to speed up queries on recent registration?

create index idx_registration on customers (registration_date);

-- 73)How would you implement a composite index on customer_id and recommendation_id in the product_recommendations table to optimize the retrieval of recommendation details?

select * from product_recommendations;
create index idx_customer_recommendation on product_recommendations ( customer_id, recommendation_id);
show create table product_recommendations;

-- 74)How would you create a full-text index on the notes field in the customer_service_cases table to enable better searching of customer service case notes?

select * from customer_service_cases;
-- drop index idx_notes on customer_service_cases;-- 
show table status like 'customer_service_cases';
create fulltext index idx_notes on customer_service_cases (notes);

-- R)Intermediate Queries (Behavioral Insights)
-- 75)How many reviews does each product have, and what is the average rating?

select * from product_reviews;
select * from products;
select p.product_id, p.product_name, count(r.review_id) as total_reviews, round(avg(r.rating),2) as avg_rating
from products p left join product_reviews r 
using (product_id)
group by p.product_id, p.product_name
order by avg_rating desc, total_reviews desc;

-- 76)What is the average time spent on shopping carts (from creation to last update)?

select * from shopping_carts;
select sec_to_time(avg(timestampdiff(second,created_at,last_updated))) as avg_time_spend
from shopping_carts;

-- 77)What is the total value of items in the orders table for each customer?

select * from orders;
select customer_id, sum(total_amount) as total_value 
from orders
group by customer_id
order by total_value desc;

-- 78)What are the most common customer service case types?

select * from customer_service_cases;
select case_type, count(*) as case_count 
from customer_service_cases
group by case_type
order by case_count desc
limit 1;

 SELECT MAX(case_count) most_common_case
    FROM (
        SELECT COUNT(*) AS case_count
        FROM customer_service_cases
        GROUP BY case_type
    ) AS subquery;
    
SELECT case_type, COUNT(*) AS case_count
FROM customer_service_cases
GROUP BY case_type
HAVING COUNT(*) = (
    SELECT MAX(case_count)
    FROM (
        SELECT COUNT(*) AS case_count
        FROM customer_service_cases
        GROUP BY case_type
    ) AS subquery
);

-- 79)What is the average order value for each customer segment?

select * from orders;
select customer_id, avg(total_amount) as AOV
from orders
group by customer_id 
order by AOV desc;

SELECT 
    c.customer_id, 
    CASE
        WHEN AVG(o.total_amount) > 200 THEN 'High-Value'
        WHEN AVG(o.total_amount) BETWEEN 100 AND 200 THEN 'Mid-Value'
        ELSE 'Low-Value'
    END AS customer_segment,
    AVG(o.total_amount) AS avg_order_value
FROM customers c
JOIN orders o 
ON c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY avg_order_value DESC;

-- 80)How many carts have saved items for later?

select * from cart_items;
select is_saved_for_later, count(*) as total_items
from cart_items
group by is_saved_for_later
order by total_items desc;

SELECT 
    COUNT(DISTINCT cart_id) AS carts_with_saved_items
FROM cart_items
WHERE is_saved_for_later = 1;

-- 81)Who are the top 5 products with the highest number of total reviews?

select product_id, product_name, brand, total_reviews
from products
order by total_reviews desc
limit 5;

-- 82)What is the average quantity of products in the cart for each product?

select * from cart_items;
select * from products;

select p.product_id, p.product_name,
	round(avg(ci.quantity),2) as avg_quantity
from products p
left join cart_items ci
using (product_id)
group by p.product_id, p.product_name
order by avg_quantity desc;

-- 83)What are the most common sources in browsing_history table?

select * from browsing_history;
select source, count(distinct browsing_id) as total_count
from browsing_history
group by source
order by total_count desc
limit 5;

-- 84)How many active carts have not been updated for more than 7 days?

select * from shopping_carts;
select count(*) as active_cart
from shopping_carts
where is_active = 1
and datediff(now(),last_updated) > 7; -- it will return the number of active carts that have been inactive for more than 7 days.

select datediff(now(),last_updated)
from shopping_carts
where is_active = 1; 


-- Feature	        Stored Procedure	                            Function
-- Return Value 	Can return 0, 1, or multiple values	        Must return exactly one value
-- Usage in SQL	 Called with CALL, can't be used in SELECT	Can be used in SELECT statements
-- Parameters	  Can have IN, OUT, INOUT parameters	        Only IN parameters (no OUT/INOUT)
-- Transaction	     Can contain transactions	                Cannot contain transactions
-- Error Handling	Supports comprehensive error handling	Limited error handling
-- DML Operations	Can perform INSERT, UPDATE, DELETE	    Typically used for calculations

-- S)Stored Procedure-Based Questions
-- 85)How can you create a stored procedure to retrieve all orders placed by a specific customer?

delimiter $
create procedure readOrders_byCustomer (in c_id int)
begin
	select * from orders
    where customer_id = c_id;
end $
delimiter ;

call readOrders_byCustomer(1);

-- 86)How can you create a stored procedure to add a product to a customer’s cart items?

select * from cart_items;
delimiter $
create procedure add_product_inCart (
in p_cart_id int,
in p_product_id int,
in p_quantity int,
in p_is_saved_for_later tinyint
)
begin
	insert into cart_items(cart_id, product_id, quantity, is_saved_for_later) 
    values(p_cart_id, p_product_id, p_quantity, p_is_saved_for_later);
end $
delimiter ;

CALL add_product_inCart(2, 3, 4, 1);

DELIMITER $$

CREATE PROCEDURE add_product_inCart_advanced (
    IN p_cart_id INT,
    IN p_product_id INT,
    IN p_quantity INT,
    IN p_is_saved_for_later TINYINT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        -- Rollback if any error occurs
        ROLLBACK;
        SELECT 'Error occurred while adding product to cart';
    END;
    
    START TRANSACTION;
    
    INSERT INTO cart_items (cart_id, product_id, quantity, is_saved_for_later)
    VALUES (p_cart_id, p_product_id, p_quantity, p_is_saved_for_later);
    
    COMMIT;
    
    SELECT 'Product added to cart successfully';
END $$

DELIMITER ;

call add_product_inCart_advanced(3, 2, 5, 1);

-- 87)How can you create a stored procedure to place an order in order_items table and update stock quantities in the products table?

select * from products;
select * from order_items;
-- drop procedure process_order_item;
DELIMITER $$

CREATE PROCEDURE process_order_item(
	IN p_order_item_id INT,
    IN p_order_id INT,
    IN p_product_id INT,
    IN p_quantity INT,
    IN p_unit_price DECIMAL(10,2),
    IN p_discount_amount DECIMAL(10,2),
    IN p_tax_amount DECIMAL(10,2),
    IN p_shipping_cost DECIMAL(10,2),
    IN p_on_sale TINYINT,
    OUT p_result_message VARCHAR(255)
)
BEGIN
    DECLARE current_stock INT DEFAULT NULL;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        ROLLBACK;
        SET p_result_message = 'Error occurred - transaction rolled back';
    END;
    
    -- Initialize result message
    SET p_result_message = 'Unknown error occurred';
    
    -- Check product exists and get current stock
    SELECT stock_quantity INTO current_stock 
    FROM products 
    WHERE product_id = p_product_id;
    
    IF current_stock IS NULL THEN
        SET p_result_message = 'Error: Product not found';
    ELSEIF current_stock < p_quantity THEN
        SET p_result_message = CONCAT('Error: Insufficient stock. Available: ', current_stock);
    ELSE
        START TRANSACTION;
        
        -- Insert into order_items
        INSERT INTO order_items (
            order_item_id, order_id, product_id, quantity, 
            unit_price, discount_amount, 
            tax_amount, shipping_cost, on_sale
        ) VALUES (
			p_order_item_id,
            p_order_id, p_product_id, p_quantity, 
            p_unit_price, p_discount_amount, 
            p_tax_amount, p_shipping_cost, p_on_sale
        );
        
        -- Update stock in products
        UPDATE products 
        SET stock_quantity = stock_quantity - p_quantity
        WHERE product_id = p_product_id;
        
        COMMIT;
        SET p_result_message = 'Order item processed successfully';
    END IF;
END $$

DELIMITER ;

CALL process_order_item(
26,
    19,     -- order_id
    28,      -- product_id
    5,      -- quantity
    49.99,  -- unit_price
    5.00,   -- discount_amount
    2.00,   -- tax_amount
    10.00,  -- shipping_cost
    0,      -- on_sale
    @result
);
SELECT @result;

-- 89) How can you create a stored procedure to delete a customer record along with all associated orders and reviews?

select * from customers;
select * from orders;
select * from product_reviews;
delimiter $
create procedure delete_customer(in p_id int)
begin
	delete from customers
    where customer_id = p_id; -- related records will be deleted due to on delete cascase
end $
delimiter ;

SELECT 
    CONSTRAINT_NAME, 
    TABLE_NAME, 
    COLUMN_NAME, 
    REFERENCED_TABLE_NAME, 
    REFERENCED_COLUMN_NAME 
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_NAME = 'wishlists';

ALTER TABLE wishlists
DROP FOREIGN KEY wishlists_ibfk_1;

alter table wishlists
add constraint wishlists_ibfk_1
foreign key (customer_id)
references customers (customer_id)
on delete cascade;

call delete_customer (24);

-- 89)How can you create a stored procedure to retrieve the top N most popular products based on sales volume?

select * from products;
select * from order_items;

delimiter $
create procedure N_popular_products (in p_N_top int)
begin
	select p.product_id, p.product_name, sum(oi.quantity) as total_quantity
    from products p inner join order_items oi
    using (product_id)
    group by p.product_id, p.product_name
    order by total_quantity desc
    limit p_N_top;
end $
delimiter ;

call N_popular_products(8);


-- T)Function-Based Questions
-- 90)How can you create a function to calculate the total amount of an order for particular product?

select * from order_items;
DELIMITER $$

CREATE FUNCTION CalculateProductTotalAmountWithName(f_product_id INT)
RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
    DECLARE total_amount DECIMAL(10,2);
    DECLARE product_name VARCHAR(255);
    DECLARE result VARCHAR(255);
    
    SELECT 
        p.product_name,
        SUM((oi.quantity * oi.unit_price) - oi.discount_amount + oi.tax_amount + oi.shipping_cost) 
    INTO product_name, total_amount
    FROM products p
    LEFT JOIN order_items oi ON p.product_id = oi.product_id
    WHERE p.product_id = f_product_id
    GROUP BY p.product_id, p.product_name;
    
    SET result = CONCAT(product_name, ' - Total Amount: $', IFNULL(total_amount, 0.00));
    RETURN result;
END $$
DELIMITER ;

select calculateProductTotalAmountWithName(2);

-- 91)How can you create a function to calculate the average rating for an order from product_reviews?

select * from product_reviews;
delimiter $
create function CalculateAvgRating(f_order_id int)
returns decimal(5,1)
deterministic
begin
	declare avg_rating decimal(5,1);
    
    select avg(rating) into avg_rating
    from product_reviews
    where order_id = f_order_id;
    
    return avg_rating;
end $
delimiter ;

select * from product_reviews;
select CalculateAvgRating(4);

-- 92)How can you create a function to check if a product is in high_stock, medium_stock or low_stock based on its quantity?

select * from products;
delimiter $
create function CalculateStock(f_product_id int, f_product_name varchar(255))
returns varchar(255)
deterministic
begin
    declare stock_value int;
    declare stock_category varchar(255);
    
    select stock_quantity into stock_value
    from products
    where (product_id is not null and product_id = f_product_id) 
    or (product_name is not null and product_name = f_product_name);
    
    if stock_value between 1 and 100 then 
		set stock_category = 'low_stock';
	elseif stock_value between 101 and 140 then
		set stock_category = 'medium_stock';
	else 
		set stock_category = 'high_stock';
	end if;
    
    return concat(stock_category , ' - ', stock_value);
end $
delimiter ;

select * from products;
select CalculateStock(2, null) as Calculated_Stock;
select CalculateStock(null,'Dyson V11 Torque Drive Vacuum' ) as Calculated_Stock;
select CalculateStock(15,'Oculus Quest 2' ) as Calculated_Stock;

-- 99) How can you create a function to calculate the total sales for a specific product category?

select * from products;
select * from order_items;

delimiter $
create function CalculateSalesByCategory(f_category varchar(255))
returns decimal(10,2)
deterministic
begin
	declare total_sales decimal(10,2);
    
    select ifnull(sum(oi.quantity * oi.unit_price), 0.00) into total_sales
    from order_items oi inner join products p 
    using (product_id)
    where p.category = f_category;
    
    return total_sales;
end $
delimiter ;

select * from products;
select * from order_items;
select CalculateSalesByCategory('Footwear');

-- 94)How can you create a function to calculate a customer’s lifetime value (CLV) based on their order history?

-- DROP FUNCTION IF EXISTS CalculateCLV;

select * from orders;
delimiter $
create function CalculateCLV(f_customer_id int)
returns decimal(10,2)
deterministic
begin
	declare clv decimal(10,2);
    
    select ifnull(sum(total_amount), 0.00) into clv
    from orders
    where customer_id = f_customer_id;
    
    return clv;
end $
delimiter ;

select * from orders;
select CalculateCLV(1);

-- U)Window Function-Based Questions
-- 95)How can you rank customers based on their total spending using a window function?

select * from customers;
select * from orders;

select c.customer_id, c.full_name, sum(o.total_amount) as total_spending,
	dense_rank() over (order by sum(o.total_amount) desc) as customer_rank
from customers c
inner join orders o
using (customer_id)
group by c.customer_id, c.full_name
order by total_spending desc;

-- 96)How can you find the top N most purchased products in each category using window functions?

select * from products;
select * from order_items;

select p.product_id, p.product_name, p.category,
	sum(oi.quantity) as total_purchased,
    rank() over (partition by p.category order by sum(oi.quantity) desc) as product_rank
    from products p inner join order_items oi
    using (product_id)
    group by p.product_id, p.product_name, p.category
    order by p.category, product_rank;
    
-- 97)How can you calculate the cumulative total spending of a customer over time using window functions?

select * from orders;
SELECT 
    c.customer_id,
    c.full_name,
    o.order_id,
    o.order_done_at,
    o.total_amount,
    SUM(o.total_amount) OVER (PARTITION BY c.customer_id ORDER BY o.order_done_at) AS cumulative_spending
FROM customers c
INNER JOIN orders o USING (customer_id)
ORDER BY c.customer_id, o.order_done_at;

-- 98)How can you calculate a 7-days moving average of total_amount in orders table using window functions?

select * from orders;
SELECT 
    order_id,
    order_done_at,
    total_amount,
    AVG(total_amount) OVER (
        ORDER BY order_done_at
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS moving_avg_7_days
FROM orders
ORDER BY order_done_at;

-- 99)How can you find the percentage of total sales contributed by each customer using window functions?

select * from orders;
select distinct customer_id, sum(total_amount) over() as whole_total,
	sum(total_amount) over(partition by customer_id) as each_total,
    (sum(total_amount) over(partition by customer_id)/ sum(total_amount) over()) * 100 as each_contribution
from orders
order by each_contribution desc;


-- V)Behavior and Interaction Insights
-- 100)Which customers have more than 3 items in their shopping cart?

select * from customers;
select * from shopping_carts;
select * from cart_items;

select c.customer_id, c.full_name, sum(ci.quantity) as number_of_items
from customers c
inner join shopping_carts s
using (customer_id)
inner join cart_items ci
using (cart_id)
group by c.customer_id
having sum(ci.quantity) > 3
order by number_of_items desc;

-- 101)Which products have been purchased the most in the last 50 days?

select * from products;
select * from order_items;
select * from orders;
select curdate() - interval 50 day;

select p.product_id, p.product_name, sum(oi.quantity) as number_of_items
from products p
inner join order_items oi
using (product_id)
inner join orders o 
using (order_id)
WHERE o.order_done_at > (CURDATE() - INTERVAL 50 DAY)
group by p.product_id, p.product_name
order by number_of_items desc
limit 5;

-- 102)What are the top 5 products with the most wishlist additions?

select * from products;
select * from wishlist_items;

select p.product_id, p.product_name, sum(w.desired_quantity) as total_quantity
from products p inner join wishlist_items w
using (product_id)
group by p.product_id, p.product_name
order by total_quantity desc
limit 5;

-- 103)Which products have been viewed but not purchased?

select * from products;
select * from order_items;
select * from browsing_history;

-- method 1 
select p.product_id, p.product_name
from products p 
inner join browsing_history b
on p.product_id = b.product_id
left join order_items o
on p.product_id = o.product_id
where o.order_item_id is null;

-- method 2
select p.product_id, p.product_name
from products p
where exists(
select 1 from browsing_history b
where b.product_id = p.product_id
)
and not exists(
select 1 from order_items o
where o.product_id = p.product_id
);

-- 104)How many customers viewed a product from a recommendation but did not click it?

select * from browsing_history;
select * from product_recommendations;
select * from customers;
select count(*) as customers_from_recommendation from browsing_history b
inner join product_recommendations p 
on b.product_id = p.recommended_product_id
where b.source = 'Recommendation'
	and p.was_clicked = 0;

-- 105)What are the most common resolution codes for customer service cases?

select * from customer_service_cases;
select resolution_code, count(*) as frequency  from customer_service_cases
WHERE resolution_code IS NOT NULL
GROUP BY resolution_code
ORDER BY frequency DESC;

-- 106)How many product views happened per session?

select * from browsing_history;
select count(distinct product_id) as views_per_session from browsing_history
group by session_id
order by views_per_session desc;

-- 107)What is the average purchase frequency of customers in the last 8 weeks?

select * from order_items;
select * from orders;
select avg(purchase_freq) as avg_freq from 
(select customer_id, count(customer_id) as purchase_freq
from orders
where order_done_at >= date_sub(curdate(), interval 8 week)
group by customer_id) as customer_orders;


select date_sub(curdate(), interval 8 week);

-- 108)What is the average session duration per device type?

select * from browsing_sessions;

select
	device_type, avg(timestampdiff(minute, session_start, session_end)) as avg_session_min
from browsing_sessions
group by device_type;

-- 109)Which 10 customers have spent the most on orders?

select * from customers;
select * from orders;

select c.customer_id, c.full_name, o.total_amount
from customers c
inner join orders o
on c.customer_id = o.customer_id
order by o.total_amount desc
limit 10;

-- 110)What are the top 10 products with the most customer service cases?

select * from customer_service_cases;
select * from products;

select p.product_id, p.product_name, c.case_type, count(*) as total_count
from products p 
inner join customer_service_cases c 
on p.product_id = c.product_id
group by p.product_id, p.product_name, c.case_type
order by total_count
limit 10;

-- 111)What are the top 3 most common issues faced by customers (based on case type)?

select * from customer_service_cases;

select case_type, count(*) as issue_count
from customer_service_cases
group by case_type
limit 3;

-- 112)How many product recommendations were clicked that led to a purchase?

select * from product_recommendations;

select count(*) as count_of_purchase
from product_recommendations
where was_clicked = true and resulted_in_purchase = true;

-- 113)What is the average product rating for each category?

select category, avg(avg_rating) as rating_avg
from products
group by category
order by rating_avg desc;

-- 114)How many customer service cases were resolved within 24 hours?

select * from customer_service_cases;

select case_type, timestampdiff(hour, opened_date, resolved_date) as hours,
	MOD(TIMESTAMPDIFF(MINUTE, opened_date, resolved_date), 60) AS minutes
from customer_service_cases
where timestampdiff(hour, opened_date, resolved_date) <= 24;

SELECT 
  COUNT(*) AS resolved_within_24_hours
FROM customer_service_cases
WHERE TIMESTAMPDIFF(SECOND, opened_date, resolved_date) <= 86400;

-- 115)What are top 3 most common products viewed for longest period during browsing sessions?

select * from browsing_history;
select * from products;

select p.product_name, b.view_duration_seconds
from products p
inner join browsing_history b 
on p.product_id = b.product_id
order by b.view_duration_seconds desc
limit 3;

-- 116)What is the average time taken to resolve customer service cases by case type?

select * from customer_service_cases;

select case_type, avg(timestampdiff(minute, opened_date, resolved_date)) avg_time_min
from customer_service_cases
group by case_type
order by avg_time_min desc;

-- 117)How many orders have been returned or refunded in the last 16 months?

select * from customer_service_cases;

select count(*) count_orders
from customer_service_cases
where (case_type = "Returns" or case_type = "Payment") and opened_date >= curdate() - interval 16 month;

-- 118)How many cases are still open and escalation?

select * from customer_service_cases;

select count(*) as count
from customer_service_cases
where case_status in ('Open', 'Escalated');

-- 119)Which customers have interacted with customer service more than once?

select * from customer_service_cases;

select c.customer_id, c.full_name, count(csc.case_id) as case_count
from customers c 
inner join customer_service_cases csc
on c.customer_id = csc.customer_id
group by c.customer_id, c.full_name
having count(csc.case_id) > 1;

-- 120)What is the most frequent resolution method for cases marked as "Escalated"?

select * from customer_service_cases;

select case_status, resolution_code
from customer_service_cases
where case_status = 'Escalated';

SELECT 
  resolution_code, 
  COUNT(*) AS resolution_count
FROM customer_service_cases
WHERE case_status = 'Escalated'
GROUP BY resolution_code
ORDER BY resolution_count DESC
LIMIT 1;

-- 121)How many cases were initiated via "Delivery" inquiries versus "Payment" inquiries?

select * from customer_service_cases;

select case_type, count(*) case_count
from customer_service_cases
where case_type in ('Delivery', 'Payment')
group by case_type;

-- 122)How long does it take on average for a customer service case to be marked as resolved?

select * from customer_service_cases;

select sec_to_time(avg(timestampdiff(second, opened_date, resolved_date))) as avg_resolved_duration
from customer_service_cases
where case_status = 'Resolved'
	and resolved_date is not null;

-- W)Trigger-Based Questions
-- 123)How can you create a trigger to log every time an item is added or removed from a shopping cart?

CREATE TABLE cart_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT NOT NULL,
    action VARCHAR(200) NOT NULL,
    log_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    foreign key(cart_id) references shopping_carts(cart_id)
);


delimiter $
create trigger add_cart
after insert
on shopping_carts
for each row
begin
	insert into cart_log(cart_id, action, log_time)
    values (new.cart_id, "added", now());
end $
delimiter ;

select * from shopping_carts;

insert into shopping_carts(cart_id, customer_id)
values (27,2); 

select * from cart_log;

delimiter $
create trigger remove_cart
after delete
on shopping_carts
for each row
begin
	insert into cart_log(cart_id, action, log_time)
    values (old.cart_id, "removed", now());
end $

delimiter ;

delete from shopping_carts
where cart_id = 26;

ALTER TABLE cart_log
DROP FOREIGN KEY cart_log_ibfk_1;

-- 124)How can you create a trigger to automatically update product stock after an order is placed?

select * from products;
select * from order_items;

delimiter $
create trigger update_stock_after_order
after insert 
on order_items
for each row
begin
	update products
    set stock_quantity = stock_quantity - new.quantity
    where product_id = new.product_id;
end $
delimiter ;

insert into order_items(order_id, product_id, quantity, unit_price, discount_amount, tax_amount, shipping_cost)
values (20, 1, 1, 20, 2, 1, 0.5);

-- 125)How can you create a trigger that logs returned products when an order’s status changes to "Returned"?

select * from orders;
select * from order_items;
select * from products;

drop table log_retuned;
drop trigger logs_returned;

create table log_returned(
log_id int auto_increment primary key,
order_id int not null,
product_id int not null,
product_name varchar(200) not null,
action varchar(200)
);

delimiter $
create trigger logs_returned
after update on orders
for each row
begin
	if new.order_status = 'Returned' and old.order_status <> 'Returned' then
    insert into log_returned(order_id, product_id, product_name, action)
    select 
		new.order_id, oi.product_id, p.product_name, 'Product returned'
        from order_items oi
        inner join products p 
        on oi.product_id = p.product_id
        where oi.order_id = new.order_id;
	end if;
end $
delimiter ;

update orders
set order_status = 'Returned'
where order_id = 1;

select * from log_returned;

-- 126)How can you prevent orders with insufficient stock from being processed using a trigger?

select * from order_items;
select * from products;

delimiter $
create trigger process_insufficient_stock
before insert on order_items
for each row
begin
	declare current_stock int;
    
    select stock_quantity into current_stock
    from products
    where product_id = new.product_id;
    
    if current_stock < new.quantity then
		signal sqlstate '45000'
		set message_text = 'Error: Insufficient stock for the selected product.';
	end if;
end $
delimiter ;

insert into order_items(order_id, product_id, quantity, unit_price, discount_amount, tax_amount, shipping_cost)
values (21, 1, 100, 30, 12, 4, 2);

-- X)Combination Questions
-- 127)How can you combine a window function with a stored procedure to rank products by their total sales?

select * from products;
select * from order_items;

alter table order_items add total_amount decimal(10,2);

update order_items
set total_amount = (quantity * unit_price) + tax_amount + shipping_cost - discount_amount;

select p.product_name, o.product_id, o.total_amount,
	rank() over(order by o.total_amount desc) product_sales_rank
from order_items o 
inner join products p 
on o.product_id = p.product_id;

delimiter $
create procedure rank_product_sales()
begin
	select p.product_name, o.product_id, o.total_amount,
		rank() over(order by o.total_amount desc) product_sales_rank
	from order_items o 
	inner join products p 
	on o.product_id = p.product_id;
end $
delimiter ;

call rank_product_sales();

-- 128)How can you use a view to calculate the top 3 products based on avg_rating in each category, and then use this in a stored procedure to generate a report?

select * from products;

drop view top_product;

 create view top_product as
 select * from
	( select 
	 product_id, product_name, category, avg_rating,
		rank() over(partition by category order by avg_rating desc) as category_rank
	 from products
     group by product_id, product_name, category) as product_ranked
 where category_rank <= 3;
 
 select * from top_product;
 
 DELIMITER $$

CREATE PROCEDURE GenerateTopProductReport()
BEGIN
    SELECT 
        category,
        product_name,
        avg_rating,
        category_rank
    FROM top_product
    ORDER BY category, category_rank;
END $$

DELIMITER ;

CALL GenerateTopProductReport();

-- 129)How can you combine a trigger with a window function to automatically rank customers after their spending is updated?

select * from customers;
select * from orders;


select c.customer_id, c.full_name, sum(o.total_amount) as total,
	dense_rank() over(order by sum(o.total_amount) desc) as customer_rank
from customers c 
inner join orders o 
on c.customer_id = o.customer_id
group by c.customer_id
order by total desc;

CREATE TABLE customer_ranks (
    customer_id INT PRIMARY KEY,
    customer_name varchar(255),
    total_spending DECIMAL(10, 2),
    customer_rank INT
);

delimiter $
create trigger auto_rank_customer
after update on orders
for each row
begin
	delete from customer_ranks;
    
    insert into customer_ranks(customer_id, customer_name, total_spending, customer_rank)
    select 
		customer_id, customer_name, total, customer_rank 
	from (
    select c.customer_id, c.full_name as customer_name, sum(o.total_amount) as total,
		dense_rank() over(order by sum(o.total_amount) desc) as customer_rank
	from customers c 
	inner join orders o 
	on c.customer_id = o.customer_id
	group by c.customer_id
	order by total desc		
    ) as ranked_customers;
end $

delimiter ;

update orders
set total_amount = 350
where order_id = 1 and customer_id = 1;

SELECT * FROM customer_ranks ORDER BY customer_rank;

-- 130)How can you create a procedure that generates daily sales reports with product performance metrics?

select * from order_items;
select * from orders;
select * from products;

drop procedure GenerateDailySalesReport;

DELIMITER $$

CREATE PROCEDURE GenerateDailySalesReport()
BEGIN
    SELECT 
        DATE(o.order_done_at) AS sales_date,
        p.product_id,
        p.product_name,
        p.brand,
        sum(oi.quantity) AS total_quantity_sold,
        sum(oi.total_amount) AS total_revenue
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY sales_date, p.product_id, p.product_name, p.brand
    ORDER BY sales_date, total_revenue DESC;
END $$

DELIMITER ;

CALL GenerateDailySalesReport();

-- 131)How can you create a function to calculate the average number of items purchased per order?

select * from order_items;

delimiter $
create function avg_number_of_items_per_order(o_id int)
returns decimal(10,2)
deterministic
begin
	declare result decimal(10,2);
    
    select avg(quantity) into result
    from order_items
    where order_id = o_id;
    
    return result;
end $

delimiter ;

select avg_number_of_items_per_order(2);

-- 132)How can you use a window function to track the order history of each customer and provide insights into their buying patterns?

SELECT 
    o.customer_id, 
    o.order_id, 
    oi.total_amount, 
    oi.quantity,
    o.order_done_at,
    SUM(oi.total_amount) OVER (
        PARTITION BY o.customer_id 
        ORDER BY o.order_id
    ) AS Running_Total_Amount,
    SUM(oi.quantity) OVER (
        PARTITION BY o.customer_id 
        ORDER BY o.order_id
    ) AS Running_Total_Quantity,
    LAG(o.order_done_at) OVER (PARTITION BY o.customer_id ORDER BY o.order_done_at) AS Prev_Order_Date,
    DATEDIFF(o.order_done_at, LAG(o.order_done_at) OVER (PARTITION BY o.customer_id ORDER BY o.order_done_at)) AS Days_Between_Orders
FROM orders o
INNER JOIN order_items oi
USING (order_id);   


-- 133)How can you create a stored procedure to ensure that the stock quantity is always updated accurately when an order is canceled or returned?

select * from orders;
select * from order_items;
select * from products;

select o.order_status, oi.order_id, p.stock_quantity, oi.quantity
from orders o 
inner join order_items oi
using (order_id)
inner join products p
using (product_id);

drop procedure Update_Stock;

delimiter $
create procedure Update_Stock(in o_id int, out s_quantity int)
begin
	update products p 
	inner join order_items oi
	using (product_id)
	inner join orders o
	on o.order_id = oi.order_id
    set p.stock_quantity = p.stock_quantity + oi.quantity 
    where oi.order_id = o_id and o.order_status in ('Cancelled', 'Returned');
    
    select p.stock_quantity into s_quantity
    from products p
    inner join order_items oi
    on p.product_id = oi.product_id
    where oi.order_id = o_id;
	
end $
delimiter ;

call Update_Stock(20, @stock);
select @stock;

-- 134)How can you use a window function to calculate and track the monthly revenue from each customer, ensuring you can identify seasonal trends?

SELECT
    customer_id,
    order_month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (
        PARTITION BY customer_id
        ORDER BY order_month
    ) AS cumulative_revenue
FROM (
    SELECT
        customer_id,
        DATE_FORMAT(order_done_at, '%Y-%m') AS order_month,
        SUM(oi.total_amount) AS monthly_revenue
    FROM orders o
    JOIN order_items oi USING(order_id)
    WHERE o.order_status NOT IN ('cancelled', 'returned')
    GROUP BY customer_id, DATE_FORMAT(order_done_at, '%Y-%m')
) AS monthly_data
ORDER BY customer_id, order_month;




