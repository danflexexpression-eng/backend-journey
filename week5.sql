--day 1: INNER JOIN
/*
- A join reads rows from two tables together,
amthcing a foreign key to a primary key
-INNER JOIN keeps only the row that have a match on both sides
-ON states the matching rule, such as d.id = l.department_id
-Aliases (l,d) shorten tabled names, A column that 
that exixtx in both tables,like id, must be written with its alias,
or PostgresSQL report it ambigous
*/

SELECT l.full_name, d.name AS department
FROM lecturers l
INNER JOIN departments d 
ON d.id = l.department_id;

SELECT c.course_code, c.title, l.full_name AS lecturer
FROM courses c
INNER JOIN lecturers l 
ON l.id = c.lecturer_id;

SELECT COUNT(*) FROM courses;

SELECT COUNT(*) FROM courses c 
INNER JOIN lecturers l 
ON l.id = c.lecturer_id;

SELECT l.full_name, l.salary, d.name AS department
FROM lecturers l
INNER JOIN departments d 
ON d.id = l.department_id
WHERE l.salary > 1000000
ORDER BY l.salary DESC;

SELECT c.course_code, c.title, l.full_name AS lecturer, d.name AS department
FROM courses c
INNER JOIN lecturers l 
ON l.id = c.lecturer_id
INNER JOIN departments d 
ON d.id = l.department_id
ORDER BY c.course_code;

SELECT l.id, d.id, full_name FROM lecturers l
INNER JOIN departments d 
ON d.id = l.department_id;

SELECT * FROM enrollments
SELECT * FROM students
SELECT * FROM courses
SELECT * FROM lecturers
SELECT * FROM departments

SELECT * FROM invoices
SELECT * FROM customers

SELECT s.full_name,c.course_code,e.student_id,e.course_id
FROM enrollments e
INNER JOIN students s
ON s.id = e.student_id
INNER JOIN courses c
ON c.id = e.course_id
ORDER BY s.full_name;

SELECT l.id,l.full_name,d.name 
FROM lecturers l
INNER JOIN departments d
ON d.id = l.department_id
WHERE d.name = 'Computer Science'
ORDER BY l.full_name;

SELECT c.first_name,i.id AS invoice_id, i.invoice_date,i.status AS invoice_status, i.total AS total_cost
FROM invoices i 
INNER JOIN customers c
ON c.id = i.customer_id
ORDER BY c.first_name,i.id;

--day 2: OUTER(left,right,full) JOINS

/*
LEFT JOIN - unlike inner join, this keeps every row from left table
including matches from the right and where there is no match it says NULL

RIGHT JOIN - unlike inner join, this keeps every row from right table
including matches from the right and where there is no match it says NULL

FULL JOIN - keeps every row from both tables filling with NULL for non match

NOTE: the left table is the one written after FROM operation
*/

SELECT c.course_code, c.title, l.full_name AS lecturer
FROM courses c
LEFT JOIN lecturers l 
ON l.id = c.lecturer_id
ORDER BY c.course_code;

SELECT c.course_code, c.title
FROM courses c
LEFT JOIN lecturers l 
ON l.id = c.lecturer_id
WHERE l.id IS NULL;

SELECT s.id, s.full_name
FROM students s
LEFT JOIN enrollments e 
ON e.student_id = s.id
WHERE e.student_id IS NULL;

SELECT c.course_code, l.full_name AS lecturer
FROM lecturers l
RIGHT JOIN courses c 
ON c.lecturer_id = l.id
ORDER BY c.course_code;

BEGIN;
INSERT INTO departments (name) 
VALUES ('Physics');
SELECT d.name AS department, l.full_name AS lecturer
FROM departments d 
FULL JOIN lecturers l 
ON l.department_id = d.id
ORDER BY d.name;
ROLLBACK;

select * from courses
select * from enrollments
select * from students
select * from lecturers
select * from assign

--courses assigned to no student
SELECT c.id, c.course_code, c.title
FROM courses c
LEFT JOIN enrollments e
ON c.id = e.course_id
WHERE e.course_id IS NULL
ORDER BY  c.course_code;

--customer with no invoice
SELECT c.id AS customers_id, CONCAT(c.first_name,' ', c.last_name) AS full_name
FROM customers c
LEFT JOIN invoices i
ON  i.customer_id = c.id
WHERE i.customer_id IS NULL
ORDER BY full_name;

