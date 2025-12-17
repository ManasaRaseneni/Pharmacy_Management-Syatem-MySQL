USE pharmacy_db;

INSERT INTO suppliers (name, contact_person, phone, email, address) VALUES
('HealthCare Distributors', 'Ravi Kumar', '9876543201', 'ravi@healthcare.com', 'Hyderabad'),
('Medico Wholesale', 'Anita Sharma', '9876543202', 'anita@medico.com', 'Mumbai'),
('City Pharma Supplies', 'Rahul Verma', '9876543203', 'rahul@citypharma.com', 'Delhi'),
('Global Med Distributors', 'Kiran Rao', '9876543204', 'kiran@globalmed.com', 'Bengaluru'),
('Sunrise Medicals', 'Sanjay Patel', '9876543205', 'sanjay@sunrisemed.com', 'Ahmedabad'),
('Rainbow Drugs', 'Pooja Nair', '9876543206', 'pooja@rainbowdrugs.com', 'Pune'),
('Metro Pharma Depot', 'Arjun Singh', '9876543207', 'arjun@metropharma.com', 'Chennai'),
('Apex Lifecare', 'Vivek Jain', '9876543208', 'vivek@apexlifecare.com', 'Kolkata'),
('PrimeCare Pharma', 'Neha Gupta', '9876543209', 'neha@primecare.com', 'Jaipur'),
('Zenith Medical Traders', 'Vikas Joshi', '9876543210', 'vikas@zenithmed.com', 'Lucknow'),
('Silverline Distributors', 'Meera Iyer', '9876543211', 'meera@silverline.com', 'Nagpur'),
('GreenLeaf Pharma', 'Saurabh Das', '9876543212', 'saurabh@greenleaf.com', 'Coimbatore'),
('BlueStar Medics', 'Rohit Rao', '9876543213', 'rohit@bluestar.com', 'Kochi'),
('Unity Pharma Hub', 'Alka Mehta', '9876543214', 'alka@unitypharma.com', 'Surat'),
('Nova Medical Supplies', 'Kartik Shah', '9876543215', 'kartik@novamed.com', 'Patna'),
('Galaxy Drug House', 'Divya Menon', '9876543216', 'divya@galaxydrugs.com', 'Indore'),
('Horizon Healthcare', 'Shreya Kulkarni', '9876543217', 'shreya@horizonhealth.com', 'Bhopal'),
('Crystal Med Distributors', 'Nitin Rao', '9876543218', 'nitin@crystalmed.com', 'Visakhapatnam'),
('TrustCare Wholesale', 'Harish Yadav', '9876543219', 'harish@trustcare.com', 'Noida'),
('Urban Health Traders', 'Sneha Pillai', '9876543220', 'sneha@urbanhealth.com', 'Gurgaon');
SELECT *FROM suppliers;
INSERT INTO medicine_categories (name, description) VALUES
('Tablet', 'Solid oral dosage form'),
('Syrup', 'Liquid oral medicine'),
('Injection', 'Parenteral dosage form'),
('Ointment', 'Semi-solid for external use'),
('Capsule', 'Encapsulated oral medicine'),
('Drops', 'Eye, ear or nasal drops'),
('Inhaler', 'Inhalation medicine'),
('Cream', 'Topical cream formulation'),
('Lotion', 'Liquid topical preparation'),
('Nasal Spray', 'Spray for nasal use'),
('Antibiotic', 'Used to treat bacterial infections'),
('Analgesic', 'Pain relief medicine'),
('Antacid', 'Reduces stomach acidity'),
('Antihistamine', 'For allergies'),
('Antidiabetic', 'For diabetes management'),
('Antihypertensive', 'For blood pressure control'),
('Antiseptic', 'Prevents infection in wounds'),
('Antiviral', 'Treats viral infections'),
('Antifungal', 'Treats fungal infections'),
('Supplement', 'Vitamins and dietary supplements');
SELECT *FROM medicine_categories;
INSERT INTO customers (name, phone, email, address) VALUES
('Manoj Reddy', '9000000001', 'manoj.reddy@example.com', 'Hyderabad'),
('Priya Singh', '9000000002', 'priya.singh@example.com', 'Hyderabad'),
('Rohit Sharma', '9000000003', 'rohit.sharma@example.com', 'Delhi'),
('Anjali Verma', '9000000004', 'anjali.verma@example.com', 'Mumbai'),
('Suresh Kumar', '9000000005', 'suresh.kumar@example.com', 'Chennai'),
('Deepa Nair', '9000000006', 'deepa.nair@example.com', 'Bengaluru'),
('Arjun Patel', '9000000007', 'arjun.patel@example.com', 'Ahmedabad'),
('Neha Gupta', '9000000008', 'neha.gupta@example.com', 'Pune'),
('Rahul Das', '9000000009', 'rahul.das@example.com', 'Kolkata'),
('Swati Mehra', '9000000010', 'swati.mehra@example.com', 'Jaipur'),
('Amit Joshi', '9000000011', 'amit.joshi@example.com', 'Lucknow'),
('Kavya Menon', '9000000012', 'kavya.menon@example.com', 'Kochi'),
('Vikram Rao', '9000000013', 'vikram.rao@example.com', 'Coimbatore'),
('Pooja Shah', '9000000014', 'pooja.shah@example.com', 'Surat'),
('Nikhil Jain', '9000000015', 'nikhil.jain@example.com', 'Indore'),
('Sneha Iyer', '9000000016', 'sneha.iyer@example.com', 'Bhopal'),
('Harshita Yadav', '9000000017', 'harshita.yadav@example.com', 'Patna'),
('Rakesh Kulkarni', '9000000018', 'rakesh.kulkarni@example.com', 'Nagpur'),
('Gayatri Desai', '9000000019', 'gayatri.desai@example.com', 'Vadodara'),
('Sanjana Reddy', '9000000020', 'sanjana.reddy@example.com', 'Visakhapatnam');
SELECT *FROM customers;
INSERT INTO employees (name, role, phone, email) VALUES
('Kiran Rao', 'Pharmacist', '8000000001', 'kiran@pharmacy.com'),
('Meena Iyer', 'Cashier', '8000000002', 'meena@pharmacy.com'),
('Vijay Patil', 'Assistant', '8000000003', 'vijay@pharmacy.com'),
('Rita Shah', 'Pharmacist', '8000000004', 'rita@pharmacy.com'),
('Arun Joshi', 'Manager', '8000000005', 'arun@pharmacy.com');
SELECT *FROM employees;
INSERT INTO medicines
(name, manufacturer, category_id, supplier_id, price, quantity_in_stock, expiry_date, reorder_level)
VALUES
('Paracetamol 500mg Tablet', 'ABC Pharma', 1, 1, 2.50, 200, '2026-12-31', 50),
('Ibuprofen 200mg Tablet', 'MedLife', 1, 2, 3.00, 150, '2025-11-30', 40),
('Cough Syrup 100ml', 'ABC Pharma', 2, 1, 4.50, 120, '2025-10-15', 30),
('Amoxicillin 500mg Capsule', 'HealWell', 5, 3, 8.00, 100, '2025-09-30', 25),
('Cetirizine 10mg Tablet', 'AllerFree', 14, 4, 3.50, 180, '2026-03-31', 40),
('Antacid Suspension 170ml', 'GastroCare', 13, 2, 5.00, 90, '2025-08-20', 20),
('Insulin Injection 10ml', 'LifeCare', 3, 5, 25.00, 60, '2025-06-30', 15),
('Vitamin D3 60000 IU Capsule', 'NutriMed', 20, 6, 10.00, 140, '2027-01-31', 30),
('Multivitamin Syrup 200ml', 'NutriMed', 2, 6, 6.50, 110, '2026-05-15', 25),
('Skin Ointment 15g', 'DermaPlus', 4, 7, 7.50, 80, '2025-12-31', 20),
('Eye Drops 10ml', 'VisionCare', 6, 8, 3.20, 70, '2025-07-31', 15),
('Ear Drops 10ml', 'HearWell', 6, 9, 3.80, 60, '2025-09-30', 15),
('Nasal Spray 10ml', 'BreatheEasy', 10, 10, 5.50, 75, '2026-01-31', 20),
('Blood Pressure Control 5mg', 'CardioPlus', 16, 11, 12.00, 90, '2026-06-30', 25),
('Antibiotic Injection 1g', 'InfectoStop', 11, 12, 30.00, 50, '2025-04-30', 10),
('Antifungal Cream 20g', 'FungiClear', 19, 13, 9.00, 65, '2025-11-30', 15),
('Antiseptic Lotion 100ml', 'SafeSkin', 17, 14, 4.80, 95, '2026-02-28', 20),
('Cough Lozenges (Strip of 10)', 'ThroatCare', 1, 15, 2.20, 210, '2026-09-30', 60),
('Iron Supplement Tablet', 'NutriMed', 20, 16, 6.00, 130, '2027-03-31', 30),
('ORS Sachet 21g', 'HydraPlus', 1, 17, 1.50, 250, '2026-12-31', 70);
SELECT *FROM medicines;
INSERT INTO sales (customer_id, employee_id, sale_date, total_amount) VALUES
(1, 3, '2025-01-01 10:15:00', 15.50),
(2, 1, '2025-01-01 11:30:00', 23.00),
(3, 5, '2025-01-02 09:45:00', 8.00),
(4, 2, '2025-01-02 16:10:00', 30.00),
(5, 4, '2025-01-03 14:05:00', 12.50),
(6, 5, '2025-01-03 18:20:00', 45.00),
(7, 2, '2025-01-04 10:00:00', 60.00),
(8, 3, '2025-01-04 12:40:00', 22.00),
(9, 1, '2025-01-05 09:30:00', 18.75),
(10, 4, '2025-01-05 19:15:00', 35.00),
(11, 2, '2025-01-06 11:25:00', 27.00),
(12, 5, '2025-01-06 15:50:00', 19.20),
(13, 1, '2025-01-07 13:10:00', 42.00),
(14, 3, '2025-01-07 17:35:00', 16.50),
(15, 4, '2025-01-08 10:05:00', 55.00),
(16, 1, '2025-01-08 18:45:00', 29.75),
(17, 3, '2025-01-09 09:55:00', 21.00),
(18, 2, '2025-01-09 16:20:00', 33.60),
(19, 5, '2025-01-10 11:40:00', 26.80),
(20, 4, '2025-01-10 20:10:00', 48.30);
SELECT sale_id, customer_id, employee_id FROM sales;

