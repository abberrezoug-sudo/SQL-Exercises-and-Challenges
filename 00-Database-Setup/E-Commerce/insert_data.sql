USE ecommerce;

INSERT INTO customers (first_name,last_name,email,city,created_at) VALUES
('Amira','Hassan','amira@example.com','London','2023-01-12'),
('Ben','Carter','ben@example.com','Leeds','2023-03-08'),
('Chloe','Nguyen','chloe@example.com','London','2023-06-22'),
('Daniel','Reed','daniel@example.com','Bristol','2024-01-10'),
('Ella','Morgan','ella@example.com','Leeds','2024-03-05'),
('Farah','Ali','farah@example.com','London','2024-04-19'),
('George','Wong','george@example.com','York','2024-09-01'),
('Hana','Ito','hana@example.com','Bristol','2025-01-17'),
('Isaac','Brooks','isaac@example.com','York','2025-02-11'),
('Jade','Miller','jade@example.com','London','2025-05-30'),
('Kiran','Shaw','kiran@example.com',NULL,'2025-06-08');

INSERT INTO categories (category_name) VALUES
('Electronics'),('Books'),('Home'),('Outdoor');

INSERT INTO products (product_name,category_id,unit_price,stock_quantity,active) VALUES
('Wireless Headphones',1,89.99,24,TRUE),('USB-C Hub',1,39.50,40,TRUE),
('SQL Fundamentals',2,34.00,18,TRUE),('Data Modeling Guide',2,49.00,12,TRUE),
('Desk Lamp',3,27.50,30,TRUE),('Ergonomic Chair',3,249.00,8,TRUE),
('Hiking Bottle',4,22.00,50,TRUE),('Trail Backpack',4,79.95,15,TRUE),
('Legacy Mouse',1,12.00,0,FALSE),('Query Planner Cards',2,18.00,22,TRUE);

INSERT INTO orders (customer_id,order_date,status) VALUES
(1,'2024-01-10','delivered'),(2,'2024-01-15','delivered'),
(1,'2024-02-02','delivered'),(3,'2024-02-18','shipped'),
(4,'2024-03-05','delivered'),(5,'2024-03-21','cancelled'),
(2,'2024-04-11','delivered'),(6,'2024-04-19','delivered'),
(3,'2024-05-04','pending'),(7,'2024-06-12','delivered'),
(1,'2024-07-22','delivered'),(8,'2024-08-08','shipped'),
(9,'2024-09-14','delivered'),(5,'2024-10-01','delivered'),
(10,'2025-01-12','delivered'),(4,'2025-02-20','delivered'),
(6,'2025-03-03','cancelled'),(2,'2025-04-17','delivered');

INSERT INTO order_items (order_id,product_id,quantity,unit_price) VALUES
(1,1,1,89.99),(1,3,1,34.00),(2,2,2,39.50),(2,5,1,27.50),
(3,4,1,49.00),(3,10,2,18.00),(4,6,1,249.00),(4,7,2,22.00),
(5,8,1,79.95),(5,3,2,34.00),(6,5,1,27.50),(7,1,1,89.99),
(7,2,1,39.50),(8,7,3,22.00),(9,10,1,18.00),(10,8,1,79.95),
(10,1,1,89.99),(11,6,1,249.00),(11,3,1,34.00),(12,4,1,49.00),
(13,2,1,39.50),(13,7,2,22.00),(14,5,2,27.50),(15,1,1,89.99),
(15,10,1,18.00),(16,8,1,79.95),(16,4,1,49.00),(17,6,1,249.00),
(18,3,1,34.00),(18,2,2,39.50);

INSERT INTO payments (order_id,payment_date,amount,payment_method) VALUES
(1,'2024-01-10',123.99,'card'),(2,'2024-01-15',106.50,'wallet'),
(3,'2024-02-02',85.00,'card'),(4,'2024-02-18',293.00,'bank_transfer'),
(5,'2024-03-05',147.95,'card'),(7,'2024-04-11',129.49,'wallet'),
(8,'2024-04-19',66.00,'card'),(10,'2024-06-12',169.94,'card'),
(11,'2024-07-22',283.00,'bank_transfer'),(12,'2024-08-08',49.00,'card'),
(13,'2024-09-14',83.50,'wallet'),(14,'2024-10-01',55.00,'card'),
(15,'2025-01-12',107.99,'card'),(16,'2025-02-20',128.95,'bank_transfer'),
(18,'2025-04-17',113.00,'wallet');
