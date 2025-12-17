USE pharmacy_db;

UPDATE suppliers
SET phone = '9899999999', email = 'support@healthcare.com'
WHERE supplier_id = 1;

UPDATE medicines
SET quantity_in_stock = quantity_in_stock + 50
WHERE medicine_id = 1;

UPDATE customers
SET address = 'Secunderabad, Hyderabad', phone = '9000000099'
WHERE customer_id = 1;

DELETE FROM sale_items WHERE sale_id = 40;
DELETE FROM sales WHERE sale_id = 40;


