-- TASK-1
-- 2. Database Requirements 
CREATE DATABASE OnlineBookstore;
USE OnlineBookstore;

-- Table 1: Customers
CREATE TABLE customers (
	customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    registration_date DATE
    );

-- Table 2: Books
CREATE TABLE books(
	book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    genre VARCHAR(50),
    price DECIMAL(10,2)
    );
-- Table 3: Orders
CREATE TABLE orders(
	order_id INT PRIMARY KEY,
    customer_id INT,
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE ON UPDATE CASCADE,
    order_date DATE
    );
-- Table 4: Order_Items 
CREATE TABLE order_items(
	order_item_id INT PRIMARY KEY,
    order_id INT,
    FOREIGN KEY(order_id) REFERENCES orders(order_id) ON DELETE CASCADE ON UPDATE CASCADE,
    book_id INT,
    FOREIGN KEY(book_id) REFERENCES books(book_id),
    quantity int
    );
    
-- Task 2: Data Insertion and Modification 
-- 1. Insert at least 10 customers into the Customers table. 
INSERT INTO customers VALUES
(1, 'Rahul', 'Sharma', 'rahul@gmail.com', '2025-01-10'),
(2, 'Priya', 'Reddy', 'priya@gmail.com', '2025-01-15'),
(3, 'Amit', 'Kumar', 'amit@gmail.com', '2025-02-01'),
(4, 'Sneha', 'Patel', 'sneha@gmail.com', '2025-02-12'),
(5, 'Arjun', 'Verma', 'arjun@gmail.com', '2025-03-05'),
(6, 'Ananya', 'Rao', 'ananya@gmail.com', '2025-03-18'),
(7, 'Vikram', 'Singh', 'vikram@gmail.com', '2025-04-02'),
(8, 'Kavya', 'Nair', 'kavya@gmail.com', '2025-04-15'),
(9, 'Rohit', 'Mehta', 'rohit@gmail.com', '2025-05-01'),
(10, 'Divya', 'Krishna', 'divya@gmail.com', '2025-05-20');
SELECT * FROM customers;
-- 2. Insert at least 15 books belonging to different genres. 
INSERT INTO books VALUES
(101, 'The Alchemist', 'Paulo Coelho', 'Fiction', 299.00),
(102, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Autobiography', 350.00),
(103, 'Atomic Habits', 'James Clear', 'Self-Help', 450.00),
(104, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 399.00),
(105, 'Murder on the Orient Express', 'Agatha Christie', 'Mystery', 320.00),
(106, 'Sapiens', 'Yuval Noah Harari', 'History', 550.00),
(107, 'Clean Code', 'Robert C. Martin', 'Technology', 650.00),
(108, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 280.00),
(109, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 375.00),
(110, 'The Silent Patient', 'Alex Michaelides', 'Thriller', 425.00),
(111, 'The Origin of Species', 'Charles Darwin', 'Science', 500.00),
(112, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 600.00),
(113, 'Think and Grow Rich', 'Napoleon Hill', 'Motivation', 300.00),
(114, 'The Diary of a Young Girl', 'Anne Frank', 'Biography', 340.00),
(115, 'Introduction to Algorithms', 'Thomas H. Cormen', 'Education', 850.00);
SELECT * FROM books;
-- 3. Insert at least 15 orders. 
INSERT INTO orders VALUES
(1001, 1, '2025-06-01'),
(1002, 2, '2025-06-02'),
(1003, 3, '2025-06-03'),
(1004, 4, '2025-06-04'),
(1005, 5, '2025-06-05'),
(1006, 6, '2025-06-06'),
(1007, 7, '2025-06-07'),
(1008, 8, '2025-06-08'),
(1009, 9, '2025-06-09'),
(1010, 10, '2025-06-10'),
(1011, 1, '2025-06-11'),
(1012, 3, '2025-06-12'),
(1013, 5, '2025-06-13'),
(1014, 7, '2025-06-14'),
(1015, 9, '2025-06-15');
SELECT * FROM orders;
DELETE FROM orders
WHERE order_id=1010;
SELECT * FROM orders WHERE customer_id=10; -- removed data in this record for a customer who haven't purchased any book
-- 4. Insert at least 20 records into the Order_Items table. 
INSERT INTO order_items VALUES
(1, 1001, 101, 2),
(2, 1001, 103, 1),
(3, 1002, 102, 1),
(4, 1002, 104, 2),
(5, 1003, 105, 1),
(6, 1003, 107, 1),
(7, 1004, 106, 2),
(8, 1004, 108, 1),
(9, 1005, 109, 1),
(10, 1005, 110, 2),
(11, 1006, 111, 1),
(12, 1006, 112, 1),
(13, 1007, 113, 3),
(14, 1007, 115, 1),
(15, 1008, 114, 2),
(16, 1009, 101, 1),
(17, 1010, 103, 2),
(18, 1011, 107, 1),
(19, 1012, 112, 2),
(20, 1013, 115, 1);
SELECT * FROM order_items;
DELETE FROM order_items WHERE book_id=111; -- Deleted one record to keep one book unsold
-- 5. Update the price of a particular book. 
UPDATE books SET price=320 WHERE book_id=108;
-- 6. Update the email address of a customer. 
UPDATE customers SET email='amith123@gmail.com' WHERE customer_id=3;
-- 7. Delete a particular record from a table. 
DELETE FROM orders
WHERE order_id=1012;

-- 8. Demonstrate the difference between DELETE, TRUNCATE, and DROP. 
-- DELETE - used for deleting a particular record(s) from a table.
-- TRUNCATE - used to delete all records from a table while keeping the table.
-- DROP - used to delete an entire table from the database itself.

-- Task 3: Basic Data Retrieval (SELECT) 
-- 1. Display all books available in the bookstore. 
SELECT * FROM books;
-- 2. Display only the book title, author, and price.
SELECT title,author,price FROM books;
-- 3. Display all registered customers. 
SELECT * FROM customers;
-- 4. Retrieve the details of all orders.
SELECT * FROM orders;

-- Task 4: Filtering Data (WHERE Clause) 
-- 1. Find all books with a price greater than ₹500.
SELECT * FROM books WHERE price > 500;
-- 2. Find books belonging to the Fiction genre. 
SELECT * FROM books WHERE genre LIKE 'Fiction';
-- 3. Find customers who registered after a particular date. 
SELECT * FROM customers WHERE registration_date > '2025-03-15';
-- 4. Retrieve books whose prices are between ₹200 and ₹600. 
SELECT * FROM books WHERE price BETWEEN 200 AND 600;
-- 5. Find books written by a particular author. 
SELECT * FROM books WHERE author LIKE('A.P.J%');

-- Task 5: Sorting and Limiting 
-- 1. Display all books in ascending order of price.
SELECT * FROM books ORDER BY price ASC;
-- 2. Display all books in descending order of price. 
SELECT * FROM books ORDER BY price DESC;
-- 3. Find the top 5 most expensive books. 
SELECT * FROM books ORDER BY price DESC LIMIT 5;
-- 4. Display the 3 most recently registered customers. 
SELECT * FROM customers ORDER BY registration_date DESC LIMIT 3;

-- Task 6: Aggregate Functions and GROUP BY 
-- 1. Count the total number of books available. 
SELECT COUNT(book_id) Total_books FROM books;
-- 2. Calculate the average price of all books. 
SELECT AVG(price) avg_book_price FROM books;
-- 3. Find the minimum and maximum book prices. 
SELECT MIN(price) lowest, MAX(price) highest FROM books;
-- 4. Calculate the total number of books sold in each genre. 
SELECT genre,COUNT(book_id) books_sold FROM books GROUP BY genre;
-- 5. Count the total orders placed by each customer. 
SELECT customer_id,COUNT(order_id) orders FROM orders GROUP BY customer_id;
-- 6. Find the total quantity of books sold. 
SELECT SUM(quantity) books_sold FROM order_items;
-- 7. Display only those genres where more than 3 books have been sold using HAVING. 
SELECT b.genre,SUM(oi.quantity) AS total_books_sold
FROM books b
JOIN order_items oi
	ON b.book_id = oi.book_id
GROUP BY b.genre
HAVING SUM(oi.quantity) > 3;

-- Task 7: SQL Joins 
-- 1. Display each customer's name along with their order ID.
SELECT c.first_name,c.customer_id, o.order_id
FROM customers c
JOIN orders o
	ON c.customer_id=o.customer_id;
-- 2. Retrieve book titles along with their order IDs. 
SELECT b.title,oi.order_id
FROM books b
JOIN order_items oi
	ON b.book_id=oi.book_id;

-- 3. Display customer names and the books they have purchased. 
SELECT c.first_name customer_name,b.title book_purchased
FROM customers c
JOIN orders o
	ON c.customer_id=o.customer_id
JOIN order_items oi
	ON o.order_id=oi.order_id
JOIN books b
	ON oi.book_id=b.book_id;
-- 4. Display all customers, including those who have never placed an order. 
SELECT c.first_name customer,COUNT(o.order_id) orders_placed
FROM customers c
LEFT JOIN orders o
	ON c.customer_id=o.customer_id
    GROUP BY c.first_name;

-- 5. Display all books, including those that have never been ordered. 
SELECT b.title, SUM(oi.quantity) books_ordered
FROM books b
LEFT JOIN order_items oi
	ON b.book_id=oi.book_id
    GROUP BY b.title;


-- Task 8: Subqueries 
-- 1. Find books whose prices are greater than the average price of all books. 
SELECT title,price FROM books WHERE price > (SELECT AVG(price) FROM books);
-- 2. Find customers who have placed at least one order. 
SELECT customer_id,first_name FROM Customers
WHERE customer_id IN (
    SELECT customer_id FROM Orders
);
-- 3. Find the most expensive book using a subquery. 
SELECT title,price FROM books WHERE price=(SELECT MAX(price) FROM books);
-- 4. Find customers who have placed more orders than the average number of orders per customer.
SELECT c.customer_id,c.first_name,COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
	ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name
HAVING COUNT(o.order_id) >
(SELECT AVG(order_count)FROM(SELECT COUNT(order_id) AS order_count FROM orders
GROUP BY customer_id
    )AS customer_orders
);

-- Task 9: Common Table Expressions (CTEs) 
-- 1. Create a CTE to display books priced above ₹500.
WITH premium_books AS(
	SELECT title,price FROM books WHERE price>500
    )
    SELECT * FROM premium_books;
-- 2. Create a CTE to calculate the total orders placed by each customer. 
WITH customer_orders AS(
	SELECT customer_id,COUNT(order_id) orders_placed FROM orders GROUP BY customer_id
    )
    SELECT * FROM customer_orders ;
-- 3. Use a CTE to identify the top 3 customers based on their total number of orders. 
WITH customer_orders AS(
	SELECT customer_id,COUNT(order_id) orders_placed FROM orders GROUP BY customer_id
    )
    SELECT * FROM customer_orders ORDER BY orders_placed DESC LIMIT 3  ;
    

/* 4. FINAL BUSINESS ANALYSIS QUESTIONS
1. Which genre has the highest number of books sold? */
SELECT b.genre,SUM(oi.quantity) AS total_books_sold
FROM books b
JOIN order_items oi
	ON b.book_id = oi.book_id
GROUP BY b.genre
ORDER BY total_books_sold DESC
LIMIT 1;
/*This can be achieved by querying the data with joining the books and order_items tables with using GROUP BY on genre and ORDER BY total_orders(count) DESC sorts highest to 
lowest with LIMIT 1. */

-- 2. Who are the top 3 customers based on the number of orders?
SELECT c.customer_id,
       c.first_name,
       COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name
ORDER BY total_orders DESC
LIMIT 3;
/* Use orders table and COUNT(order_id) counts orders placed by each customer, group the customer_id using GROUP BY, ORDER BY total_orders in DESC highest to lowest, LIMIT 3 
returns top 3 customers. */

-- 3. Which are the 5 most expensive books in the bookstore?
SELECT book_id,title,author,price
FROM books
ORDER BY price DESC
LIMIT 5;
-- Using the books table, ORDER BY price DESC sorts the price column in highest to lowest, LIMIT 5 returns top 5 expensive books.

-- 4. Which books have never been purchased? 
SELECT b.book_id,
       b.title,
       b.author,
       b.price
FROM books b
LEFT JOIN order_items oi
ON b.book_id = oi.book_id
WHERE oi.book_id IS NULL;
/* LEFT JOIN returns all books from the books table. For books that were never ordered, the columns from order_items will be NULL. WHERE oi.book_id IS NULL filters out 
only those books with no purchases. */

-- 5. Which customers have registered but never placed an order?
SELECT c.customer_id,c.first_name,c.email,c.registration_date
FROM customers c
LEFT JOIN orders o
	ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
/* LEFT JOIN returns all customers, whether they have orders or not. Customers who never placed an order will have NULL values in the orders table columns.WHERE o.order_id IS NULL
filters only those customers. */
-- 6. What is the total quantity of books sold?
SELECT SUM(quantity) AS total_books_sold
FROM order_items;
-- Using the SUM function, we can aggregate the quantity column and return total quantity of books sold

-- 7. Which author has the highest number of books sold?
SELECT b.author,SUM(oi.quantity) AS total_books_sold
FROM books b
JOIN order_items oi
	ON b.book_id = oi.book_id
GROUP BY b.author
ORDER BY total_books_sold DESC
LIMIT 1;
/* By joining the books and order_items tables, and passing SUM(quantity) as total books sold, and using GROUP BY author and ORDER BY total books sold DESC with LIMIT 1 will give the author with
author with the highest number of books sold. */

-- 8. Which genre contributes the highest sales volume? 
SELECT b.genre,SUM(oi.quantity) AS sales_volume
FROM books b
JOIN order_items oi
	ON b.book_id = oi.book_id
GROUP BY b.genre
ORDER BY sales_volume DESC
LIMIT 1;
/*JOIN books and order_items, SUM(oi.quantity) calculates the total number of copies sold for each genre, GROUP BY genre groups the results genre-wise, ORDER BY sales_volume DESC ranks genres 
from highest to lowest sales volume, LIMIT 1 returns the genre with the highest sales volume. */