INSERT INTO sale_items (sale_id, medicine_id, medicine_name, quantity, price_per_unit) VALUES
(1, 7, 'Insulin Injection 10ml', 1, 25.00),
(2, 12, 'Ear Drops 10ml', 1, 3.80),
(3, 4, 'Amoxicillin 500mg Capsule', 1, 8.00),
(4, 15, 'Antibiotic Injection 1g', 1, 30.00),
(5, 9, 'Multivitamin Syrup 200ml', 1, 6.50),
(6, 3, 'Cough Syrup 100ml', 1, 4.50),
(7, 18, 'Cough Lozenges (Strip of 10)', 2, 2.20),
(8, 11, 'Eye Drops 10ml', 1, 3.20),
(9, 5, 'Cetirizine 10mg Tablet', 2, 3.50),
(10, 16, 'Antifungal Cream 20g', 1, 9.00),
(11, 20, 'ORS Sachet 21g', 4, 1.50),
(12, 8, 'Vitamin D3 60000 IU Capsule', 1, 10.00),
(13, 2, 'Ibuprofen 200mg Tablet', 1, 3.00),
(14, 14, 'Blood Pressure Control 5mg', 1, 12.00),
(15, 19, 'Iron Supplement Tablet', 1, 6.00),
(16, 1, 'Paracetamol 500mg Tablet', 2, 2.50),
(17, 6, 'Antacid Suspension 170ml', 1, 5.00),
(18, 10, 'Skin Ointment 15g', 1, 7.50),
(19, 13, 'Nasal Spray 10ml', 1, 5.50),
(20, 17, 'Antiseptic Lotion 100ml', 1, 4.80);
SELECT *FROM sale_items;


