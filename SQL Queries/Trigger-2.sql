USE pharmacy_db;

-- Validation of Medicine Stock Before Inserting Sale Items --

DELIMITER $$

CREATE TRIGGER trg_saleitem_before_insert_check_stock
BEFORE INSERT ON sale_items
FOR EACH ROW
BEGIN
    DECLARE current_stock INT;

    SELECT quantity_in_stock INTO current_stock
    FROM medicines
    WHERE medicine_id = NEW.medicine_id;

    IF current_stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Medicine does not exist.';
    END IF;

    IF NEW.quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than 0.';
    END IF;

    IF current_stock < NEW.quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Not enough stock for this medicine.';
    END IF;
END$$

DELIMITER ;

