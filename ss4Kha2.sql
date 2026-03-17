create table products (
	id SERIAL PRIMARY KEY,
	name varchar(50),
	category varchar(50),
	price decimal (10,2),
	stock int 
);

INSERT INTO products (name, category, price, stock) values
('Laptop Dell', 'Electronics', 1500.00, 5),
('Chuột Logitech', 'Electronics', 25.50, 50),
('Bàn phím Razer', 'Electronics', 120.00, 20),
('Tủ lạnh LG', 'Home Appliances', 800.00, 3),
('Máy giặt Samsung', 'Home Appliances', 600.00, 2);

--Yeu cau 1
INSERT INTO products (name, category, price, stock) values
('Điều hòa Panasonic', 'Home Appliances', 400.00, 10); 
--Yeu cau 2
UPDATE products 
SET stock = 7
WHERE name = 'Laptop Dell';
--Yeu cau 3
DELETE FROM products 
WHERE stock = 0;
--Yeu cau 4
SELECT *
FROM products 
ORDER BY price ASC;
--Yeu cau 5
SELECT DISTINCT category
FROM products ;
--Yeu cau 6
SELECT *
FROM products
WHERE price BETWEEN 100 AND 1000;
--Yeu cau 7
SELECT *
FROM products
WHERE name ILIKE '%LG%' 
OR name ILIKE  '%Samsung%';
--Yeu cau 8
SELECT *
FROM products 
ORDER BY price DESC
LIMIT 2;

SELECT *
FROM products 
ORDER BY price DESC
LIMIT 2 OFFSET 1;






