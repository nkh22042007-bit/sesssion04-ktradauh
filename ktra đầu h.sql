DROP DATABASE IF EXISTS shopManager;
CREATE DATABASE shopManager;
USE shopManager;

CREATE TABLE categories	(
category_id INT AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR(50)
);

CREATE TABLE products(
product_id INT  primary key AUTO_INCREMENT ,
product_name VARCHAR(50) NOT NULL,
price DECIMAL(12,2) NOT NULL,
stock VARCHAR(5),
category_id INT,
foreign key (category_id) references categories(category_id)
);

INSERT INTO categories(category_name)
VALUES
('Điện tử'),('Thời trang');

INSERT INTO products(product_name, price, stock, category_id)
VALUES('iPhone 15',25000000 , 10 ,  1),
('SamSungS23',20000000 , 5 , 1),
('Áo sơ mi nam', 500000 , 50, 2),
('Giày thể thao', 1200000 , 20, 2);

UPDATE  products
SET  price = 26000000
WHERE product_name = 'iPhone 15';

UPDATE products
SET stock = 10
WHERE category_id = 1;

DELETE FROM products
WHERE product_id = 4 
OR price < 1000000;

SELECT *
 FROM products;
 select * from products where stock > 15;
select * from products where price between 1000000 and 25000000;
select * from products where not product_name = 'iPhone 15' and stock > 0;
select * from products where not category_id = 1 and price > 500000;



