--day 1: constraints

CREATE TABLE staff (
    id SERIAL PRIMARY KEY,
    staff_code VARCHAR(10) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50) DEFAULT 'General'
);

INSERT INTO staff (staff_code, full_name, email) VALUES
('S001', 'Amina Bello', 'amina@example.com'),
('S002', 'Chidi Okafor', 'chidi@example.com');
--note: department is set to general by default

SELECT * FROM staff;

--error checking
INSERT INTO staff (staff_code, full_name) 
VALUES ('S001', 'Test One'); --duplicated unique value

INSERT INTO staff (staff_code, full_name) 
VALUES ('S003', NULL); --full_name cat be NULL, violates constraints

INSERT INTO staff (staff_code, full_name, email) 
VALUES ('S004', 'Test Two', 'amina@example.com'); --violates unique constraints

INSERT INTO staff (staff_code, full_name) 
VALUES ('S005', 'No Email One'); --successful

INSERT INTO staff (staff_code, full_name) 
VALUES ('S006', 'No Email Two'); --successful

--day 2: CHECK and ALTER TABLE
--CHECK 
CREATE TABLE items (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'paid', 'cancelled')),
    created_at TIMESTAMP DEFAULT NOW()
);

   INSERT INTO items (name, price) VALUES ('Notebook', 1500.00);
   
   SELECT * FROM items;

--error checking
   INSERT INTO items (name, price) 
   VALUES ('Bad Price', -50); --violate check contraint, item_price cant be negative
   
   INSERT INTO items (name, price, quantity) 
   VALUES ('Zero Qty', 100, 0); --violate check contraint, quantity cant be 0
   
   INSERT INTO items (name, price, status) 
   VALUES ('Bad Status', 100, 'shipped');  ----violate check contraint, shipped is not a valid item_status

SELECT COUNT(*) FROM items;

--ALTER TABLE
/*
change a table, and add that already exists, without losing its data.
its also gives name to constraint when alter operation on it
you can change
-the constraint or add 
-change the column value
-change the table name
-change the column name
*/

ALTER TABLE staff 
ADD CONSTRAINT staff_email_format 
CHECK (email LIKE '%@%');

ALTER TABLE staff 
ADD COLUMN phone VARCHAR(20);

ALTER TABLE staff 
RENAME COLUMN phone TO phoneno;

SELECT * FROM staff;

--error checking
INSERT INTO staff (staff_code, full_name, email) 
VALUES ('S007', 'Bad Email', 'notanemail');--violates the staff_email_format constraint: invalid format

--day 3: FOREIGN keys and one_to_many
/*
-a foreign is a column that points to the primary key of another table
	it stop u from refrencing a row that doest exist, i.e prevent orphan child
-one-to-many is a concept of relation ship between tables, a customer can have many invoices,
	but each invoice belongs to one customer. the foreign key goes on the many side 
	so, inovice.customer_id points to customer.id
*/

