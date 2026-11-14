-- Day 1: anomalies and 1NF.
/*
-A badly designed table repeats the same facts on many rows and packs 
several values into one cell. This causes three anomalies:
	Update anomaly: one fact changes, so you must edit many rows, and you can miss some.
	Insert anomaly: you cannot store one fact without another (a customer with no invoice yet).
	Delete anomaly: deleting one thing silently destroys another fact.
	First Normal Form (1NF): every cell holds one single value, there are no repeating groups, 
	and every row is identified by a primary key.
*/

--a messy table for test
CREATE TABLE sales_flat (
    id SERIAL PRIMARY KEY,
    invoice_no VARCHAR(10),
    invoice_date DATE,
    customer_name VARCHAR(50),
    customer_phone VARCHAR(20),
    customer_city VARCHAR(30),
    products VARCHAR(200),
    total NUMERIC(10,2)
);

--inserts
INSERT INTO sales_flat (invoice_no, invoice_date, customer_name, customer_phone, customer_city, products, total) VALUES
('INV-001', '2026-11-01', 'Amina Bello', '08023456789', 'Kano', 'Rice 50kg, Cooking Oil 5L', 97500.00),
('INV-002', '2026-11-02', 'Amina Bello', '08023456789', 'Kano', 'Laptop Bag', 15000.00),
('INV-003', '2026-11-03', 'Chidi Okafor', '08012345678', 'Lagos', 'Office Chair, Laptop Bag', 60000.00),
('INV-004', '2026-11-04', 'Tunde Adeyemi', '08034567890', 'Ibadan', 'USB Flash Drive 64GB', 6500.00);
--note it contains list in a cloumn and also contain repeating columns

SELECT * FROM sales_flat;

--test update anomarlies
BEGIN;
UPDATE sales_flat SET customer_phone = '08099999999' 
WHERE invoice_no = 'INV-001';
SELECT customer_name, invoice_no, customer_phone
FROM sales_flat 
WHERE customer_name = 'Amina Bello';
ROLLBACK;

--test delete anomarlies
BEGIN;
DELETE FROM sales_flat WHERE invoice_no = 'INV-004';
SELECT * FROM sales_flat WHERE customer_name = 'Tunde Adeyemi';
ROLLBACK;

SELECT COUNT(*) FROM sales_flat WHERE products LIKE '%Laptop Bag%';
--It works for one product, but you cannot group by product or sum quantities, because a cell holds a list. That breaks 1NF.


-- Day 2: 1NF and 2NF.

/*
Your sales_flat table broke 1NF because products held a list.
The fix is one row per product on an invoice. 
The primary key becomes the pair (invoice_no, product_name). Run it, then check the rows:
*/
--test table
CREATE TABLE sales_1nf (
    invoice_no VARCHAR(10),
    product_name VARCHAR(50),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL,
    invoice_date DATE NOT NULL,
    customer_name VARCHAR(50) NOT NULL,
    customer_phone VARCHAR(20),
    customer_city VARCHAR(30),
    PRIMARY KEY (invoice_no, product_name)
);
--test data
INSERT INTO sales_1nf VALUES
('INV-001', 'Rice 50kg', 1, 85000.00, '2026-11-01', 'Amina Bello', '08023456789', 'Kano'),
('INV-001', 'Cooking Oil 5L', 1, 12500.00, '2026-11-01', 'Amina Bello', '08023456789', 'Kano'),
('INV-002', 'Laptop Bag', 1, 15000.00, '2026-11-02', 'Amina Bello', '08023456789', 'Kano'),
('INV-003', 'Office Chair', 1, 45000.00, '2026-11-03', 'Chidi Okafor', '08012345678', 'Lagos'),
('INV-003', 'Laptop Bag', 1, 15000.00, '2026-11-03', 'Chidi Okafor', '08012345678', 'Lagos'),
('INV-004', 'USB Flash Drive 64GB', 1, 6500.00, '2026-11-04', 'Tunde Adeyemi', '08034567890', 'Ibadan');

SELECT * FROM sales_1nf 
ORDER BY invoice_no, product_name;