--lecturer with no student
SELECT l.id AS lecturer_id, l.full_name, l.department_id
FROM lecturers l
LEFT JOIN assign a
ON  a.lecturer_id = l.id
WHERE a.lecturer_id IS NULL
ORDER BY full_name;

--student with no lecturer
SELECT s.id AS student_id, s.full_name,s.enrolled_on
FROM students s
LEFT JOIN assign a
ON  a.student_id = s.id
WHERE a.student_id IS NULL
ORDER BY s.full_name;

--checking total customer against does with invoice
SELECT
  (SELECT COUNT(*) FROM customers) AS all_customers,
  (SELECT COUNT(DISTINCT customer_id) FROM invoices) AS with_invoices;


-- DAY 3: JOINS AND GROUP BY

-- Courses per lecturer, including lecturers with none (count a right-table column)
SELECT l.full_name, COUNT(c.id) AS courses
FROM lecturers l
LEFT JOIN courses c ON c.lecturer_id = l.id
GROUP BY l.id, l.full_name
ORDER BY courses DESC, l.full_name;
 
-- Same query with COUNT(*): a lecturer with no courses shows 1, not 0
SELECT l.full_name, COUNT(*) AS wrong_count
FROM lecturers l
LEFT JOIN courses c ON c.lecturer_id = l.id
GROUP BY l.id, l.full_name
ORDER BY l.full_name;
 
-- Students per course
SELECT c.course_code, COUNT(e.student_id) AS students
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.course_code
ORDER BY students DESC, c.course_code;
 
-- Lecturers and average salary per department
SELECT d.name AS department,
       COUNT(l.id) AS lecturers,
       ROUND(AVG(l.salary), 2) AS avg_salary
FROM departments d
LEFT JOIN lecturers l ON l.department_id = d.id
GROUP BY d.id, d.name
ORDER BY d.name;
 
-- Customers billed more than 20000
SELECT c.first_name, COUNT(i.id) AS invoices, SUM(i.total) AS total_billed
FROM customers c
INNER JOIN invoices i ON i.customer_id = c.id
GROUP BY c.id, c.first_name
HAVING SUM(i.total) > 20000
ORDER BY total_billed DESC;
 
-- Amount paid per invoice (COALESCE turns NULL into 0)
SELECT i.id AS invoice_id, i.total, COALESCE(SUM(p.amount), 0) AS paid
FROM invoices i
LEFT JOIN payments p ON p.invoice_id = i.id
GROUP BY i.id, i.total
ORDER BY i.id;
 
-- My own: number of invoices per customer, including customers with none
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(i.id) AS invoices
FROM customers c
LEFT JOIN invoices i ON i.customer_id = c.id
GROUP BY c.id, customer_name
ORDER BY invoices DESC, customer_name;
 
-- My own (fixed): payments and totals per method. Group by method only.
SELECT method AS payment_method,
       COUNT(*) AS payments,
       SUM(amount) AS amount_paid_via_method
FROM payments
GROUP BY method
ORDER BY amount_paid_via_method DESC;
 
 
-- DAY 4: SUBQUERIES AND CTEs

-- Products priced above the average price
SELECT name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;
 
-- Customers who have invoices (subquery with IN)
SELECT id, first_name
FROM customers
WHERE id IN (SELECT customer_id FROM invoices);
 
-- Customers with no invoices (NOT EXISTS). Expect 62 rows.
SELECT id, first_name
FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM invoices i WHERE i.customer_id = c.id);
 
-- The NOT IN trap: the first returns a row, the second returns nothing
SELECT 'row appears' WHERE 1 NOT IN (2, 3);
SELECT 'row appears' WHERE 1 NOT IN (2, NULL);
 
-- CTE: customers billed more than the average customer
WITH customer_totals AS (
    SELECT customer_id, SUM(total) AS billed
    FROM invoices
    GROUP BY customer_id
)
SELECT c.first_name, ct.billed
FROM customer_totals ct
JOIN customers c ON c.id = ct.customer_id
WHERE ct.billed > (SELECT AVG(billed) FROM customer_totals)
ORDER BY ct.billed DESC;
 
