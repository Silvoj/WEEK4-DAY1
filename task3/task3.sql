CREATE DATABASE OrderDB;

USE OrderDB;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_status INT,
    shipped_date DATE
);

INSERT INTO orders VALUES
(1,1,NULL),
(2,2,'2026-03-01'),
(3,3,NULL);

DELIMITER //

CREATE TRIGGER trg_OrderStatusValidation
AFTER UPDATE ON orders
FOR EACH ROW
BEGIN

    IF NEW.order_status = 4 AND NEW.shipped_date IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Shipped date cannot be NULL when order status is Completed';
    END IF;

END //

DELIMITER ;

UPDATE orders
SET order_status = 4
WHERE order_id = 1;

UPDATE orders
SET shipped_date = '2026-03-09', order_status = 4
WHERE order_id = 3;