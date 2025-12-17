USE pharmacy_db;

-- Retrieve Customer Purchase History --

DELIMITER $$

CREATE PROCEDURE GetCustomerPurchaseHistory(IN p_customer_id INT)
BEGIN
    SELECT s.sale_id, s.sale_date, s.total_amount,
           si.medicine_id, si.medicine_name, si.quantity, si.price_per_unit
    FROM sales s
    INNER JOIN sale_items si ON si.sale_id = s.sale_id
    WHERE s.customer_id = p_customer_id
    ORDER BY s.sale_date DESC, s.sale_id DESC;
END$$

DELIMITER ;
