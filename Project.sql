mysql> CREATE DATABASE shopping_management;

Query OK, 1 row affected

mysql> USE shopping_management;

Database changed

mysql> CREATE TABLE products (

    -> product_id INT PRIMARY KEY,

    -> product_name VARCHAR(100) NOT NULL,

    -> category VARCHAR(50) NOT NULL,

    -> price DECIMAL(10,2) CHECK (price > 0),

    -> stock_quantity INT DEFAULT 0,

    -> supplier VARCHAR(100),

    -> created_date DATE

    -> );

Query OK, 0 rows affected

mysql> CREATE TABLE customers (

    -> customer_id INT PRIMARY KEY,

    -> customer_name VARCHAR(100) NOT NULL,

    -> email VARCHAR(100) UNIQUE,

    -> city VARCHAR(50),

    -> age INT CHECK (age >= 18),

    -> registration_date DATE

    -> );

Query OK, 0 rows affected

mysql> CREATE TABLE sales (

    -> sale_id INT PRIMARY KEY,

    -> customer_id INT,

    -> product_id INT,

    -> quantity INT CHECK (quantity > 0),

    -> total_amount DECIMAL(10,2),

    -> payment_mode VARCHAR(30) DEFAULT 'Cash',

    -> sale_date DATE,

    -> FOREIGN KEY (customer_id) REFERENCES customers(customer_id),

    -> FOREIGN KEY (product_id) REFERENCES products(product_id)

    -> );

Query OK, 0 rows affected

mysql> SHOW DATABASES;

mysql> USE shopping_management;

Database changed

mysql> SHOW TABLES;

+-------------------------------+

| Tables_in_shopping_management |

+-------------------------------+

| customers                     |

| products                      |

| sales                         |

+-------------------------------+

3 rows in set

mysql> DESC products;

mysql> DESC customers;

mysql> DESC sales;

mysql> INSERT INTO products VALUES

    -> (101,'Samsung Phone','Electronics',25000,20,'Tech Solutions','2026-01-01'),

    -> (102,'Laptop','Electronics',55000,8,'Global Tech','2026-01-02'),

    -> (103,'Headphones','Electronics',2000,25,'Sound Tech','2026-01-03'),

    -> (104,'Smart Watch','Electronics',5000,15,'Tech World','2026-01-04'),

    -> (105,'Keyboard','Electronics',1500,5,'Digital Tech','2026-01-05'),

    -> (106,'Office Chair','Furniture',7000,12,'Furni House','2026-01-06'),

    -> (107,'Wooden Table','Furniture',12000,7,'Wood Tech','2026-01-07'),

    -> (108,'Sofa','Furniture',30000,4,'Home Decor','2026-01-08'),

    -> (109,'Shirt','Clothing',1200,30,'Fashion Hub','2026-01-09'),

    -> (110,'Shoes','Clothing',2500,18,'Style Tech','2026-01-10'),

    -> (111,'Smart TV','Electronics',45000,6,'Tech Solutions','2026-01-11'),

    -> (112,'Washing Machine','Electronics',35000,9,'Home Tech','2026-01-12'),

    -> (113,'Notebook','Stationery',100,50,'Paper House','2026-01-13'),

    -> (114,'Pen','Stationery',20,100,'Paper World','2026-01-14'),

    -> (115,'Smart Speaker','Electronics',8000,3,'Sound Tech','2026-01-15');

Query OK, 15 rows affected

