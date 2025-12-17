USE pharmacy_db;

-- Generate Supplier-Wise Medicine Summary --

DELIMITER $$

CREATE PROCEDURE SupplierSummary(IN p_supplier_id INT)
BEGIN
    SELECT sup.supplier_id, sup.name AS supplier_name,
           COUNT(m.medicine_id) AS number_of_medicines,
           ROUND(AVG(m.price), 2) AS avg_price,
           SUM(m.quantity_in_stock) AS total_units_in_stock
    FROM suppliers sup
    LEFT JOIN medicines m ON m.supplier_id = sup.supplier_id
    WHERE sup.supplier_id = p_supplier_id
    GROUP BY sup.supplier_id, sup.name;

    SELECT m.medicine_id, m.name, m.price, m.quantity_in_stock
    FROM medicines m
    WHERE m.supplier_id = p_supplier_id
    ORDER BY m.name;
END$$

DELIMITER ;