/*
Every cell now holds one value, and there are 6 rows.

The idea behind 2NF;
	A table is in 2NF when it is in 1NF and every non-key column 
	depends on the whole primary key, not just a part of it. 
	A partial dependency is a column that is decided by only one half of a composite key.

Column			Depends on
invoice_date	invoice_no
customer_name	invoice_no
customer_phone	invoice_no
customer_city	invoice_no
quantity		invoice_no and product_name
unit_price		invoice_no and product_name

Four columns depend on only part of the key. 
That is a partial dependency, so the table is in 1NF but not in 2NF.
		Split into 2NF. Facts that depend only on invoice_no go in an 
		invoices table, and facts that depend on the pair stay with the items:
*/
CREATE TABLE invoices_2nf (
    invoice_no VARCHAR(10) PRIMARY KEY,
    invoice_date DATE NOT NULL,
    customer_name VARCHAR(50) NOT NULL,
    customer_phone VARCHAR(20),
    customer_city VARCHAR(30)
);

CREATE TABLE invoice_items_2nf (
    invoice_no VARCHAR(10) NOT NULL REFERENCES invoices_2nf(invoice_no),
    product_name VARCHAR(50) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (invoice_no, product_name)
);

--insert from sales_1nf
INSERT INTO invoices_2nf
SELECT DISTINCT invoice_no, invoice_date, customer_name, customer_phone, customer_city
FROM sales_1nf;

--insert from sales_1nf
INSERT INTO invoice_items_2nf
SELECT invoice_no, product_name, quantity, unit_price
FROM sales_1nf;

SELECT (SELECT COUNT(*) FROM invoices_2nf) AS invoices,
       (SELECT COUNT(*) FROM invoice_items_2nf) AS items;

BEGIN;
UPDATE invoices_2nf SET customer_phone = '08099999999' WHERE invoice_no = 'INV-001';
SELECT invoice_no, customer_name, customer_phone FROM invoices_2nf WHERE customer_name = 'Amina Bello';
ROLLBACK;

select * from invoices_2nf

-- Day 3: 3NF.
/*
no transitive relationship
A non-key column that depends on another non-key column is a transitive dependency. That is what 3NF removes.
the table is in 2NF, and every non-key column depends directly on the primary key and on nothing else.

invoice_no decides customer_name, and customer_name decides customer_phone and customer_city.

--Names can repeat between people, so the new customers table gets its own id key,
in that case split the cutomer table to give each cutomer its own id
*/
CREATE TABLE customers_3nf (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    city VARCHAR(30)
);

INSERT INTO customers_3nf (name, phone, city)
SELECT DISTINCT customer_name, customer_phone, customer_city
FROM invoices_2nf;

CREATE TABLE invoices_3nf (
    invoice_no VARCHAR(10) PRIMARY KEY,
    invoice_date DATE NOT NULL,
    customer_id INTEGER NOT NULL REFERENCES customers_3nf(id)
);

INSERT INTO invoices_3nf (invoice_no, invoice_date, customer_id)
SELECT i.invoice_no, i.invoice_date, c.id
FROM invoices_2nf i
JOIN customers_3nf c ON c.name = i.customer_name;

CREATE TABLE invoice_items_3nf (
    invoice_no VARCHAR(10) NOT NULL REFERENCES invoices_3nf(invoice_no),
    product_name VARCHAR(50) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (invoice_no, product_name)
);

INSERT INTO invoice_items_3nf SELECT * FROM invoice_items_2nf;

SELECT (SELECT COUNT(*) FROM customers_3nf) AS customers,
       (SELECT COUNT(*) FROM invoices_3nf) AS invoices,
       (SELECT COUNT(*) FROM invoice_items_3nf) AS items;

SELECT * FROM customers_3nf AS customers;
SELECT * FROM invoices_3nf AS invoices;
SELECT * FROM invoice_items_3nf AS items;


-- Day 4: shop schema

--test anormalies(1nf,2nf,3nf)
CREATE SCHEMA shop;
SET search_path TO shop;

CREATE TABLE product_categories(
id SERIAL PRIMARY KEY,
name VARCHAR(30) UNIQUE NOT NULL
);