CREATE TABLE invoices (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total NUMERIC(10,2) NOT NULL CHECK (total >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'unpaid'
        CHECK (status IN ('unpaid', 'paid', 'cancelled'))
);

INSERT INTO invoices (customer_id, total) VALUES 
(3, 15000.00), 
(3, 8200.50), 
(4, 42000.00),
(4, 42000.00),
(10, 42000.00),
(10, 42000.00),
(15, 42000.00);
--all valid id from customers

SELECT * FROM invoices;

--error checking
INSERT INTO invoices (customer_id, total)
VALUES (9999, 500.00); --9999 is an involid customer.id
INSERT INTO invoices (customer_id, total) 
VALUES (NULL, 500.00); --violate NOT NULL contraint, customer_id can not be NULL

BEGIN;
DELETE FROM customers WHERE id = 3;
SELECT COUNT(*) FROM customers;
ROLLBACK;
--cant delete a row that is beign refrenced from by another table

--day 4: many-to-many
/*
-many-to-many
one invoice can contain many products,and one product can appear on many invoice
A foreign key on a single side cannot model this
-the solution is a join table aka a link table, here invoice_items.
-invoice_item holds a foreign key for each side, so each row says 
this invoice contains this product
-a composite primary key uses two column together.
the pair  (incoice_id and product_id) must be unique as such 
can not appear twice on one invoice
*/

SELECT id,name,price FROM products ORDER BY id; 
SELECT id,customer_id,total FROM invoices ORDER BY id;

CREATE TABLE invoice_items (
    invoice_id INTEGER NOT NULL REFERENCES invoices(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (invoice_id, product_id)
);

INSERT INTO invoice_items (invoice_id, product_id, quantity, unit_price) VALUES
(1, 1, 10, 85000.00),
(1, 2, 4, 12500.00),
(2, 6, 9, 85000.00),
(3, 10, 12, 185000.00),
(7, 11, 14, 212500.00),
(6, 3, 29, 55000.00);

SELECT * FROM invoice_items;

--error check
INSERT INTO invoice_items (invoice_id, product_id, quantity, unit_price) 
VALUES (1, 1, 5, 85000.00); --already exists, can'nt have duplicate

INSERT INTO invoice_items (invoice_id, product_id, quantity, unit_price) 
VALUES (1, 9999, 1, 100.00); --9999 is an invalid product_id value

INSERT INTO invoice_items (invoice_id, product_id, quantity, unit_price) 
VALUES (2, 2, 0, 12500.00); --quantity check violated, cant be zero


--day 5: payment(one-to-many)
CREATE TABLE payments (
    id SERIAL PRIMARY KEY,
    invoice_id INTEGER NOT NULL REFERENCES invoices(id),
    amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    method VARCHAR(20) NOT NULL DEFAULT 'cash'
        CHECK (method IN ('cash', 'transfer', 'card')),
    paid_at TIMESTAMP NOT NULL DEFAULT NOW()
);

INSERT INTO payments (invoice_id, amount, method) VALUES
(1, 5000.00, 'cash'),
(1, 10000.00, 'transfer'),
(2, 8200.50, 'card'),
(3, 5000.00, 'cash'),
(7, 10000.00, 'transfer'),
(6, 8200.50, 'card');

SELECT * FROM payments;


--error check
INSERT INTO payments (invoice_id, amount) 
VALUES (9999, 100.00); --invalid invoice_id key

INSERT INTO payments (invoice_id, amount) 
VALUES (1, -50.00); --violate check condition, amount cant be negative

INSERT INTO payments (invoice_id, amount, method) 
VALUES (1, 100.00, 'cheque'); --violate check condition, cheque is not valid

INSERT INTO payments (invoice_id, amount) 
VALUES (NULL, 100.00); --violate NOT NULL constraint, invoice_id can'nt be NULL

--day 6: practice

CREATE TABLE supplier(
id SERIAL PRIMARY KEY,
name VARCHAR(40) UNIQUE NOT NULL,
email VARCHAR(40) NULL CHECK(email LIKE '%@%'),
created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE deliveries(
id SERIAL PRIMARY KEY,
supplier_id INT REFERENCES supplier(id),
deliverd_on DATE NOT NULL DEFAULT CURRENT_DATE,
quantity INT NOT NULL CHECK(quantity > 0)
);

ALTER TABLE deliveries
RENAME COLUMN deliverd_on TO delivered_on;

ALTER TABLE deliveries
ALTER COLUMN supplier_id SET NOT NULL;

SELECT * FROM deliveries

CREATE TABLE supplier_products(
supplier_id INT REFERENCES supplier(id),
product_id INT REFERENCES products(id),
PRIMARY KEY(product_id,supplier_id)
);

INSERT INTO supplier(name,email) VALUES
('Durext','example@gmail.com'),
('Akanaba','daniel@gmail.com'),
('Obiron Tech','danielObirah@gmail.com');
SELECT * FROM supplier;

INSERT INTO deliveries(supplier_id,quantity) VALUES
(1,1200),(1,230),(3,300),(2,400);
SELECT * FROM deliveries;

INSERT INTO supplier_products(product_id,supplier_id) VALUES
(1,1),(6,1),(3,3),(6,2),(9,1),(7,2);
SELECT * FROM supplier_products;


--error test
INSERT INTO supplier_products(product_id,supplier_id) VALUES
(1,1); -- violated unique constraint

INSERT INTO deliveries(supplier_id,quantity) VALUES
(1,0); --violate the check contraint, quantity is > 0

INSERT INTO deliveries(quantity) VALUES
(10); --violate NOT NULL costraint, supplier_id can;nt be NULL

INSERT INTO supplier(name,email) VALUES
('Dome Graph','example.com'); --violate email format chech constraint



--day 7:mini test
CREATE TABLE departments(
id SERIAL PRIMARY KEY,
name VARCHAR(30) UNIQUE NOT NULL
);
INSERT INTO departments(name) VALUES
('Computer Science'),('Mathematics'),('Medicine & Surgery'),('Cyber Security'),('Food Science');
SELECT * FROM departments;


CREATE TABLE lecturers(
id SERIAL PRIMARY KEY,
full_name VARCHAR(40) NOT NULL,
email VARCHAR(60) NULL CHECK(email LIKE '%@%'),
salary NUMERIC(10,2) NULL CHECK(salary > 0),
department_id INT NOT NULL REFERENCES departments(id)
);
INSERT INTO lecturers(full_name,email,salary,department_id) VALUES
('Aliyu Garba','garba@gmail.com',3000000.00,1),
('Ruben Joshua','joshua@gmail.com',2000000.00,3),
('Salusi Aminu','aminu@gmail.com',300000.00,5),
('Tanko Braminu','braminu@gmail.com',6000000.00,3),
('Gubri Alusimi','alusimi@gmail.com',700000.00,4),
('Sada Wasila','wasila@gmail.com',4000000.00,1),
('Jubril Bargiwa','bargiwa@gmail.com',3000000.00,2);
SELECT * FROM lecturers;
   ALTER TABLE lecturers DROP CONSTRAINT lecturers_salary_check;
   ALTER TABLE lecturers ADD CONSTRAINT lecturers_salary_check CHECK (salary >= 0);


CREATE TABLE students(
id SERIAL PRIMARY KEY,
full_name VARCHAR(40) NOT NULL,
email VARCHAR(60) NULL CHECK(email LIKE '%@%'),
Phone VARCHAR(30) NULL,
enrolled_on DATE DEFAULT CURRENT_DATE
);
INSERT INTO students(full_name,email,phone)VALUES
('Okechukwu Daniel','daniel@gmail.com','08025567681'),
('Odamilola Kinuyi','kinuyi@gmail.com','08025673441'),
('Ajagunna Tolulope','tolu@gmail.com','08145590681'),
('Joshua Lekan','lekan@gmail.com','08025588681'),
('Trezkulli Ola','ola@gmail.com','09027767681'),
('Obiorah Daniel','obi@gmail.com','07067899681'),
('Isoken Nwabunka','nwabunka@gmail.com','0766692681');
SELECT * FROM students;

CREATE TABLE courses(
id SERIAL PRIMARY KEY,
course_code VARCHAR(10) UNIQUE NOT NULL,
title VARCHAR(40) NOT NULL,
lecturer_id INT REFERENCES lecturers(id)
);
INSERT INTO courses(course_code,title,lecturer_id) VALUES
('COSC311','Organisation of Programming',1),
('COSC300','SIWES Semester',NULL),
('COSC301','Data Structure',6),
('COSC309','DateBase Engineering',3),
('COSC307','Web Development Engineering',2),
('COSC303','Computer Architecture',4),
('COSC204','Problem and Logic',NULL),
('COSC205','Logic Design & Boolean Expression',5),
('COSC209','Numerical Anaysis',NULL),
('GENS202','Business Creation',7),
('GENS301','Innovation and Business Sales',NULL);
SELECT * FROM courses;

   UPDATE courses SET title = 'Database Engineering' WHERE course_code = 'COSC309';
   UPDATE courses SET title = 'Numerical Analysis' WHERE course_code = 'COSC209';

CREATE TABLE enrollments(
student_id INT NOT NULL REFERENCES students(id), 
course_id INT  NOT NULL REFERENCES courses(id), 
grade INT NULL CHECK(grade BETWEEN 0 AND 100),
PRIMARY KEY(student_id,course_id)
);
INSERT INTO enrollments(student_id,course_id,grade) VALUES
(1,1,NULL),(1,2,NULL),(1,3,NULL),(1,4,NULL),(1,5,NULL),(1,6,NULL);
INSERT INTO enrollments(student_id,course_id,grade) VALUES
(2,1,NULL),(2,2,NULL),(2,3,NULL),(2,4,NULL),(2,5,NULL),(2,6,NULL);
SELECT * FROM enrollments;

CREATE TABLE assign(
student_id INT NOT NULL REFERENCES students(id),
lecturer_id INT NOT NULL REFERENCES lecturers(id),
PRIMARY KEY(student_id,lecturer_id)
);
INSERT INTO assign(student_id,lecturer_id) VALUES
(1,1),(1,2),(1,3),(1,4),(1,5),(2,4),(1,6),(2,7),(3,4),(5,6),(3,3),(4,4);
SELECT * FROM assign;

--error check
INSERT INTO departments(name) VALUES
('Computer Science'); --duplicated deparment name

INSERT INTO lecturers(full_name,email,salary) VALUES
('Aliyu Garba','garba@gmail.com',3000000.00); --a lecturer without department

INSERT INTO lecturers(full_name,email,salary,department_id) VALUES
('Amadu Garba','garba@gmail.com',-3000000.00,1);	--a lecturer with negative salary

INSERT INTO courses(course_code,title,lecturer_id) VALUES
('COSC211','Java Fundamental',10); --a course with a lecturer id that does not exist

INSERT INTO enrollments(student_id,course_id,grade) VALUES
(1,1,50);	--the same student enrolled in the same course twice

INSERT INTO enrollments(student_id,course_id,grade) VALUES
(3,1,150)	--a grade of 150















