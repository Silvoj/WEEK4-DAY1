CREATE DATABASE StoreDB;
USE StoreDB;
CREATE TABLE stocks (
    product_id INT PRIMARY KEY,
    quantity INT
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    product_id INT,
    quantity INT
);
INSERT INTO stocks VALUES
(1, 100),
(2, 50),
(3, 20);

DELIMITER //

CREATE TRIGGER trg_UpdateStockAfterInsert
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN

    DECLARE current_stock INT;

    SELECT quantity INTO current_stock
    FROM stocks
    WHERE product_id = NEW.product_id;

    IF current_stock < NEW.quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    ELSE
        UPDATE stocks
        SET quantity = quantity - NEW.quantity
        WHERE product_id = NEW.product_id;
    END IF;

END //

DELIMITER ;

INSERT INTO order_items VALUES (1,1,10);

INSERT INTO order_items VALUES (2,3,50);
