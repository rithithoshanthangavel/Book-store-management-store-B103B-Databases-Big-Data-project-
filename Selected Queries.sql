-- SELECTED QUERIES TO TEST THE DB

USE bookstore;

-- ---------- print all data ----------

SELECT * FROM publisher;
SELECT * FROM author;
SELECT * FROM book;
SELECT * FROM customer;
SELECT * FROM orders;
SELECT * FROM order_item;
SELECT * FROM payment;
 
-- Q1) books that cost 10 or more, most expensive first

SELECT book_id, title, genre, price FROM book WHERE price >= 10 ORDER BY price DESC;

-- Q2) how many books and the average price in each genre

SELECT genre, count(*) as total_books, round(avg(price), 2) as avg_price from book
group by genre;

-- Q3) fiction or fantasy books with price between 8 and 13

SELECT title, genre, price from book
where genre in ('Fiction', 'Fantasy') and price between 8 and 13;

-- Q4) inner join: book title with its author and publisher

SELECT b.title, a.name as author, p.name as publisher from book b
inner join author a on b.author_id = a.author_id
inner join publisher p on b.publisher_id = p.publisher_id;

-- Q5) Show every publisher and how many books they have (0 is ok)

SELECT p.name, count(b.book_id) as books from publisher p
left join book b on p.publisher_id = b.publisher_id
group by p.publisher_id, p.name;

-- Q6) show every customer with their orders, even if they never ordered

SELECT c.name, o.order_id, o.order_date, o.status from orders o
right join customer c on o.customer_id = c.customer_id;


-- Q7) Show the books that have cost more than the average book
SELECT title, price from book
where price > (SELECT avg(price) from book);

-- Q8) show the books that have  nobody ever ordered
SELECT title, genre from book b
where not exists (SELECT 1 from order_item oi where oi.book_id = b.book_id);

-- Q9) Create a view with book, author and publisher, then use it

CREATE VIEW v_book_details as
SELECT b.book_id, b.title, b.genre, b.price, a.name as author, p.name as publisher from book b
join author a on b.author_id = a.author_id
join publisher p on b.publisher_id = p.publisher_id;

SELECT * from v_book_details where genre = 'Fantasy';

-- Q10) Create a view of pending orders

CREATE VIEW v_pending_orders as
SELECT o.order_id, c.name as customer, o.order_date from orders o
join customer c on o.customer_id = c.customer_id
where o.status = 'Pending';

SELECT * from v_pending_orders;

-- Q11) create a procedure to  show books of one genre


DELIMITER //
CREATE PROCEDURE get_books_by_genre(in p_genre varchar(30))
begin
    SELECT title, price, author_id
    from book
    where genre = p_genre;
end //
DELIMITER ;

CALL get_books_by_genre('Romance');

-- Q12) Create an  index on genre and use explain 

CREATE INDEX idx_book_genre on book(genre);

SHOW INDEX from book;

EXPLAIN SELECT * from book where genre = 'Fantasy';

-- Q13) create a triagger where the quantity in an order item must be more than 0


DELIMITER //
CREATE TRIGGER trg_check_quantity
before insert on order_item
for each row
begin
    if new.quantity <= 0 then
        SIGNAL SQLSTATE '45000'
        SET message_text = 'quantity must be more than 0';
    end if;
end //
DELIMITER ;

SHOW TRIGGERS;




