USE pharmacy_db;
 
 -- Automatic Reduction of Medicine Stock After a Sale --
 
DELIMITER $$

CREATE TRIGGER trg_saleitem_after_insert_stock
AFTER INSERT ON sale_items
FOR EACH ROW
BEGIN
    UPDATE medicines
    SET quantity_in_stock = quantity_in_stock - NEW.quantity
    WHERE medicine_id = NEW.medicine_id;
END$$

DELIMITER ;