-- My own: courses whose lecturer earns above the average lecturer salary
SELECT c.id AS course_id, c.course_code,
       l.full_name AS lecturer_full_name, l.salary AS lecturer_salary
FROM courses c
JOIN lecturers l ON c.lecturer_id = l.id
WHERE l.salary > (SELECT AVG(salary) FROM lecturers)
ORDER BY l.full_name;
 
-- My own (fixed): invoices that have no payments. Expect invoices 4 and 5.
SELECT i.id AS invoice_id, i.customer_id, i.total
FROM invoices i
WHERE NOT EXISTS (SELECT 1 FROM payments p WHERE p.invoice_id = i.id)
ORDER BY i.id;
 
-- Same result with LEFT JOIN and IS NULL
SELECT i.id AS invoice_id, i.customer_id, i.total
FROM invoices i
LEFT JOIN payments p ON p.invoice_id = i.id
WHERE p.id IS NULL
ORDER BY i.id;
 
 

-- DAY 5: SELF JOIN AND PRACTICE
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    manager_id INTEGER REFERENCES employees(id)
);
 
INSERT INTO employees (full_name, manager_id) VALUES
('Amina Bello', NULL),
('Chidi Okafor', 1),
('Tunde Adeyemi', 1),
('Ngozi Eze', 2),
('Musa Ibrahim', 2);
 
SELECT * FROM employees;
 
-- Self join: each employee with their manager (Amina has none, so LEFT JOIN)
SELECT e.full_name AS employee, m.full_name AS manager
FROM employees e
LEFT JOIN employees m ON m.id = e.manager_id
ORDER BY e.id;
 
-- Direct reports per manager
SELECT m.full_name AS manager, COUNT(e.id) AS direct_reports
FROM employees m
LEFT JOIN employees e ON e.manager_id = m.id
GROUP BY m.id, m.full_name
ORDER BY direct_reports DESC, m.full_name;
 
-- Courses that nobody is enrolled in
SELECT c.id, c.course_code, c.title
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
WHERE e.course_id IS NULL
ORDER BY c.course_code;
 
-- Customers with no invoices
SELECT c.id, CONCAT(c.first_name, ' ', c.last_name) AS full_name
FROM customers c
LEFT JOIN invoices i ON i.customer_id = c.id
WHERE i.customer_id IS NULL
ORDER BY full_name;
 
-- OFFLINE TASK (these use the assign table: assign(student_id, lecturer_id))
 
-- Students with their assigned lecturers
SELECT s.full_name AS student_name, s.enrolled_on AS enrolled_date,
       l.id AS lecturer_id, l.full_name AS lecturer_name,
       l.department_id AS department
FROM assign a
JOIN students s ON a.student_id = s.id
JOIN lecturers l ON a.lecturer_id = l.id
ORDER BY s.full_name, l.full_name;
 
-- Students not assigned to a lecturer (start from students, not from assign)
SELECT s.id, s.full_name
FROM students s
LEFT JOIN assign a ON a.student_id = s.id
WHERE a.lecturer_id IS NULL;
 
-- Top 5 customers billed over 30000
SELECT CONCAT(c.first_name, ' ', c.last_name) AS full_name,
       COUNT(i.id) AS number_of_invoices,
       SUM(i.total) AS total_billed
FROM invoices i
JOIN customers c ON c.id = i.customer_id
GROUP BY c.id, c.first_name, c.last_name
HAVING SUM(i.total) > 30000
ORDER BY total_billed DESC
LIMIT 5;
 
-- Suppliers and the products they supply, with totals
SELECT s.name AS supplier_name,
       p.category,
       COUNT(*) AS products_supplied,
       SUM(p.stock) AS total_stock
FROM supplier_products sp
JOIN supplier s ON s.id = sp.supplier_id
JOIN products p ON p.id = sp.product_id
GROUP BY s.id, s.name, p.category
ORDER BY s.name, p.category;
 
-- Departments that have no lecturers
SELECT d.id, d.name
FROM departments d
WHERE NOT EXISTS (SELECT 1 FROM lecturers l WHERE l.department_id = d.id);
 
--day 6: review amd test

--Every course with its lecturer’s name and the lecturer’s department name, sorted by course code.
SELECT c.course_code,l.full_name AS lecturer_name,d.name AS department_name
FROM courses c 
JOIN lecturers l
ON c.lecturer_id = l.id
JOIN departments d
ON l.department_id = d.id
ORDER BY c.course_code;

