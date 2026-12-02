# Online Bookstore Management System — SQL & Database Project

## Project Overview

This project implements a relational database and SQL analytics workflow for an **Online Bookstore Management System** using **MySQL**[cite: 1]. Acting in the role of a Junior Data Analyst, the solution models customers, book inventory, orders, and line-item order details to analyze purchasing behavior, inventory performance, and sales trends[cite: 1].

## Database Schema

The database is named `Online Bookstore` (use backticks `` `Online Bookstore` `` in MySQL queries due to the space in the name) and consists of four relational tables[cite: 1, 2]:

### `Customers`
Stores registered customer profiles[cite: 1].

| Column | Data Type | Constraints / Notes |
| :--- | :--- | :--- |
| `customer_id` | `INT` | Primary Key |
| `first_name` | `VARCHAR(50)` | — |
| `last_name` | `VARCHAR(50)` | — |
| `email` | `VARCHAR(100)` | — |
| `registration_date` | `DATE` | — |

### `Books`
Stores catalog and pricing details for available books[cite: 1].

| Column | Data Type | Constraints / Notes |
| :--- | :--- | :--- |
| `book_id` | `INT` | Primary Key *(listed as `book id` in spec)* |
| `title` | `VARCHAR(100)` | — |
| `author` | `VARCHAR(100)` | — |
| `genre` | `VARCHAR(50)` | — |
| `price` | `DECIMAL(10,2)` | — |

### `Orders`
Stores customer order headers and order dates[cite: 2].

| Column | Data Type | Constraints / Notes |
| :--- | :--- | :--- |
| `order_id` | `INT` | Primary Key |
| `customer_id` | `INT` | Foreign Key referencing `Customers(customer_id)` |
| `order_date` | `DATE` | — |

### `Order_Items`
Stores individual books and quantities within each order[cite: 2].

| Column | Data Type | Constraints / Notes |
| :--- | :--- | :--- |
| `order_item_id` | `INT` | Primary Key |
| `order_id` | `INT` | Foreign Key referencing `Orders(order_id)` *(listed as `order id` in spec)* |
| `book_id` | `INT` | Foreign Key referencing `Books(book_id)` *(listed as `book id` in spec)* |
| `quantity` | `INT` | — |

## Project Tasks & SQL Coverage

* **Task 1 — Database Creation & Table Management:** Create the `Online Bookstore` database and define all four tables with primary keys, foreign keys, and table relationships[cite: 2].
* **Task 2 — Data Insertion & Modification:** Populate at least 10 customers, 15 books across genres, 15 orders, and 20 order items; perform `UPDATE` and `DELETE` operations; and document differences between `DELETE`, `TRUNCATE`, and `DROP`[cite: 2].
* **Task 3 — Basic Data Retrieval (`SELECT`):** Query full and projected views of books, customers, and orders[cite: 2, 3].
* **Task 4 — Filtering (`WHERE`):** Filter books by price thresholds, genre, price range, and author; filter customers by registration date; and apply `AND`, `OR`, `NOT`, `IN`, `BETWEEN`, `LIKE`, and `IS NULL`[cite: 3].
* **Task 5 — Sorting & Limiting:** Sort books by price ascending/descending, retrieve the top 5 most expensive books, and list the 3 most recently registered customers[cite: 3].
* **Task 6 — Aggregates & `GROUP BY`:** Compute book counts, average/min/max prices, books sold per genre, orders per customer, total quantity sold, and filtered genre groups using `HAVING`[cite: 3].
* **Task 7 — SQL Joins:** Combine customer, order, and book records using `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and simulated `FULL OUTER JOIN` (`LEFT JOIN` + `UNION` + `RIGHT JOIN`), including inactive customers and unordered books[cite: 3].
* **Task 8 — Subqueries:** Use subqueries to compare prices against the average, find customers with orders, identify the highest-priced book, and find customers with above-average order counts.
* **Task 9 — Common Table Expressions (CTEs):** Build CTEs for books priced above ₹500, order counts per customer, and top 3 customers by order volume.

## Key Business Questions Addressed

1. Which genre has the highest number of books sold[cite: 4]?
2. Who are the top 3 customers based on the number of orders[cite: 4]?
3. Which are the 5 most expensive books in the bookstore[cite: 4]?
4. Which books have never been purchased[cite: 4]?
5. Which customers have registered but never placed an order[cite: 4]?
6. What is the total quantity of books sold[cite: 4]?
7. Which author has the highest number of books sold[cite: 4]?
8. Which genre contributes the highest sales volume[cite: 4]?

## Repository Structure
readme.md
sql_project.sql
├── analysis_queries.sql       # SELECT, WHERE, ORDER BY/LIMIT, GROUP BY, JOINs, subqueries & CTEs
├── business_analysis.md       # Answers and insights for the 8 business questions
└── screenshots/               # Query execution and output screenshots
