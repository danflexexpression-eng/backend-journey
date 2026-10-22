--day 1: where basic

SELECT * FROM customers WHERE city = 'Lagos';
SELECT * FROM customers WHERE state <> 'Lagos';
SELECT name, price FROM products WHERE price > 10000;
SELECT name, price FROM products WHERE price <= 15000;
SELECT * FROM customers WHERE created_at >= '2026-07-01';

SELECT * FROM customers
WHERE gender = 'F';

SELECT * FROM products
WHERE stock < 30;

SELECT * FROM customers
WHERE state = 'Kano';

--day 2:combinning condition

SELECT * FROM customers
WHERE state = 'Lagos' AND gender = 'F';

SELECT * FROM customers 
WHERE state = 'Kano' OR state = 'Kaduna';

SELECT * FROM customers 
WHERE NOT state = 'Lagos';

SELECT * FROM customers 
WHERE state IN ('Lagos', 'Oyo', 'Enugu');

SELECT * FROM customers 
WHERE state NOT IN ('Lagos', 'Oyo');

SELECT name, price FROM products 
WHERE price BETWEEN 5000 AND 50000;

SELECT name, price, stock FROM products 
WHERE (price > 10000 OR stock > 100) AND category = 'Food';

SELECT name, price, stock FROM products 
WHERE (price > 10000 AND stock > 100) AND category = 'Food';

SELECT * FROM customers
WHERE gender = 'F' AND (city = 'Zaria' OR city = 'Kano');

SELECT * FROM products
WHERE price BETWEEN 5000 AND 20000;

SELECT * FROM customers
WHERE state <> 'Lagos' AND state <> 'Kano';

SELECT * FROM customers
WHERE NOT state = 'Lagos' AND NOT state = 'Kano';


--day 3: 

SELECT * FROM customers 
WHERE first_name LIKE 'A%';

SELECT * FROM customers
WHERE last_name LIKE '%a';

SELECT * FROM customers 
WHERE first_name ILIKE '%chi%';

SELECT * FROM customers 
WHERE phone LIKE '0803%';

SELECT * FROM customers 
WHERE first_name LIKE '_meka';

SELECT * FROM customers 
WHERE email IS NULL;

SELECT * FROM customers 
WHERE email IS NOT NULL;

SELECT * FROM customers 
WHERE email LIKE '%@example.com';

SELECT * FROM customers
WHERE last_name LIKE 'O%';

SELECT * FROM customers 
WHERE phone IS NULL;

SELECT * FROM products
WHERE name LIKE '%Oil%';

--day 4: sorting and limiting

SELECT first_name, last_name FROM customers ORDER BY last_name;

SELECT name, price FROM products ORDER BY price DESC;

SELECT first_name, state, city FROM customers ORDER BY state ASC, city ASC;

SELECT name, price FROM products ORDER BY price DESC LIMIT 3;

SELECT first_name, last_name FROM customers ORDER BY created_at DESC LIMIT 5;

SELECT first_name, last_name FROM customers ORDER BY last_name LIMIT 10 OFFSET 60;

SELECT DISTINCT state FROM customers;

SELECT DISTINCT state FROM customers ORDER BY state;

SELECT DISTINCT category FROM products;

SELECT * FROM products
ORDER BY price ASC
limit 5

SELECT * FROM customers
ORDER BY created_at ASC
limit 3

SELECT DISTINCT city,state FROM customers
WHERE state = 'Lagos'

--day 6:Review
SELECT  * FROM customers
WHERE state = 'Lagos' OR state = 'Kano'
ORDER BY last_name

SELECT * FROM products
WHERE price BETWEEN 5000 AND 50000
ORDER BY price DESC;

SELECT  * FROM customers
WHERE first_name ILIKE 'A%' AND email IS NOT NULL
ORDER BY first_name;

SELECT  * FROM customers
WHERE phone IS NULL
ORDER BY state;

SELECT  first_name,last_name, state FROM customers
ORDER BY created_at DESC 
LIMIT 5;

--day 7:mini test and commit

SELECT * FROM customers
WHERE state = 'Lagos'
AND first_name ILIKE 'C%'
ORDER BY last_name;

SELECT * FROM products
WHERE price BETWEEN 5000 AND 20000 AND stock > 50
ORDER BY price ASC;

SELECT first_name,last_name, state FROM customers
ORDER BY created_at DESC 
LIMIT 5;