mysql> INSERT INTO customers VALUES

    -> (201,'Anand','anand@gmail.com','Bangalore',25,'2026-01-01'),

    -> (202,'Arun','arun@gmail.com','Chennai',28,'2026-01-02'),

    -> (203,'Priya','priya@gmail.com','Mysore',24,'2026-01-03'),

    -> (204,'Anitha','anitha@gmail.com','Hyderabad',26,'2026-01-04'),

    -> (205,'Kiran','kiran@gmail.com','Bangalore',30,'2026-01-05'),

    -> (206,'Rahul','rahul@gmail.com','Chennai',27,'2026-01-06'),

    -> (207,'Divya','divya@gmail.com','Mysore',23,'2026-01-07'),

    -> (208,'Suresh','suresh@gmail.com','Hyderabad',29,'2026-01-08'),

    -> (209,'Manoj','manoj@gmail.com','Bangalore',31,'2026-01-09'),

    -> (210,'Kavya','kavya@gmail.com','Chennai',22,'2026-01-10'),

    -> (211,'Vijay','vijay@gmail.com','Mysore',32,'2026-01-11'),

    -> (212,'Sneha','sneha@gmail.com','Hyderabad',25,'2026-01-12'),

    -> (213,'Ramesh','ramesh@gmail.com','Bangalore',28,'2026-01-13'),

    -> (214,'Meena','meena@gmail.com','Chennai',24,'2026-01-14'),

    -> (215,'Ajay','ajay@gmail.com','Mysore',27,'2026-01-15');

Query OK, 15 rows affected

mysql> INSERT INTO sales VALUES

    -> (301,201,101,2,50000,'UPI','2026-02-01'),

    -> (302,202,102,1,55000,'Card','2026-02-02'),

    -> (303,203,103,3,6000,'Cash','2026-02-03'),

    -> (304,204,104,2,10000,'UPI','2026-02-04'),

    -> (305,205,105,4,6000,'Card','2026-02-05'),

    -> (306,206,106,2,14000,'UPI','2026-02-06'),

    -> (307,207,107,1,12000,'Cash','2026-02-07'),

    -> (308,208,108,1,30000,'Card','2026-02-08'),

    -> (309,209,109,5,6000,'UPI','2026-02-09'),

    -> (310,210,110,2,5000,'Cash','2026-02-10'),

    -> (311,211,111,1,45000,'Card','2026-02-11'),

    -> (312,212,112,1,35000,'UPI','2026-02-12'),

    -> (313,213,113,10,1000,'Cash','2026-02-13'),

    -> (314,214,114,20,400,'UPI','2026-02-14'),

    -> (315,201,115,2,16000,'Card','2026-03-01'),

    -> (316,202,101,1,25000,'UPI','2026-03-02'),

    -> (317,203,102,2,110000,'Card','2026-03-03'),

    -> (318,204,103,5,10000,'Cash','2026-03-04'),

    -> (319,205,104,3,15000,'UPI','2026-03-05'),

    -> (320,206,106,1,7000,'Card','2026-03-06'),

    -> (321,207,107,2,24000,'UPI','2026-03-07'),

    -> (322,208,108,1,30000,'Cash','2026-03-08'),

    -> (323,209,111,2,90000,'Card','2026-03-09'),

    -> (324,210,112,1,35000,'UPI','2026-03-10'),

    -> (325,211,115,3,24000,'Cash','2026-03-11');

Query OK, 25 rows affected

mysql> SELECT * FROM products;

mysql> SELECT * FROM customers;

mysql> SELECT * FROM sales;

mysql> SELECT * FROM products;

+------------+-----------------+-------------+----------+---------------+

| product_id | product_name    | category    | price    | stock_quantity|

+------------+-----------------+-------------+----------+---------------+

| 101        | Samsung Phone   | Electronics | 25000.00 | 20            |

| 102        | Laptop          | Electronics | 55000.00 | 8             |

| 103        | Headphones      | Electronics | 2000.00  | 25            |

| 104        | Smart Watch     | Electronics | 5000.00  | 15            |

| 105        | Keyboard        | Electronics | 1500.00  | 5             |

| 106        | Office Chair    | Furniture   | 7000.00  | 12            |

| 107        | Wooden Table    | Furniture   | 12000.00 | 7             |

| 108        | Sofa            | Furniture   | 30000.00 | 4             |