INSERT INTO customers (name, phone, email, address) VALUES
('Akhil Verma', '9000000021', 'akhil.verma@example.com', 'Noida'),
('Ritu Malhotra', '9000000022', 'ritu.malhotra@example.com', 'Faridabad'),
('Sandeep Chawla', '9000000023', 'sandeep.chawla@example.com', 'Ghaziabad'),
('Kunal Mehta', '9000000024', 'kunal.mehta@example.com', 'Surat'),
('Bhavya Jain', '9000000025', 'bhavya.jain@example.com', 'Udaipur'),
('Ishaan Khanna', '9000000026', 'ishaan.khanna@example.com', 'Chandigarh'),
('Nandini Rao', '9000000027', 'nandini.rao@example.com', 'Mysuru'),
('Prakash Shetty', '9000000028', 'prakash.shetty@example.com', 'Mangaluru'),
('Riya Arora', '9000000029', 'riya.arora@example.com', 'Amritsar'),
('Mohit Bansal', '9000000030', 'mohit.bansal@example.com', 'Panipat'),
('Ankur Tiwari', '9000000031', 'ankur.tiwari@example.com', 'Allahabad'),
('Preeti Saxena', '9000000032', 'preeti.saxena@example.com', 'Kanpur'),
('Sahil Kapoor', '9000000033', 'sahil.kapoor@example.com', 'Ambala'),
('Komal Aggarwal', '9000000034', 'komal.aggarwal@example.com', 'Rohtak'),
('Harpreet Singh', '9000000035', 'harpreet.singh@example.com', 'Ludhiana'),
('Rashmi Kulkarni', '9000000036', 'rashmi.kulkarni@example.com', 'Satara'),
('Aditya Kulshreshtha', '9000000037', 'aditya.k@example.com', 'Agra'),
('Pankaj Mishra', '9000000038', 'pankaj.mishra@example.com', 'Gorakhpur'),
('Sonali Patil', '9000000039', 'sonali.patil@example.com', 'Kolhapur'),
('Yash Malviya', '9000000040', 'yash.malviya@example.com', 'Ujjain');

