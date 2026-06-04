mysql> show databases;
+------------------------+
| Database               |
+------------------------+
| dcl                    |
| example                |
| information_schema     |
| jeevan_raksha_pharmacy |
| jfs52                  |
| mysql                  |
| performance_schema     |
| pharmacy_database      |
| sakila                 |
| schoolmanagementsystem |
| subquery               |
| sys                    |
| test                   |
| world                  |
+------------------------+
14 rows in set (0.01 sec)

mysql> use jeevan_raksha_pharmacy;
Database changed
mysql> show tables;
+----------------------------------+
| Tables_in_jeevan_raksha_pharmacy |
+----------------------------------+
| customers                        |
| suppliers                        |
+----------------------------------+
2 rows in set (0.00 sec)

mysql> -- 3. Creating Medicines table and inserting values into the table
mysql> CREATE TABLE medicines (
    -> medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    -> name VARCHAR(100),
    -> category VARCHAR(50),
    -> price DECIMAL(10,2),
    -> stock_quantity INT,
    -> expiry_date DATE,
    -> supplier_id INT,
    -> FOREIGN KEY (supplier_id) REFERENCES
    -> suppliers(supplier_id)
    -> );
Query OK, 0 rows affected (0.10 sec)

mysql> ^C
mysql> INSERT INTO medicines (name, category, price, stock_quantity,
    -> expiry_date, supplier_id) VALUES
    -> ('Dolo 650', 'Tablet', 30.00, 500, '2025-12-31', 1),
    -> ('Azithral 500', 'Tablet', 120.00, 50, '2024-05-20', 1),
    -> ('Benadryl', 'Syrup', 110.00, 20, '2024-11-15', 2),
    -> ('Combiflam', 'Tablet', 45.00, 200, '2026-01-01', 3),
    -> ('Insulin Pen', 'Injection', 800.00, 5, '2024-03-10', 2);
