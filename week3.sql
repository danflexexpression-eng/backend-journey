--day1: Aggregate functions
/*
takes many rows and retrurn one answer
-COUNT
-SUM
-AVG
-MIN
-MAX
*/
SELECT COUNT(*) FROM customers;
SELECT COUNT(email) FROM customers;
SELECT COUNT(*) FROM customers WHERE state = 'Lagos';
SELECT SUM(stock) FROM products;
SELECT AVG(price) FROM products;
SELECT MIN(price), MAX(price) FROM products;
SELECT COUNT(*) AS total_products, AVG(price) AS average_price FROM products;
SELECT ROUND(AVG(price), 2) AS average_price FROM products;

SELECT COUNT(*) FROM customers WHERE gender = 'F';
SELECT COUNT(*) FROM customers WHERE gender = 'M';

SELECT MAX(price) AS max_food_price FROM products
WHERE category = 'Food';

SELECT SUM(stock) AS total_stock FROM products
WHERE price > 10000;

SELECT ROUND(AVG(stock),2) AS total_stock FROM products
WHERE price > 10000;


--day 2:GROUP BY
/*
splits row into groups, one group per distinct 
value and runs aggregate on each group
and u get one answer per group
*/

SELECT state,city, COUNT(*) AS total_customers
FROM customers GROUP BY state,city
ORDER BY state ASC, city ASC;


SELECT state,COUNT(*) AS total_customers
FROM customers GROUP BY state;

SELECT state,COUNT(*) AS total_customers
FROM customers GROUP BY state
ORDER BY total_customers;

SELECT gender,COUNT(*) AS total
FROM customers GROUP BY gender;

SELECT category,COUNT(*) AS total_products
FROM products GROUP BY category;


SELECT category,SUM(stock) AS total_stocks
FROM products GROUP BY category
ORDER BY category;

SELECT category,ROUND(AVG(price),2) AS average_products_price
FROM products GROUP BY category;

SELECT category,MIN(price) AS minimum_products_price, 
MAX(price) AS maximum_products_price
FROM products GROUP BY category;

SELECT state,gender,COUNT(*) AS total
FROM customers GROUP BY state,gender
ORDER BY state ASC,gender DESC;

SELECT state,CONCAT(first_name,' ',last_name) AS full_name, 
COUNT(*) AS total
FROM customers GROUP BY state,full_name
ORDER BY full_name;


SELECT city, COUNT(*) AS total
FROM customers GROUP BY city
ORDER BY city;

SELECT category,ROUND(SUM(price*stock),2) AS sum_price_stock
FROM products GROUP BY category
ORDER BY sum_price_stock DESC;


SELECT state,COUNT(*) AS total
FROM customers 
GROUP by state
ORDER BY total DESC
LIMIT 5;

--day 3:HAVING
/*
WHERE filters row before grouping
HAVING filters groups after grouping
it can use COUNT(*)
the order
-FROM
-WHERE
-GROUP BY
-HAVING
-ORDER BY
-LIMIT
*/

SELECT state,COUNT(*) AS total_customers
FROM customers GROUP BY state
HAVING COUNT(*)> 3
ORDER BY total_customers DESC;

SELECT state,COUNT(*) AS total_customers
FROM customers GROUP BY state
HAVING COUNT(*)>=5
ORDER BY total_customers DESC;

SELECT category,ROUND(AVG(price),2) AS average_products_price
FROM products GROUP BY category
HAVING AVG(price) > 10000;

SELECT category,ROUND(SUM(price*stock),2) AS sum_price_stock
FROM products GROUP BY category
HAVING SUM(price * stock)>2500000
ORDER BY sum_price_stock DESC;

SELECT state, COUNT(*) AS total
FROM customers WHERE gender = 'F'
GROUP BY state HAVING COUNT(*)>1
ORDER BY total DESC;

SELECT city,COUNT(*) AS total
FROM customers 
GROUP by city
HAVING COUNT(*)> 2
ORDER BY total ASC;

SELECT category, COUNT(*) AS total
FROM products GROUP BY category
HAVING COUNT(*) > 2
ORDER BY total ASC;

SELECT state, COUNT(*) AS total
FROM customers GROUP BY state 
HAVING COUNT(*) = 1
ORDER BY total DESC;

--day 4: UPDATE AND DELETE

/*
	-UPDATE SYNTAX
	UPDATE table SET column = value WHERE condition;
	-this changes matching rows

	-DELETE SYNTAX
	DELETE FROM table WHERE condition;
	-this removes matching rows
*/

--CREATING clone of our tables
CREATE TABLE customers_clone AS SELECT * FROM customers;
CREATE TABLE products_clones AS SELECT * FROM products;

 --BEST PRCTICE SELECT FIRST BEFORE PERFORMING DELETE OR UPDATE OPERATIONS
   
