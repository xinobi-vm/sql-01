-- 1. Create Tables with Primary and Foreign Keys
CREATE TABLE IF NOT EXISTS categories (
	category_id SERIAL PRIMARY KEY,
	category_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
	product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(100) NOT NULL,
	price DECIMAL(10, 2) NOT NULL,
	category_id INT,
	CONSTRAINT fk_category 
	FOREIGN KEY(category_id) 
	REFERENCES categories(category_id)
);

CREATE TABLE IF NOT EXISTS sales (
	sale_id SERIAL PRIMARY KEY,
	product_id INT,
	quantity INT NOT NULL,
	sale_date DATE DEFAULT CURRENT_DATE,
	CONSTRAINT fk_product 
	FOREIGN KEY(product_id) 
	REFERENCES products(product_id)
);

-- 2. Insert Initial Data
INSERT INTO categories (category_name) 
VALUES ('Electronics'), ('Office Supply'), ('Furniture')
ON CONFLICT (category_name) DO NOTHING;

INSERT INTO products (product_name, price, category_id) VALUES 
('Laptop', 1200.00, 1),
('Mouse', 25.00, 1),
('Desk Chair', 150.00, 3),
('Monitor', 300.00, 1),
('Unsold Item', 50.00, NULL) -- For testing Outer Joins
ON CONFLICT DO NOTHING;

INSERT INTO sales (product_id, quantity) VALUES 
(1, 2), (1, 1), -- 3 Laptops total
(2, 10),        -- 10 Mice total
(3, 1)          -- 1 Chair
ON CONFLICT DO NOTHING;