Query OK, 5 rows affected (0.04 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> -- 4. Creating Orders table and inserting values into the table
mysql> CREATE TABLE orders (
    -> order_id INT AUTO_INCREMENT PRIMARY KEY,
    ->
    -> customer_id INT,
    -> order_date DATE,
    -> total_amount DECIMAL(10,2),
    -> payment_mode ENUM('UPI', 'Cash', 'Card'),
    -> FOREIGN KEY (customer_id) REFERENCES
    -> customers(customer_id)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> INSERT INTO orders (customer_id, order_date, total_amount,
    -> payment_mode) VALUES
    -> (1, '2023-10-01', 150.00, 'UPI'),
    -> (2, '2023-10-02', 240.00, 'Card'),
    -> (3, '2023-10-05', 45.00, 'Cash'),
    -> (1, '2023-10-10', 800.00, 'UPI'),
    -> (4, '2023-10-12', 1200.00, 'Card');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> -- 5. Creating order_items table and inserting values into the table
mysql> CREATE TABLE order_items (
    -> item_id INT AUTO_INCREMENT PRIMARY KEY,
    -> order_id INT,
    -> medicine_id INT,
    -> quantity INT,
    -> subtotal DECIMAL(10,2),
    -> FOREIGN KEY (order_id) REFERENCES orders(order_id),
    -> FOREIGN KEY (medicine_id) REFERENCES
    -> medicines(medicine_id)
    -> );
Query OK, 0 rows affected (0.09 sec)

mysql> INSERT INTO order_items (order_id, medicine_id, quantity,
    -> subtotal) VALUES
    -> (1, 1, 5, 150.00), -- Rahul bought 5 Dolo
    -> (2, 2, 2, 240.00), -- Priya bought 2 Azithral
    -> (3, 4, 1, 45.00), -- Amit bought 1 Combiflam
    -> (4, 5, 1, 800.00), -- Rahul bought 1 Insulin
    -> (5, 5, 1, 800.00), -- Sneha bought 1 Insulin
    -> (5, 2, 2, 240.00), -- Sneha bought 2 Azithral
    -> (5, 1, 5, 150.00); -- Sneha bought 5 Dolo
Query OK, 7 rows affected (0.01 sec)
Records: 7  Duplicates: 0  Warnings: 0

mysql> -- Displaying tables from the databases
mysql> select * from customers;
+-------------+--------------+------------+-----------+
| customer_id | name         | phone      | city      |
+-------------+--------------+------------+-----------+
|           1 | Rahul Sharma | 9876543210 | Mumbai    |
|           2 | Priya Verma  | 9123456789 | Delhi     |
|           3 | Amit Patel   | 9988776655 | Ahmedabad |
|           4 | Sneha Reddy  | 8877665544 | Hyderabad |
|           5 | Vikram Singh | 7766554433 | Mumbai    |
+-------------+--------------+------------+-----------+
5 rows in set (0.00 sec)

mysql> select * from suppliers;
+-------------+----------------------+----------------+------------+
| supplier_id | supplier_name        | contact_person | phone      |
+-------------+----------------------+----------------+------------+
|           1 | Apollo Distributors  | Rajesh Gupta   | 022-123456 |
|           2 | MedPlus Supply Chain | Suresh Nair    | 040-987654 |
|           3 | Himalaya Wellness    | Anjali Mehta   | 011-456789 |
+-------------+----------------------+----------------+------------+
3 rows in set (0.00 sec)

mysql> select * from medicines;
+-------------+--------------+-----------+--------+----------------+-------------+-------------+
| medicine_id | name         | category  | price  | stock_quantity | expiry_date | supplier_id |
+-------------+--------------+-----------+--------+----------------+-------------+-------------+
|           1 | Dolo 650     | Tablet    |  30.00 |            500 | 2025-12-31  |           1 |
|           2 | Azithral 500 | Tablet    | 120.00 |             50 | 2024-05-20  |           1 |
|           3 | Benadryl     | Syrup     | 110.00 |             20 | 2024-11-15  |           2 |
|           4 | Combiflam    | Tablet    |  45.00 |            200 | 2026-01-01  |           3 |
|           5 | Insulin Pen  | Injection | 800.00 |              5 | 2024-03-10  |           2 |
+-------------+--------------+-----------+--------+----------------+-------------+-------------+
5 rows in set (0.00 sec)

mysql> select * from orders;
+----------+-------------+------------+--------------+--------------+
| order_id | customer_id | order_date | total_amount | payment_mode |
+----------+-------------+------------+--------------+--------------+
|        1 |           1 | 2023-10-01 |       150.00 | UPI          |
|        2 |           2 | 2023-10-02 |       240.00 | Card         |
|        3 |           3 | 2023-10-05 |        45.00 | Cash         |
|        4 |           1 | 2023-10-10 |       800.00 | UPI          |
|        5 |           4 | 2023-10-12 |      1200.00 | Card         |
+----------+-------------+------------+--------------+--------------+
5 rows in set (0.00 sec)

mysql> select * from order_items;
+---------+----------+-------------+----------+----------+
| item_id | order_id | medicine_id | quantity | subtotal |
+---------+----------+-------------+----------+----------+
|       1 |        1 |           1 |        5 |   150.00 |
|       2 |        2 |           2 |        2 |   240.00 |
|       3 |        3 |           4 |        1 |    45.00 |
|       4 |        4 |           5 |        1 |   800.00 |
|       5 |        5 |           5 |        1 |   800.00 |
|       6 |        5 |           2 |        2 |   240.00 |
|       7 |        5 |           1 |        5 |   150.00 |
+---------+----------+-------------+----------+----------+
7 rows in set (0.00 sec)

mysql> -- Level 1
mysql> -- 1. Customer List
mysql> SELECT name, city
    -> FROM customers;
+--------------+-----------+
| name         | city      |
+--------------+-----------+
| Rahul Sharma | Mumbai    |
| Priya Verma  | Delhi     |
| Amit Patel   | Ahmedabad |
| Sneha Reddy  | Hyderabad |
| Vikram Singh | Mumbai    |
+--------------+-----------+
5 rows in set (0.00 sec)

mysql> -- 2. Stock Check
mysql> SELECT name
    -> FROM medicines
    -> WHERE category IN ('Syrup', 'Injection');
+-------------+
| name        |
+-------------+
| Benadryl    |
| Insulin Pen |
+-------------+
2 rows in set (0.00 sec)

mysql> -- 3. High Value Bills
mysql> SELECT *
    -> FROM orders
    -> WHERE total_amount > 500;
+----------+-------------+------------+--------------+--------------+
| order_id | customer_id | order_date | total_amount | payment_mode |
+----------+-------------+------------+--------------+--------------+
|        4 |           1 | 2023-10-10 |       800.00 | UPI          |
|        5 |           4 | 2023-10-12 |      1200.00 | Card         |
+----------+-------------+------------+--------------+--------------+
2 rows in set (0.00 sec)

mysql> -- 4. Mumbai Residents
mysql> SELECT phone
    -> FROM customers
    -> WHERE city = 'Mumbai';
+------------+
| phone      |
+------------+
| 9876543210 |
| 7766554433 |
+------------+
2 rows in set (0.00 sec)

mysql> -- Level 2: Intermediate Queries (Aggregates & Joins)
mysql> -- 1. Payment Analysis
mysql> SELECT COUNT(*) AS upi_orders
    -> FROM orders
    -> WHERE payment_mode = 'UPI';
+------------+
| upi_orders |
+------------+
|          2 |
+------------+
1 row in set (0.01 sec)

mysql> -- 6. Supplier Count
mysql> SELECT COUNT(*) AS medicine_count
    -> FROM medicines m
    -> JOIN suppliers s
    -> ON m.supplier_id = s.supplier_id
    -> WHERE s.supplier_name = 'Apollo Distributors';
+----------------+
| medicine_count |
+----------------+
|              2 |
+----------------+
1 row in set (0.00 sec)

mysql> -- 7. Order Details
mysql> SELECT c.name,
    ->        o.order_date,
    ->        o.total_amount
    -> FROM customers c
    -> JOIN orders o
    -> ON c.customer_id = o.customer_id;
+--------------+------------+--------------+
| name         | order_date | total_amount |
+--------------+------------+--------------+
| Rahul Sharma | 2023-10-01 |       150.00 |
| Priya Verma  | 2023-10-02 |       240.00 |
| Amit Patel   | 2023-10-05 |        45.00 |
| Rahul Sharma | 2023-10-10 |       800.00 |
| Sneha Reddy  | 2023-10-12 |      1200.00 |
+--------------+------------+--------------+
5 rows in set (0.00 sec)

mysql> -- 8. Revenue by Mode
mysql> SELECT payment_mode,
    ->        SUM(total_amount) AS total_revenue
    -> FROM orders
    -> GROUP BY payment_mode;
+--------------+---------------+
| payment_mode | total_revenue |
+--------------+---------------+
| UPI          |        950.00 |
| Card         |       1440.00 |
| Cash         |         45.00 |
+--------------+---------------+
3 rows in set (0.00 sec)

mysql> -- Level 3: Complex Queries
mysql> -- 9. Best Selling Medicine
mysql> SELECT m.name,
    ->        SUM(oi.quantity) AS total_sold
    -> FROM medicines m
    -> JOIN order_items oi
    -> ON m.medicine_id = oi.medicine_id
    -> GROUP BY m.medicine_id, m.name
    -> ORDER BY total_sold DESC
    -> LIMIT 1;
+----------+------------+
| name     | total_sold |
+----------+------------+
| Dolo 650 |         10 |
+----------+------------+
1 row in set (0.00 sec)

mysql> -- 10. Customer Lifetime Value
mysql> SELECT c.name,
    ->        SUM(o.total_amount) AS total_spent
    -> FROM customers c
    -> JOIN orders o
    -> ON c.customer_id = o.customer_id
    -> GROUP BY c.customer_id, c.name
    -> HAVING SUM(o.total_amount) > 1000;
+-------------+-------------+
| name        | total_spent |
+-------------+-------------+
| Sneha Reddy |     1200.00 |
+-------------+-------------+
1 row in set (0.00 sec)

mysql> -- 11. Inventory Audit
mysql> SELECT m.name AS medicine_name,
    ->        m.stock_quantity,
    ->        s.supplier_name
    -> FROM medicines m
    -> JOIN suppliers s
    -> ON m.supplier_id = s.supplier_id
    -> WHERE m.stock_quantity < 50;
+---------------+----------------+----------------------+
| medicine_name | stock_quantity | supplier_name        |
+---------------+----------------+----------------------+
| Benadryl      |             20 | MedPlus Supply Chain |
| Insulin Pen   |              5 | MedPlus Supply Chain |
+---------------+----------------+----------------------+
2 rows in set (0.00 sec)