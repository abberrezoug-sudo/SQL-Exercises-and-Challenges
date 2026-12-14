USE banking_system;

INSERT INTO customers (full_name,email,city,joined_on) VALUES
('Maya Thompson','maya@bank.example','London','2021-02-10'),
('Ethan Clarke','ethan@bank.example','Leeds','2022-07-14'),
('Sofia Rahman','sofia@bank.example','Bristol','2020-11-02'),
('Oliver James','oliver@bank.example','London','2023-05-09'),
('Layla Ahmed','layla@bank.example','York','2024-01-20'),
('Theo Martin','theo@bank.example','Leeds','2024-08-15');

INSERT INTO accounts (customer_id,account_type,opened_on,balance,status) VALUES
(1,'checking','2021-02-10',4250.00,'active'),(1,'savings','2021-03-01',12000.00,'active'),
(2,'checking','2022-07-14',980.50,'active'),(3,'savings','2020-11-02',25750.00,'active'),
(4,'checking','2023-05-09',0.00,'frozen'),(5,'checking','2024-01-20',3310.25,'active'),
(6,'savings','2024-08-15',7500.00,'active');

INSERT INTO transactions (account_id,transaction_date,transaction_type,amount,description) VALUES
(1,'2024-01-03 09:00:00','deposit',1200,'Payroll'),(1,'2024-01-05 13:15:00','withdrawal',75,'Groceries'),
(1,'2024-02-03 09:00:00','deposit',1200,'Payroll'),(1,'2024-02-09 16:00:00','transfer',300,'Savings transfer'),
(2,'2024-01-10 11:30:00','deposit',500,'Monthly saving'),(2,'2024-03-10 11:30:00','deposit',500,'Monthly saving'),
(3,'2024-01-15 10:00:00','deposit',2000,'Payroll'),(3,'2024-01-18 17:20:00','withdrawal',450,'Rent'),
(3,'2024-02-15 10:00:00','deposit',2000,'Payroll'),(4,'2024-02-01 08:00:00','deposit',1000,'Interest'),
(5,'2024-03-01 12:00:00','withdrawal',100,'Card purchase'),(6,'2024-04-01 09:00:00','deposit',800,'Payroll'),
(7,'2024-04-12 14:00:00','deposit',650,'Monthly saving');