SELECT COUNT(*) FROM customers;

INSERT INTO sales (customer_id, employee_id, sale_date, total_amount) VALUES
(21, 2, '2025-01-11 10:10:00', 18.50),
(22, 4, '2025-01-11 12:25:00', 42.00),
(23, 1, '2025-01-11 15:40:00', 27.75),
(24, 3, '2025-01-12 09:30:00', 36.00),
(25, 5, '2025-01-12 11:55:00', 14.20),
(26, 1, '2025-01-12 14:10:00', 55.00),
(27, 4, '2025-01-12 18:45:00', 23.60),
(28, 2, '2025-01-13 10:05:00', 31.00),
(29, 5, '2025-01-13 13:20:00', 19.90),
(30, 3, '2025-01-13 16:40:00', 47.50),
(31, 1, '2025-01-14 09:15:00', 22.00),
(32, 2, '2025-01-14 11:30:00', 60.00),
(33, 4, '2025-01-14 14:50:00', 34.80),
(34, 5, '2025-01-15 10:10:00', 25.40),
(35, 3, '2025-01-15 12:35:00', 48.00),
(36, 2, '2025-01-15 15:20:00', 29.60),
(37, 1, '2025-01-16 09:40:00', 52.30),
(38, 5, '2025-01-16 11:55:00', 17.75),
(39, 3, '2025-01-16 14:30:00', 41.00),
(40, 4, '2025-01-16 18:05:00', 66.50);

SELECT COUNT(*) FROM sales;

USE PHARMACY_DB;
SHOW TABLES;
SELECT * FROM suppliers;
SELECT * FROM medicine_categories;
SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM medicines;
SELECT * FROM sales;
SELECT * FROM sale_items;