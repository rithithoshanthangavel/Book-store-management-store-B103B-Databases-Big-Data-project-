 
 use bookstore;
 
INSERT INTO publisher (name, country) VALUES
('Penguin House','USA'),
('Hachette Books','France'),
('Oxford Press','UK'),
('Kiwi Books','New Zealand');    

INSERT INTO author (name, country) VALUES
('George Orwell','UK'),
('J. K. Rowling','UK'),
('Paulo Coelho','Brazil'),
('Haruki Murakami','Japan'),
('Lena Hoffmann','Germany');      

INSERT INTO book (title, genre, price, publisher_id, author_id) VALUES
('1984','Fiction',9.99,1,1),
('Animal Farm','Fiction',7.50,1,1),
('Harry Potter 1','Fantasy',12.99,2,2),
('Harry Potter 2','Fantasy',13.50,2,2),
('The Alchemist','Fiction',10.00,3,3),
('Norwegian Wood','Romance',11.25,3,4),
('Kafka on the Shore','Fantasy',14.00,3,4),
('Brida','Romance',8.99,2,3),
('Short Stories','Fiction',6.00,1,2),
('Dreams of Paris','Romance',15.50,3,4);   

INSERT INTO customer (name, email) VALUES
('Alex Turner','alex@mail.com'),
('Maria Lopez','maria@mail.com'),
('Ben Carter','ben@mail.com'),
('Yuki Tanaka','yuki@mail.com'),
('Fatima Noor','fatima@mail.com'),
('Leo Martin','leo@mail.com'),
('Zoe Clark','zoe@mail.com');     

INSERT INTO orders (customer_id, order_date, status) VALUES
(1,'2025-01-10','Delivered'),
(1,'2025-02-14','Delivered'),
(2,'2025-02-20','Delivered'),
(3,'2025-03-01','Shipped'),
(4,'2025-03-05','Pending'),
(5,'2025-03-12','Delivered'),
(2,'2025-03-18','Cancelled'),
(6,'2025-04-02','Shipped'),
(3,'2025-04-10','Pending');

INSERT INTO order_item (order_id, book_id, quantity, unit_price) VALUES
(1,1,2,9.99),(1,3,1,12.99),
(2,5,1,10.00),
(3,2,3,7.50),(3,4,1,13.50),
(4,7,1,14.00),
(5,6,2,11.25),(5,8,1,8.99),
(6,1,1,9.99),(6,3,1,12.99),(6,5,2,10.00),
(7,4,1,13.50),
(8,7,1,14.00),(8,6,1,11.25),
(9,3,2,12.99);

-- orders 5, 7 and 9 have no payment
INSERT INTO payment (order_id, amount, pay_date, method) VALUES
(1,32.97,'2025-01-10','Card'),
(2,10.00,'2025-02-14','PayPal'),
(3,36.00,'2025-02-20','Card'),
(4,14.00,'2025-03-01','Cash'),
(6,42.98,'2025-03-12','Card'),
(8,25.25,'2025-04-02','PayPal');