| 109        | Shirt           | Clothing    | 1200.00  | 30            |

| 110        | Shoes           | Clothing    | 2500.00  | 18            |

| 111        | Smart TV        | Electronics | 45000.00 | 6             |

| 112        | Washing Machine | Electronics | 35000.00 | 9             |

| 113        | Notebook        | Stationery  | 100.00   | 50            |

| 114        | Pen             | Stationery  | 20.00    | 100           |

| 115        | Smart Speaker   | Electronics | 8000.00  | 3             |

+------------+-----------------+-------------+----------+---------------+

15 rows in set

mysql> SELECT * FROM products;

mysql> SELECT product_name, price FROM products;

mysql> SELECT DISTINCT category FROM products;

+-------------+

| category    |

+-------------+

| Electronics |

| Furniture   |

| Clothing    |

| Stationery  |

+-------------+

4 rows in set

mysql> SELECT * FROM products WHERE price > 5000;

mysql> SELECT * FROM products WHERE price < 2000;

mysql> SELECT * FROM products

    -> WHERE category = 'Electronics';

mysql> SELECT * FROM products

    -> WHERE stock_quantity < 10;

mysql> SELECT * FROM products

    -> WHERE category = 'Electronics' AND price > 10000;

mysql> SELECT * FROM products

    -> WHERE category = 'Electronics' OR category = 'Furniture';

mysql> SELECT * FROM products

    -> WHERE NOT category = 'Clothing';

mysql> SELECT * FROM products

    -> WHERE product_name LIKE 'S%';

mysql> SELECT * FROM products

    -> WHERE product_name LIKE '%e';

mysql> SELECT * FROM products

    -> WHERE product_name LIKE '%Phone%';

mysql> SELECT * FROM customers

    -> WHERE customer_name LIKE 'A%';

mysql> SELECT * FROM customers

    -> WHERE city IN ('Bangalore','Chennai','Mysore');

mysql> SELECT * FROM products

    -> WHERE price BETWEEN 1000 AND 10000;

mysql> SELECT * FROM customers

    -> WHERE age BETWEEN 20 AND 30;

mysql> SELECT * FROM products

    -> WHERE supplier LIKE '%Tech%';

mysql> SELECT * FROM products

    -> ORDER BY price ASC;

mysql> SELECT * FROM products

    -> ORDER BY price DESC;

mysql> SELECT * FROM products

    -> ORDER BY price DESC LIMIT 5;

mysql> SELECT * FROM products

    -> ORDER BY price ASC LIMIT 5;

mysql> SELECT * FROM customers

    -> ORDER BY customer_name ASC;

mysql> SELECT * FROM sales

    -> ORDER BY sale_date DESC LIMIT 10;

mysql> SELECT * FROM products

    -> ORDER BY stock_quantity ASC;

mysql> UPDATE products

    -> SET price = 26000

    -> WHERE product_id = 101;

Query OK, 1 row affected

mysql> UPDATE products

    -> SET price = price * 1.10

    -> WHERE category = 'Electronics';

Query OK, 8 rows affected

mysql> UPDATE products

    -> SET stock_quantity = 25

    -> WHERE product_id = 102;

Query OK, 1 row affected

mysql> UPDATE customers

    -> SET city = 'Bangalore'

    -> WHERE customer_id = 202;

Query OK, 1 row affected

mysql> UPDATE customers

    -> SET email = 'newanand@gmail.com'

    -> WHERE customer_id = 201;

Query OK, 1 row affected

mysql> UPDATE sales

    -> SET payment_mode = 'UPI'

    -> WHERE sale_id = 301;

Query OK, 1 row affected

mysql> DELETE FROM products

    -> WHERE product_id = 115;

ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails

mysql> DELETE FROM customers

    -> WHERE customer_id = 215;

Query OK, 1 row affected

mysql> DELETE FROM sales

    -> WHERE sale_date < '2026-01-01';

Query OK, 0 rows affected