CREATE TABLE invoice_status(
id SERIAL PRIMARY KEY,
status VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE customers_shop(
id SERIAL PRIMARY KEY,
customer_code VARCHAR(20) UNIQUE NOT NULL,
first_name VARCHAR(30) NOT NULL,
last_name VARCHAR(30) NOT NULL,
city VARCHAR(30) NOT NULL,
state VARCHAR(30) NOT NULL,
address VARCHAR(100) NOT NULL,
phone_number VARCHAR(30) UNIQUE,
dob DATE,
email VARCHAR(60) UNIQUE NOT NULL,
created_at TIMESTAMP NOT NULL DEFAULT NOW(),
customer_status VARCHAR(30) CHECK (customer_status IN ('active','non_active'))
);

CREATE TABLE staff_shop(
id SERIAL PRIMARY KEY,
staff_code VARCHAR(20) UNIQUE NOT NULL,
first_name VARCHAR(30) NOT NULL,
last_name VARCHAR(30) NOT NULL,
job_title VARCHAR(30) NOT NULL,
city VARCHAR(30) NOT NULL,
state VARCHAR(30) NOT NULL,
address VARCHAR(100) NOT NULL,
phone_number VARCHAR(30) UNIQUE,
dob DATE,
email VARCHAR(60) UNIQUE NOT NULL,
created_at TIMESTAMP NOT NULL DEFAULT NOW(),
employee_status VARCHAR(30) NOT NULL CHECK (employee_status IN ('active','non_active'))
);

CREATE TABLE suppliers_shop(
id SERIAL PRIMARY KEY,
supplier_code VARCHAR(20) UNIQUE NOT NULL,
name VARCHAR(60) NOT NULL,
city VARCHAR(30) NOT NULL,
state VARCHAR(30) NOT NULL,
address VARCHAR(100) NOT NULL,
phone_number VARCHAR(30) UNIQUE,
email VARCHAR(60) UNIQUE NOT NULL
);

CREATE TABLE products_shop(
id SERIAL PRIMARY KEY,
product_code VARCHAR(20) UNIQUE NOT NULL,
name VARCHAR(30) NOT NULL,
price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
category_id INT NOT NULL REFERENCES product_categories(id),
description VARCHAR(60),
quantity BIGINT NOT NULL DEFAULT 0 CHECK (quantity >= 0)
);

CREATE TABLE invoices_shop(
id SERIAL PRIMARY KEY,
invoice_number VARCHAR(20) UNIQUE NOT NULL,
customer_id INT NOT NULL REFERENCES customers_shop(id),
staff_id INT NOT NULL REFERENCES staff_shop(id),
invoice_status_id INT NOT NULL REFERENCES invoice_status(id),
invoice_date DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE invoice_items_shop(
id SERIAL PRIMARY KEY,
product_id INT NOT NULL REFERENCES products_shop(id),
invoice_id INT NOT NULL REFERENCES invoices_shop(id),
quantity BIGINT NOT NULL CHECK (quantity > 0),
sales_price NUMERIC(10,2) NOT NULL CHECK (sales_price >= 0),
UNIQUE (invoice_id, product_id)
);

CREATE TABLE payments_shop(
id SERIAL PRIMARY KEY,
payment_code VARCHAR(20) UNIQUE NOT NULL,
invoice_id INT NOT NULL REFERENCES invoices_shop(id),
amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),
payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
payment_method VARCHAR(20) NOT NULL CHECK (payment_method IN ('card','cash','transfer')),
status VARCHAR(10) NOT NULL CHECK (status IN ('pending','complete','failed'))
);

CREATE TABLE supplies_shop(
id SERIAL PRIMARY KEY,
supply_date DATE NOT NULL DEFAULT CURRENT_DATE,
unit_cost NUMERIC(10,2) NOT NULL CHECK (unit_cost >= 0),
quantity BIGINT NOT NULL CHECK (quantity > 0),
supplier_id INT NOT NULL REFERENCES suppliers_shop(id),
product_id INT NOT NULL REFERENCES products_shop(id)
);

--checking table created 
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'shop'
AND (table_name LIKE '%\_shop' OR table_name IN ('product_categories','invoice_status'))
ORDER BY table_name;

--DAY5: adding seeds and test data

--the parent class
INSERT INTO product_categories (name) VALUES ('Food'), ('Electronics'), ('Furniture');
INSERT INTO invoice_status (status) VALUES ('unpaid'), ('partly_paid'), ('paid'), ('cancelled');

INSERT INTO customers_shop (customer_code, first_name, last_name, city, state, address, phone_number, email, customer_status) VALUES
('C001','Amina','Bello','Kano','Kano','12 Zaria Road','08023456789','amina@example.com','active'),
('C002','Chidi','Okafor','Ikeja','Lagos','5 Allen Avenue','08012345678','chidi@example.com','active'),
('C003','Ngozi','Eze','Enugu','Enugu','8 Ogui Road',NULL,'ngozi@example.com','active');

INSERT INTO staff_shop (staff_code, first_name, last_name, job_title, city, state, address, phone_number, email, employee_status) VALUES
('S001','Tunde','Adeyemi','Cashier','Ikeja','Lagos','3 Opebi Road','08034567890','tunde@shop.com','active'),
('S002','Musa','Ibrahim','Manager','Zaria','Kaduna','9 Sabon Gari','08056789012','musa@shop.com','active');

INSERT INTO suppliers_shop (supplier_code, name, city, state, address, phone_number, email) VALUES
('SUP001','Durex Foods','Kano','Kano','1 Industrial Rd','08011112222','sales@durex.com'),
('SUP002','Obiron Tech','Lagos','Lagos','7 Computer Village','08033334444','info@obiron.com');

INSERT INTO products_shop (product_code, name, price, category_id, description, quantity) VALUES
('P001','Rice 50kg',85000.00,1,'Long grain rice',40),
('P002','Cooking Oil 5L',12500.00,1,NULL,120),
('P003','Laptop Bag',15000.00,2,NULL,25),
('P004','USB Flash Drive 64GB',6500.00,2,NULL,200),
('P005','Office Chair',45000.00,3,NULL,15);

--the child class
INSERT INTO invoices_shop (invoice_number, customer_id, staff_id, invoice_status_id) VALUES
('INV-0001',1,1,2), ('INV-0002',2,1,1), ('INV-0003',1,2,3);

INSERT INTO invoice_items_shop (product_id, invoice_id, quantity, sales_price) VALUES
(1,1,1,85000.00), (2,1,2,12500.00), (3,2,1,15000.00), (5,2,1,45000.00), (4,3,3,6500.00);

INSERT INTO payments_shop (payment_code, invoice_id, amount, payment_method, status) VALUES
('PAY001',1,50000.00,'transfer','complete'), ('PAY002',3,19500.00,'cash','complete');

INSERT INTO supplies_shop (unit_cost, quantity, supplier_id, product_id) VALUES
(80000.00,20,1,1), (5000.00,100,2,4);


--error check
INSERT INTO invoices_shop (invoice_number, customer_id, staff_id, invoice_status_id) VALUES ('INV-0001',1,1,1);
INSERT INTO invoices_shop (invoice_number, customer_id, staff_id, invoice_status_id) VALUES ('INV-0009',999,1,1);
INSERT INTO invoice_items_shop (product_id, invoice_id, quantity, sales_price) VALUES (1,1,1,85000.00);
INSERT INTO invoice_items_shop (product_id, invoice_id, quantity, sales_price) VALUES (4,2,0,6500.00);
INSERT INTO payments_shop (payment_code, invoice_id, amount, payment_method, status) VALUES ('PAY009',1,0,'cash','complete');
INSERT INTO payments_shop (payment_code, invoice_id, amount, payment_method, status) VALUES ('PAY010',1,100,'cheque','complete');
INSERT INTO products_shop (product_code, name, price, category_id, quantity) VALUES ('P009','Bad Stock',100,1,-5);
INSERT INTO staff_shop (staff_code, first_name, last_name, job_title, city, state, address, email, employee_status) VALUES ('S009','Test','Person','Clerk','Ikeja','Lagos','1 Test St','x@shop.com','retired');
INSERT INTO customers_shop (customer_code, first_name, last_name, city, state, address, email) VALUES ('C009','Dup','Email','Kano','Kano','1 Test St','amina@example.com');

--calculating the total
SELECT i.invoice_number,
       SUM(ii.quantity * ii.sales_price) AS total,
       COALESCE(SUM(p.amount), 0) AS paid ,  
	   SUM(ii.quantity * ii.sales_price) -  COALESCE(SUM(DISTINCT p.amount), 0) AS balance_payment
FROM invoices_shop i
JOIN invoice_items_shop ii 
ON ii.invoice_id = i.id
LEFT JOIN payments_shop p 
ON p.invoice_id = i.id
GROUP BY i.id, i.invoice_number
ORDER BY i.invoice_number;

--calculating total and balance

SELECT 'customers' AS tbl, COUNT(*) AS rows FROM customers_shop
UNION ALL SELECT 'staff', COUNT(*) FROM staff_shop
UNION ALL SELECT 'suppliers', COUNT(*) FROM suppliers_shop
UNION ALL SELECT 'products', COUNT(*) FROM products_shop
UNION ALL SELECT 'invoices', COUNT(*) FROM invoices_shop
UNION ALL SELECT 'invoice_items', COUNT(*) FROM invoice_items_shop
UNION ALL SELECT 'payments', COUNT(*) FROM payments_shop
UNION ALL SELECT 'supplies', COUNT(*) FROM supplies_shop;

--prevent double trap totals
SELECT i.invoice_number,
       COALESCE(it.total, 0) AS total,
       COALESCE(pa.paid, 0) AS paid,
       COALESCE(it.total, 0) - COALESCE(pa.paid, 0) AS balance
FROM invoices_shop i
LEFT JOIN (SELECT invoice_id, SUM(quantity * sales_price) AS total
           FROM invoice_items_shop GROUP BY invoice_id) it ON it.invoice_id = i.id
LEFT JOIN (SELECT invoice_id, SUM(amount) AS paid
           FROM payments_shop WHERE status = 'complete' GROUP BY invoice_id) pa ON pa.invoice_id = i.id
ORDER BY i.invoice_number;

--save invoive_balance as a view
CREATE VIEW invoice_balances AS
SELECT i.id AS invoice_id,
       i.invoice_number,
       COALESCE(it.total, 0) AS total,
       COALESCE(pa.paid, 0) AS paid,
       COALESCE(it.total, 0) - COALESCE(pa.paid, 0) AS balance
FROM invoices_shop i
LEFT JOIN (SELECT invoice_id, SUM(quantity * sales_price) AS total
           FROM invoice_items_shop GROUP BY invoice_id) it ON it.invoice_id = i.id
LEFT JOIN (SELECT invoice_id, SUM(amount) AS paid
           FROM payments_shop WHERE status = 'complete' GROUP BY invoice_id) pa ON pa.invoice_id = i.id;

--display the view for uncomplete payment
SELECT * FROM invoice_balances WHERE balance > 0 ORDER BY invoice_number;

--insert for rollback test for complete payment
BEGIN;
INSERT INTO payments_shop (payment_code, invoice_id, amount, payment_method, status)
VALUES ('PAY003', 1, 60000.00, 'card', 'complete');
SELECT * FROM invoice_balances ORDER BY invoice_number;
ROLLBACK;

--Day 6: Review
/*Normalize a new table (on paper first). A library records loans in one table. The primary key is (loan_no, isbn):

loan_lines(loan_no, isbn, member_name, member_phone, loan_date,
           book_title, author_name, author_country)

Answer these:
Which columns depend on only loan_no? Which depend on only isbn? That is a partial dependency, so which normal form is broken?
Which column depends on another non-key column? That is a transitive dependency, so which normal form is broken?
Split the table into 3NF. List each table with its primary key and its foreign keys. Hint: the member and the author are real entities, so give each its own id.
Check yourself: you should end with 5 tables
*/

SET search_path TO library;

--table splited na anormalies resolved
CREATE TABLE authors(
id SERIAL PRIMARY KEY,
first_name VARCHAR(30) NOT NULL,
last_name VARCHAR(30) NOT NULL,
country VARCHAR(30) NOT NULL
);

CREATE TABLE members(
id SERIAL PRIMARY KEY,
first_name VARCHAR(30) NOT NULL,
last_name VARCHAR(30) NOT NULL,
phone VARCHAR(30)
);

CREATE TABLE books(
isbn VARCHAR(13) PRIMARY KEY,
title VARCHAR(150) NOT NULL,
author_id INT NOT NULL REFERENCES authors(id)
);

CREATE TABLE loans(
loan_no SERIAL PRIMARY KEY,
member_id INT NOT NULL REFERENCES members(id),
loan_date DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE loan_items(
loan_no INT NOT NULL REFERENCES loans(loan_no),
isbn VARCHAR(13) NOT NULL REFERENCES books(isbn),
PRIMARY KEY (loan_no, isbn)
);

--checking which schema i am working in
SELECT table_schema, table_name FROM information_schema.tables
WHERE table_name IN ('authors','members','books','loans','loan_items')
ORDER BY table_schema, table_name;

--view the tble in the schema
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'library' ORDER BY table_name;

--2 authors
INSERT INTO authors(first_name,last_name,country) VALUES
('Daniel','Okechukwu','Nigeria'),
('Garba','Aliyu','Zambia');
SELECT * FROM authors;

--3 members
INSERT INTO members(first_name,last_name,phone) VALUES
('Chisom','Nwogu','08025567681'),
('Divine','Ekeke','08106755617'),
('Tolulope','Ajaguna','07053393811');
SELECT * FROM members;

--4 books
INSERT INTO books(isbn,title,author_id) VALUES
('9780000000001','Into the sun',1),
('9780000000002','Shes Mine',1),
('9880000000001','Rich Poor Dad',2),
('9880000000002','Under the Yellow Sun',2);
SELECT * FROM books;

--3 loans
INSERT INTO loans(member_id) VALUES
(1),
(2),
(3);
SELECT * FROM loans;

--5 loan items
INSERT INTO loan_items(loan_no,isbn) VALUES
(1,'9780000000001'),
(1,'9780000000002'),
(2,'9780000000002'),
(2,'9880000000002'),
(3,'9780000000002');
SELECT * FROM loan_items;

SET search_path TO library;
SELECT (SELECT COUNT(*) FROM authors) AS authors,
       (SELECT COUNT(*) FROM members) AS members,
       (SELECT COUNT(*) FROM books) AS books,
       (SELECT COUNT(*) FROM loans) AS loans,
       (SELECT COUNT(*) FROM loan_items) AS loan_items;

--testing anomalies

--update and delete anomalies
SET search_path TO library;
BEGIN;
UPDATE members SET phone = '08000000000' WHERE id = 1;
DELETE FROM loan_items WHERE loan_no = 1;
DELETE FROM loans WHERE loan_no = 1;
SELECT * FROM members ORDER BY id;
ROLLBACK;

--insert anomalies
SET search_path TO library;
BEGIN;
INSERT INTO authors (first_name, last_name, country) VALUES ('Test', 'Author', 'Nigeria');
SELECT a.id, a.last_name, COUNT(b.isbn) AS books
FROM authors a
LEFT JOIN books b ON b.author_id = a.id
GROUP BY a.id, a.last_name
ORDER BY a.id;
ROLLBACK;

--Day 7: Mini test and commit
/*Every invoice with its customer’s full name, 
the staff member’s full name, and its status text*/
SELECT 	i.id AS invoice_id, i.invoice_number,
		CONCAT(c.first_name,' ',c.last_name) AS customer_name,
		CONCAT(s.first_name,' ',s.last_name) AS staff_name, iss.status
FROM invoices_shop i 
LEFT JOIN customers_shop c
ON i.customer_id = c.id
LEFT JOIN staff_shop s
ON i.staff_id = s.id
LEFT JOIN invoice_status iss
ON iss.id = i.invoice_status_id
ORDER BY i.id;

/*Every product with its category name, including products with no sales,
and the number of units sold*/
SELECT 	p.id AS product_id,p.product_code,p.name AS product_name,
		pc.id AS category_id,pc.name AS category, COALESCE(SUM(ii.quantity ),0) AS units_sold
FROM products_shop p
LEFT JOIN product_categories pc
ON p.category_id = pc.id
LEFT JOIN invoice_items_shop ii
ON ii.product_id = p.id
GROUP BY p.id,p.product_code,pc.id,pc.name
ORDER BY p.id

--Customers with no invoices. Use NOT EXISTS.
SELECT c.id AS customer_id, c.customer_code,CONCAT(c.first_name,' ',c.last_name) AS customer_name
FROM customers_shop c
WHERE NOT EXISTS (SELECT 1 FROM invoices_shop i WHERE i.customer_id = c.id)
ORDER BY c.id;

--The balance of every invoice, using your invoice_balances view, showing only balances above 0.
SELECT * FROM invoice_balances WHERE balance > 0 ORDER BY invoice_number;

/*Total spent per customer, with the customer’s full name, 
sorted from highest to lowest. Add up the items first, then join, so nothing is counted twice.*/
SELECT c.id AS customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(i.id) AS invoices,
       SUM(it.total) AS total_billed
FROM customers_shop c
JOIN invoices_shop i 
ON i.customer_id = c.id
JOIN (SELECT invoice_id, SUM(quantity * sales_price) AS total
      FROM invoice_items_shop GROUP BY invoice_id) it 
	  ON it.invoice_id = i.id
GROUP BY c.id, c.first_name, c.last_name
ORDER BY total_billed DESC;