SELECT * FROM products_clone WHERE category = 'Food'; --SELECT FIRST
UPDATE products_clone SET price = price * 1.10 WHERE category = 'Food'; --UPDATE
SELECT * FROM products_clone WHERE category = 'Food';  --VIEW UPDATED RESULT

SELECT * FROM customers_clone WHERE email IS NULL;	 --SELECT FIRST
UPDATE customers_clone SET email = 'unknown@example.com' WHERE email IS NULL;	--UPDATE

SELECT COUNT(*) FROM customers_clone WHERE state = 'Gombe';	--SELECT FIRST
DELETE FROM customers_clone WHERE state = 'Gombe';	--DELETE
SELECT COUNT(*) FROM customers_clone;	 --VIEW DELETED RESULT

--tyring transcation operation
BEGIN;
DELETE FROM products_clones;
SELECT COUNT(*) FROM products_clones;
ROLLBACK;

SELECT * FROM products_clones;
UPDATE products_clones SET stock = 0 WHERE name = 'Laptop Bag';
SELECT * FROM products_clones WHERE name = 'Laptop Bag' AND stock = 0;

SELECT id,first_name,state,city FROM customers_clone;
UPDATE customers_clone SET city = 'Ikeja' WHERE state = 'Lagos' AND id = 64;
SELECT id,first_name,state,city FROM customers_clone WHERE id = 64;

SELECT * FROM products_clones;
DELETE FROM products_clones WHERE name = 'laptop' AND price < 200000;
SELECT * FROM products_clones;

SELECT c.id,c.first_name,c.city AS current_city, k.city AS clone_city
FROM customers c
JOIN customers_clone k ON k.id = c.id
WHERE c.state = 'Lagos'
ORDER BY c.id


BEGIN;
UPDATE customers SET city = 'Banana Island' WHERE id = 63;
SELECT id,first_name,state,city FROM customers WHERE id =63;
COMMIT;

SELECT c.id,c.first_name,c.city FROM customers c WHERE state = 'Lagos';

--day5:practice session

SELECT state,COUNT(*) AS total FROM customers
GROUP BY state
HAVING COUNT(*) >= 3
ORDER BY total DESC;

SELECT category, ROUND(AVG(price),2) AS average_price 
FROM products GROUP BY category
HAVING AVG(price) > 10000
ORDER BY average_price DESC;

SELECT category,SUM(stock) AS total_stock_category
FROM products WHERE price > 5000
GROUP BY category
ORDER BY total_stock_category DESC;

SELECT city,COUNT(*) AS total 
FROM customers GROUP BY city
ORDER BY total DESC
LIMIT 3;

SELECT gender,state,COUNT(*) AS total
FROM customers WHERE gender = 'F'
GROUP BY gender,state
HAVING COUNT(*) >=2
ORDER BY total DESC;

SELECT state, COUNT(*) AS total
FROM customers WHERE gender = 'M' AND phone IS NOT NULL AND email IS NOT NULL
GROUP BY state
HAVING COUNT(*) >=2
ORDER BY total DESC
LIMIT 5;

--day 6: from memory

SELECT COUNT(*) FROM customers
WHERE email IS NOT NULL;

SELECT state,COUNT(*) AS total
FROM customers 
GROUP BY state
HAVING COUNT(*)>=2
ORDER BY total DESC;

SELECT category,
MAX(price) AS max_price, 
MIN(price) AS min_price, 
ROUND(AVG(price),2) AS average_price
FROM products 
GROUP BY category
ORDER BY category ASC;

SELECT category,
SUM(stock) AS total
FROM products
GROUP BY category
ORDER BY total DESC
LIMIT 3;

BEGIN;
SELECT * FROM customers_clone;
UPDATE customers_clone SET city = 'Igboru' 
WHERE id = 22 AND state = 'Anambra';
SELECT * FROM customers_clone
WHERE id = 22;
ROLLBACK;

-=day 7: another trial sesssion

SELECT COUNT(*) AS total_customers_phone FROM customers
WHERE phone IS NOT NULL;

SELECT state,COUNT(city) AS total
FROM customers 
GROUP BY state
HAVING COUNT(city) >= 3
ORDER BY total DESC;

SELECT city,COUNT(*) AS total
FROM customers 
GROUP BY city
HAVING COUNT(*) >= 3
ORDER BY total DESC;

SELECT category,SUM(stock) AS stock_sum,ROUND(AVG(price),2) AS average_price
FROM products pr
GROUP BY category
HAVING SUM(stock) > 50
ORDER BY average_price DESC;

BEGIN;
SELECT * FROM customers_clone;
DELETE FROM customers_clone WHERE state = 'Lagos';
SELECT COUNT(*) FROM customers_clone;
ROLLBACK;
SELECT COUNT(*) FROM customers_clone;





