# Bookstore Management Database

**Module:** B103 Databases & Big Data (Individual Project)
**University:** Gisma University of Applied Sciences
**Student:** [Your Full Name] | **Student ID:** [Your ID]
**Video demonstration:** [Paste video link here]

---

## About the Project

This project is a relational database built in **MySQL** to manage the main operations of a bookstore. It stores and connects data about publishers, authors, books, customers, orders, order items and payments, so that information can be stored, retrieved and managed accurately.

The domain is an **e-commerce platform** (products, customers, orders and payments) applied to a bookstore.

## Objectives

- Design a clear schema and describe it with an ER diagram.
- Apply normalization (Third Normal Form) to avoid duplicate data.
- Link tables with primary and foreign keys.
- Protect data quality with `NOT NULL`, `UNIQUE` and `DEFAULT` constraints.
- Retrieve data with filters, aggregations, joins and subqueries.
- Use views, a stored procedure, an index and a trigger.

## Database Design

The database has 7 tables:

| Table | Main columns |
|---|---|
| `publisher` | publisher_id, name, country |
| `author` | author_id, name, country |
| `book` | book_id, title, genre, price, publisher_id, author_id |
| `customer` | customer_id, name, email |
| `orders` | order_id, customer_id, order_date, status |
| `order_item` | item_id, order_id, book_id, quantity, unit_price |
| `payment` | payment_id, order_id, amount, pay_date, method |

> The table is named `orders` because `ORDER` is a reserved word in SQL.

**Relationships**

| Relationship | Type |
|---|---|
| Publisher to Book | 1:N |
| Author to Book | 1:N |
| Customer to Orders | 1:N |
| Orders to Order_item | 1:N |
| Book to Order_item | 1:N |
| Orders to Payment | 1:1 |

The ER diagram is included in the project report (and in the `docs` folder, if you add it).

## Normalization

The database is in **3NF**. Author and publisher details are stored in their own tables, not inside `book`. Customer details are stored in `customer`, not inside `orders`. The `unit_price` in `order_item` keeps the price at the time of the order, so old orders do not change if a book's price changes later.

## Repository Files

| File | Description |
|---|---|
| `Creation.sql` | Creates the `bookstore` database and all tables with keys and constraints |
| `Inseration.sql` | Inserts the sample data into every table |
| `Selected_Queries.sql` | Test queries, views, procedure, index and trigger |

## How to Run

Requirements: MySQL Server and MySQL Workbench (or the MySQL command line).

Run the files **in this order**, because the tables must exist before data is inserted:

1. `Creation.sql`
2. `Inseration.sql`
3. `Selected_Queries.sql`

From the command line:

```bash
mysql -u root -p < Creation.sql
mysql -u root -p < Inseration.sql
mysql -u root -p < Selected_Queries.sql
```

Or open each file in MySQL Workbench and click the lightning bolt (Execute) button.

## Sample Data

The sample data has 4 publishers, 5 authors, 10 books, 7 customers, 9 orders, 15 order items and 6 payments. Some of it is deliberate so the joins can be tested: one publisher has no books, one customer has no orders, and some orders have no payment.

## Queries and Features

| # | What it demonstrates |
|---|---|
| Print all data | `SELECT *` on every table |
| Q1 | Filtering and sorting (books priced 10 or more) |
| Q2 | Aggregation with `GROUP BY` (count and average price per genre) |
| Q3 | `IN` and `BETWEEN` filters |
| Q4 | `INNER JOIN` (book, author and publisher) |
| Q5 | `LEFT JOIN` (every publisher with book count) |
| Q6 | `RIGHT JOIN` (every customer with their orders) |
| Q7 | Subquery (books above the average price) |
| Q8 | `NOT EXISTS` (books never ordered) |
| Q9 | View `v_book_details` |
| Q10 | View `v_pending_orders` |
| Q11 | Stored procedure `get_books_by_genre` |
| Q12 | Index `idx_book_genre` with `SHOW INDEX` and `EXPLAIN` |
| Q13 | Trigger `trg_check_quantity` (quantity must be more than 0) |

## Challenges and Solutions

- **Planning the tables:** Drawing the ER diagram first made the primary keys and relationships clear.
- **Syntax errors:** Most errors were a missing comma or bracket, and the error messages showed where to fix them.
- **Procedure already exists:** Fixed by adding `DROP PROCEDURE` before `CREATE PROCEDURE`.
- **Duplicate entry errors:** The `UNIQUE` constraint blocked repeated inserts, which is the intended behavior.

## Future Work

- Test with larger sets of books, customers and orders.
- Build a simple form so staff can use the database without writing SQL.
- Add a stock column and a trigger that reduces stock when an order is placed.
- Store customer addresses and book reviews.

## Project Links

- **Report:** submitted as PDF on Canvas
- **Video demonstration:** [Paste video link here]
- **GitHub repository:** [Paste repository link here]