--Every lecturer with the number of courses they teach, including lecturers with none.
SELECT l.full_name AS lecturer_name, COUNT(c.lecturer_id) AS number_of_courses
FROM courses c 
RIGHT JOIN lecturers l
ON c.lecturer_id = l.id
GROUP BY lecturer_name
ORDER BY number_of_courses;

--Students who are not enrolled in any course.
SELECT s.id AS student_id, s.full_name AS student_name
FROM students s
LEFT JOIN enrollments e 
ON e.student_id = s.id
WHERE e.student_id IS NULL
ORDER BY s.id;

--Customers whose total billed is above the average total billed per customer
WITH customer_totals AS (
    SELECT customer_id, SUM(total) AS billed
    FROM invoices
    GROUP BY customer_id
)
SELECT CONCAT(c.first_name, ' ', c.last_name) AS full_name,
       ct.billed AS total_billed
FROM customer_totals ct
JOIN customers c 
ON c.id = ct.customer_id
WHERE ct.billed > (SELECT AVG(billed) FROM customer_totals)
ORDER BY ct.billed DESC;

--Every invoice with its total, the amount paid, and the balance remaining
SELECT i.id AS invoice_id, i.total AS total_billed, 
COALESCE(SUM(p.amount), 0) AS amount_paid, 
i.total - COALESCE(SUM(p.amount), 0) AS balance_remaining
FROM invoices i
LEFT JOIN payments p
ON i.id = p.invoice_id
GROUP BY i.id,i.total
ORDER by i.id;

--day 7: mini test

--Every lecturer with their department name and the number of courses they teach, including lecturers with none.
SELECT l.id AS lecturer_id, l.full_name AS lecturer_name, d.name AS department_name, COUNT(c.id) AS number_of_courses
FROM lecturers l
JOIN departments d 
ON d.id = l.department_id
LEFT JOIN courses c 
ON c.lecturer_id = l.id
GROUP BY l.id, l.full_name, d.name
ORDER BY l.full_name;

--Departments that have no lecturers.
  BEGIN;
  INSERT INTO departments (name) VALUES ('fine & applied Art'),('Economy');
  --main query
  SELECT d.id AS department_id, d.name AS department_name
	FROM departments d
	WHERE NOT EXISTS (SELECT 1 FROM lecturers l WHERE l.department_id = d.id)
	ORDER BY d.id;
	
  COMMIT; --added on purpose

--Every student with the number of courses they are enrolled in, including students with none.
 SELECT s.id AS student_id, s.full_name AS student_name, COUNT(e.student_id) AS number_of_courses
 FROM students s 
 LEFT JOIN enrollments e
 ON s.id = e.student_id
 GROUP BY s.id,s.full_name
 ORDER BY s.id;

--Courses that no student is enrolled in.
SELECT c.id AS course_id, c.course_code
FROM courses c
LEFT JOIN enrollments e
ON c.id = e.course_id
WHERE e.course_id IS NULL
ORDER BY c.id;
--or
 SELECT c.id AS course_id, c.course_code
	FROM courses c
	WHERE NOT EXISTS (SELECT 1 FROM enrollments e WHERE e.course_id = c.id)
	ORDER BY c.id;

--Invoices that are not fully paid, with the customer’s full name, total, amount paid, and balance, showing only balance above 0.
SELECT i.id AS invoice_id, CONCAT(c.first_name,' ', c.last_name) AS customer_full_name ,i.total AS total_billed, 
COALESCE(SUM(p.amount), 0) AS amount_paid, i.total - COALESCE(SUM(p.amount), 0) AS balance_remaining
FROM invoices i
LEFT JOIN payments p
ON i.id = p.invoice_id
JOIN customers c
ON c.id = i.customer_id
GROUP BY i.id,i.total,customer_full_name
HAVING i.total - COALESCE(SUM(p.amount), 0) > 0
ORDER by i.id;

--The number of customers with no invoices, using NOT EXISTS.
SELECT COUNT(*) AS customer_without_invoice 
	FROM customers c
	WHERE NOT EXISTS (SELECT 1 FROM invoices i WHERE i.customer_id = c.id);

