CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;
CREATE TABLE IF NOT EXISTS shop_owner (owner_id INT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(100) UNIQUE NOT NULL, password VARCHAR(255) NOT NULL);
CREATE TABLE IF NOT EXISTS users (user_id INT AUTO_INCREMENT PRIMARY KEY, email VARCHAR(150) UNIQUE NOT NULL, password VARCHAR(255) NOT NULL, full_name VARCHAR(150), address VARCHAR(255), phone VARCHAR(20), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS categories (category_id INT AUTO_INCREMENT PRIMARY KEY, category_name VARCHAR(100) NOT NULL);
CREATE TABLE IF NOT EXISTS products (product_id INT AUTO_INCREMENT PRIMARY KEY, category_id INT, product_name VARCHAR(200) NOT NULL, description TEXT, price DECIMAL(10,2) NOT NULL, quantity INT DEFAULT 0, image_path VARCHAR(255), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (category_id) REFERENCES categories(category_id));
CREATE TABLE IF NOT EXISTS cart (cart_id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NOT NULL, product_id INT NOT NULL, quantity INT NOT NULL DEFAULT 1, FOREIGN KEY (user_id) REFERENCES users(user_id), FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE);
CREATE TABLE IF NOT EXISTS orders (order_id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NOT NULL, total_amount DECIMAL(10,2) NOT NULL, status VARCHAR(30) DEFAULT 'PENDING', order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (user_id) REFERENCES users(user_id));
CREATE TABLE IF NOT EXISTS order_items (order_item_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL, product_id INT NOT NULL, quantity INT NOT NULL, price DECIMAL(10,2) NOT NULL, FOREIGN KEY (order_id) REFERENCES orders(order_id), FOREIGN KEY (product_id) REFERENCES products(product_id));
-- Sample data
INSERT INTO shop_owner (username, password) VALUES ('admin', 'admin123');
INSERT INTO categories (category_name) VALUES ('Mobiles'), ('Books'), ('Groceries');
INSERT INTO products (category_id, product_name, description, price, quantity, image_path) VALUES
 (1, 'iPhone', 'Apple smartphone', 79999.00, 10, 'iphone.jpg'),
 (2, 'Java Programming Book', 'Learn Java from scratch', 499.00, 25, 'R.jpg'),
 (3, 'Bananas (1 dozen)', 'Fresh bananas', 60.00, 50, 'OIP.webp');
