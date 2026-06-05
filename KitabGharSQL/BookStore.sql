create database Kitab_Ghar;
Query OK, 1 row affected (0.12 sec)

mysql> use Kitab_Ghar;
Database changed
mysql> -- 1. Creating Authors table and inserting values into the table
mysql> CREATE TABLE Authors (
    -> author_id INT AUTO_INCREMENT PRIMARY KEY,
    -> author_name VARCHAR(100) NOT NULL,
    -> bio TEXT
    -> );
Query OK, 0 rows affected (0.11 sec)

mysql> INSERT INTO Authors (author_name, bio) VALUES
    -> ('Chetan Bhagat', 'Indian author known for 5 Point Someone.'),
    -> ('Arundhati Roy', 'Winner of the Man Booker Prize.'),
    -> ('R.K. Narayan', 'Creator of Malgudi Days.'),
    -> ('Amish Tripathi', 'Known for the Shiva Trilogy.');
Query OK, 4 rows affected (0.03 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> select * from Authors;
+-----------+----------------+------------------------------------------+
| author_id | author_name    | bio                                      |
+-----------+----------------+------------------------------------------+
|         1 | Chetan Bhagat  | Indian author known for 5 Point Someone. |
|         2 | Arundhati Roy  | Winner of the Man Booker Prize.          |
|         3 | R.K. Narayan   | Creator of Malgudi Days.                 |
|         4 | Amish Tripathi | Known for the Shiva Trilogy.             |
+-----------+----------------+------------------------------------------+
4 rows in set (0.01 sec)

mysql> -- 2. Creating Genres table and inserting values into the table
mysql> CREATE TABLE Genres (
    -> genre_id INT AUTO_INCREMENT PRIMARY KEY,
    -> genre_name VARCHAR(50) NOT NULL
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> INSERT INTO Genres (genre_name) VALUES
    -> ('Fiction'), ('Mythology'), ('History'), ('Romance');
Query OK, 4 rows affected (0.01 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> select * from Genres;
+----------+------------+
| genre_id | genre_name |
+----------+------------+
|        1 | Fiction    |
|        2 | Mythology  |
|        3 | History    |
|        4 | Romance    |
|        5 | Fiction    |
|        6 | Mythology  |
|        7 | History    |
|        8 | Romance    |
+----------+------------+
8 rows in set (0.00 sec)

mysql> -- 3. Creating Customers table and inserting values into the table
mysql> CREATE TABLE Customers (
    -> customer_id INT AUTO_INCREMENT PRIMARY KEY,
    -> name VARCHAR(100),
    -> email VARCHAR(100) UNIQUE,
    -> city VARCHAR(50),
    -> join_date DATE
    -> );
Query OK, 0 rows affected (0.08 sec)

mysql> INSERT INTO Customers (name, email, city, join_date) VALUES
    -> ('Aarav Sharma', 'aarav@gmail.com', 'Mumbai', '2023-01-10'),
    -> ('Diya Patel', 'diya.p@yahoo.com', 'Ahmedabad', '2023-02-15'),
    -> ('Vihaan Reddy', 'vihaan.r@outlook.com', 'Hyderabad', '2023-03-20'), 
    -> ('Ananya Gupta', 'ananya.g@gmail.com', 'Delhi', '2023-04-05');
Query OK, 4 rows affected (0.01 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> select * from Customers;
+-------------+--------------+----------------------+-----------+------------+
| customer_id | name         | email                | city      | join_date  |
+-------------+--------------+----------------------+-----------+------------+
|           1 | Aarav Sharma | aarav@gmail.com      | Mumbai    | 2023-01-10 |
|           2 | Diya Patel   | diya.p@yahoo.com     | Ahmedabad | 2023-02-15 |
|           3 | Vihaan Reddy | vihaan.r@outlook.com | Hyderabad | 2023-03-20 |
|           4 | Ananya Gupta | ananya.g@gmail.com   | Delhi     | 2023-04-05 |
+-------------+--------------+----------------------+-----------+------------+
4 rows in set (0.00 sec)

mysql> -- 4. Creating Books table and inserting values into the table
mysql> CREATE TABLE Books (
    -> book_id INT AUTO_INCREMENT PRIMARY KEY,
    -> title VARCHAR(150),
    -> price DECIMAL(10, 2),
    -> stock_quantity INT,
    -> author_id INT,
    -> genre_id INT,
    -> FOREIGN KEY (author_id) REFERENCES Authors(author_id),
    -> FOREIGN KEY (genre_id) REFERENCES Genres(genre_id)
    -> );
Query OK, 0 rows affected (0.10 sec)

mysql> INSERT INTO Books (title, price, stock_quantity, author_id, genre_id) VALUES
    -> ('Five Point Someone', 250.00, 50, 1, 1),
    -> ('2 States', 300.00, 40, 1, 4),
    -> ('The God of Small Things', 450.00, 20, 2, 1),
    -> ('Malgudi Days', 200.00, 100, 3, 1),
    -> ('The Immortals of Meluha', 399.00, 60, 4, 2);
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql>
mysql> select * from Books;
+---------+-------------------------+--------+----------------+-----------+----------+
| book_id | title                   | price  | stock_quantity | author_id | genre_id |
+---------+-------------------------+--------+----------------+-----------+----------+
|       1 | Five Point Someone      | 250.00 |             50 |         1 |        1 |
|       2 | 2 States                | 300.00 |             40 |         1 |        4 |
|       3 | The God of Small Things | 450.00 |             20 |         2 |        1 |
|       4 | Malgudi Days            | 200.00 |            100 |         3 |        1 |
|       5 | The Immortals of Meluha | 399.00 |             60 |         4 |        2 |
+---------+-------------------------+--------+----------------+-----------+----------+
5 rows in set (0.00 sec)

mysql> -- 5. Creating Orders table and inserting values into the table
mysql> CREATE TABLE Orders (
    -> order_id INT AUTO_INCREMENT PRIMARY KEY,
    -> order_date DATE,
    -> customer_id INT,
    -> FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
    -> );
Query OK, 0 rows affected (0.08 sec)

mysql> INSERT INTO Orders (order_date, customer_id) VALUES
    -> ('2023-05-01', 1),
    -> ('2023-05-03', 2),
    -> ('2023-05-05', 1),
    -> ('2023-06-01', 3);
Query OK, 4 rows affected (0.01 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> select * from Orders;
+----------+------------+-------------+
| order_id | order_date | customer_id |
+----------+------------+-------------+
|        1 | 2023-05-01 |           1 |
|        2 | 2023-05-03 |           2 |
|        3 | 2023-05-05 |           1 |
|        4 | 2023-06-01 |           3 |
+----------+------------+-------------+
4 rows in set (0.00 sec)

mysql> -- 6. Creating Order_Details table and inserting values into the table
mysql> CREATE TABLE Order_Details (
    -> detail_id INT AUTO_INCREMENT PRIMARY KEY,
    -> order_id INT,
    -> book_id INT,
    -> quantity_ordered INT,
    -> price_at_time_of_order DECIMAL(10,2),
    -> FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    -> FOREIGN KEY (book_id) REFERENCES Books(book_id)
    -> );
Query OK, 0 rows affected (0.09 sec)

mysql> INSERT INTO Order_Details (order_id, book_id, quantity_ordered, price_at_time_of_order)
    -> VALUES
    -> (1, 1, 1, 250.00),
    -> (1, 4, 2, 200.00),
    -> (2, 5, 1, 399.00),
    -> (3, 2, 1, 300.00),
    -> (4, 3, 1, 450.00);
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from Order_Details;
+-----------+----------+---------+------------------+------------------------+
| detail_id | order_id | book_id | quantity_ordered | price_at_time_of_order |
+-----------+----------+---------+------------------+------------------------+
|         1 |        1 |       1 |                1 |                 250.00 |
|         2 |        1 |       4 |                2 |                 200.00 |
|         3 |        2 |       5 |                1 |                 399.00 |
|         4 |        3 |       2 |                1 |                 300.00 |
|         5 |        4 |       3 |                1 |                 450.00 |
+-----------+----------+---------+------------------+------------------------+
5 rows in set (0.00 sec)

mysql> -- Level 1
mysql> -- 1. List all books that cost less than 300 Rupees
mysql> SELECT *
    -> FROM Books
    -> WHERE price < 300;
+---------+--------------------+--------+----------------+-----------+----------+
| book_id | title              | price  | stock_quantity | author_id | genre_id |
+---------+--------------------+--------+----------------+-----------+----------+
|       1 | Five Point Someone | 250.00 |             50 |         1 |        1 |
|       4 | Malgudi Days       | 200.00 |            100 |         3 |        1 |
+---------+--------------------+--------+----------------+-----------+----------+
2 rows in set (0.02 sec)

mysql> -- 2. Find the email address of 'Vihaan Reddy'
mysql> SELECT email
    -> FROM Customers
    -> WHERE name = 'Vihaan Reddy';
+----------------------+
| email                |
+----------------------+
| vihaan.r@outlook.com |
+----------------------+
1 row in set (0.01 sec)

mysql> -- 3. Display all books in the 'Fiction' genre (ID 1).
mysql> SELECT *
    -> FROM Books
    -> WHERE genre_id = 1;
+---------+-------------------------+--------+----------------+-----------+----------+
| book_id | title                   | price  | stock_quantity | author_id | genre_id |
+---------+-------------------------+--------+----------------+-----------+----------+
|       1 | Five Point Someone      | 250.00 |             50 |         1 |        1 |
|       3 | The God of Small Things | 450.00 |             20 |         2 |        1 |
|       4 | Malgudi Days            | 200.00 |            100 |         3 |        1 |
+---------+-------------------------+--------+----------------+-----------+----------+
3 rows in set (0.01 sec)

mysql> -- 4. List all authors alphabetically.
mysql> SELECT author_name
    -> FROM Authors
    -> ORDER BY author_name ASC;
+----------------+
| author_name    |
+----------------+
| Amish Tripathi |
| Arundhati Roy  |
| Chetan Bhagat  |
| R.K. Narayan   |
+----------------+
4 rows in set (0.01 sec)

mysql> -- 5. Count how many customers are from 'Mumbai'.
mysql> SELECT COUNT(*) AS total_customers
    -> FROM Customers
    -> WHERE city = 'Mumbai';
+-----------------+
| total_customers |
+-----------------+
|               1 |
+-----------------+
1 row in set (0.02 sec)

mysql> -- 6. Show the most expensive book
mysql> SELECT *
    -> FROM Books
    -> ORDER BY price DESC
    -> LIMIT 1;
+---------+-------------------------+--------+----------------+-----------+----------+
| book_id | title                   | price  | stock_quantity | author_id | genre_id |
+---------+-------------------------+--------+----------------+-----------+----------+
|       3 | The God of Small Things | 450.00 |             20 |         2 |        1 |
+---------+-------------------------+--------+----------------+-----------+----------+
1 row in set (0.00 sec)

mysql> -- Level 2
mysql> -- 1. List book titles with Author names
mysql> SELECT b.title, a.author_name
    -> FROM Books b
    -> JOIN Authors a
    -> ON b.author_id = a.author_id;
+-------------------------+----------------+
| title                   | author_name    |
+-------------------------+----------------+
| Five Point Someone      | Chetan Bhagat  |
| 2 States                | Chetan Bhagat  |
| The God of Small Things | Arundhati Roy  |
| Malgudi Days            | R.K. Narayan   |
| The Immortals of Meluha | Amish Tripathi |
+-------------------------+----------------+
5 rows in set (0.01 sec)

mysql> -- 2. Total amount spent by 'Aarav Sharma'
mysql> SELECT c.name,
    ->        SUM(od.quantity_ordered * od.price_at_time_of_order) AS total_spent
    -> FROM Customers c
    -> JOIN Orders o
    -> ON c.customer_id = o.customer_id
    -> JOIN Order_Details od
    -> ON o.order_id = od.order_id
    -> WHERE c.name = 'Aarav Sharma'
    -> GROUP BY c.name;
+--------------+-------------+
| name         | total_spent |
+--------------+-------------+
| Aarav Sharma |      950.00 |
+--------------+-------------+
1 row in set (0.01 sec)

mysql> -- 3. Genre with highest stock
mysql> SELECT g.genre_name,
    ->        SUM(b.stock_quantity) AS total_stock
    -> FROM Genres g
    -> JOIN Books b
    -> ON g.genre_id = b.genre_id
    -> GROUP BY g.genre_name
    -> ORDER BY total_stock DESC
    -> LIMIT 1;
+------------+-------------+
| genre_name | total_stock |
+------------+-------------+
| Fiction    |         170 |
+------------+-------------+
1 row in set (0.01 sec)

mysql> -- 4. Orders in May 2023
mysql> SELECT *
    -> FROM Orders
    -> WHERE order_date BETWEEN '2023-05-01' AND '2023-05-31';
+----------+------------+-------------+
| order_id | order_date | customer_id |
+----------+------------+-------------+
|        1 | 2023-05-01 |           1 |
|        2 | 2023-05-03 |           2 |
|        3 | 2023-05-05 |           1 |
+----------+------------+-------------+
3 rows in set (0.00 sec)

mysql> -- 5. Books never ordered
mysql> SELECT b.title
    -> FROM Books b
    -> LEFT JOIN Order_Details od
    -> ON b.book_id = od.book_id
    -> WHERE od.book_id IS NULL;
Empty set (0.00 sec)

mysql> -- 6. Total books sold per author
mysql> SELECT a.author_name,
    ->        SUM(od.quantity_ordered) AS books_sold
    -> FROM Authors a
    -> JOIN Books b
    -> ON a.author_id = b.author_id
    -> JOIN Order_Details od
    -> ON b.book_id = od.book_id
    -> GROUP BY a.author_name;
+----------------+------------+
| author_name    | books_sold |
+----------------+------------+
| Chetan Bhagat  |          2 |
| Arundhati Roy  |          1 |
| R.K. Narayan   |          2 |
| Amish Tripathi |          1 |
+----------------+------------+
4 rows in set (0.00 sec)

mysql> -- Level 3
mysql> -- 1. Customer with highest number of orders
mysql> SELECT c.name,
    ->        COUNT(o.order_id) AS total_orders
    -> FROM Customers c
    -> JOIN Orders o
    -> ON c.customer_id = o.customer_id
    -> GROUP BY c.name
    -> ORDER BY total_orders DESC
    -> LIMIT 1;
+--------------+--------------+
| name         | total_orders |
+--------------+--------------+
| Aarav Sharma |            2 |
+--------------+--------------+
1 row in set (0.00 sec)

mysql> -- 2. Authors with average book price > 300
mysql> SELECT a.author_name,
    ->        AVG(b.price) AS avg_price
    -> FROM Authors a
    -> JOIN Books b
    -> ON a.author_id = b.author_id
    -> GROUP BY a.author_name
    -> HAVING AVG(b.price) > 300;
+----------------+------------+
| author_name    | avg_price  |
+----------------+------------+
| Arundhati Roy  | 450.000000 |
| Amish Tripathi | 399.000000 |
+----------------+------------+
2 rows in set (0.01 sec)

mysql> -- 3. Best selling book
mysql> SELECT b.title,
    ->        SUM(od.quantity_ordered) AS total_sold
    -> FROM Books b
    -> JOIN Order_Details od
    -> ON b.book_id = od.book_id
    -> GROUP BY b.title
    -> ORDER BY total_sold DESC
    -> LIMIT 1;
+--------------+------------+
| title        | total_sold |
+--------------+------------+
| Malgudi Days |          2 |
+--------------+------------+
1 row in set (0.00 sec)

mysql> -- 4. Customers who bought 'Malgudi Days' AND 'Five Point Someone'
mysql> SELECT c.name
    -> FROM Customers c
    -> JOIN Orders o
    -> ON c.customer_id = o.customer_id
    -> JOIN Order_Details od
    -> ON o.order_id = od.order_id
    -> JOIN Books b
    -> ON od.book_id = b.book_id
    -> WHERE b.title IN ('Malgudi Days', 'Five Point Someone')
    -> GROUP BY c.name
    -> HAVING COUNT(DISTINCT b.title) = 2;
+--------------+
| name         |
+--------------+
| Aarav Sharma |
+--------------+
1 row in set (0.01 sec)

mysql> -- 5. Customers with no orders in 6 months
mysql> SELECT c.name
    -> FROM Customers c
    -> LEFT JOIN Orders o
    -> ON c.customer_id = o.customer_id
    -> WHERE o.order_id IS NULL
    ->    OR o.order_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);
+--------------+
| name         |
+--------------+
| Aarav Sharma |
| Aarav Sharma |
| Diya Patel   |
| Vihaan Reddy |
| Ananya Gupta |
+--------------+
5 rows in set (0.01 sec)

mysql> -- 6. Revenue from 'Fiction'
mysql> SELECT g.genre_name,
    ->        SUM(od.quantity_ordered * od.price_at_time_of_order) AS revenue
    -> FROM Genres g
    -> JOIN Books b
    -> ON g.genre_id = b.genre_id
    -> JOIN Order_Details od
    -> ON b.book_id = od.book_id
    -> WHERE g.genre_name = 'Fiction'
    -> GROUP BY g.genre_name;
+------------+---------+
| genre_name | revenue |
+------------+---------+
| Fiction    | 1100.00 |
+------------+---------+
1 row in set (0.00 sec)

