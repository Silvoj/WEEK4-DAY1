CREATE DATABASE RevenueDB;

USE RevenueDB;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    store_id INT,
    order_status INT
);


CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    price DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2)
);

INSERT INTO orders VALUES
(1,101,4),
(2,101,4),
(3,102,3);

INSERT INTO order_items VALUES
(1,1,100,2,10),
(2,1,50,1,0),
(3,2,200,1,20),
(4,3,100,1,5);

CREATE TEMPORARY TABLE temp_revenue (
    store_id INT,
    order_id INT,
    revenue DECIMAL(10,2)
);

DROP TEMPORARY TABLE IF EXISTS temp_revenue;

CREATE TEMPORARY TABLE temp_revenue (
    store_id INT,
    order_id INT,
    revenue DECIMAL(10,2)
);

START TRANSACTION;

INSERT INTO temp_revenue VALUES (101,1,250);

COMMIT;

SELECT store_id,
SUM(revenue) AS total_revenue
FROM temp_revenue
GROUP BY store_id;