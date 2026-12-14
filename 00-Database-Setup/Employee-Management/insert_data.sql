USE employee_management;

INSERT INTO departments (department_name,location) VALUES
('Engineering','London'),('Analytics','Leeds'),('Human Resources','Bristol'),('Sales','London');

INSERT INTO employees (first_name,last_name,email,manager_id,department_id,hire_date,salary) VALUES
('Aiden','Cole','aiden.cole@work.example',NULL,1,'2018-03-12',125000),
('Mina','Park','mina.park@work.example',1,1,'2020-06-01',98000),
('Ravi','Shah','ravi.shah@work.example',1,1,'2021-09-15',92000),
('Lena','Ortiz','lena.ortiz@work.example',NULL,2,'2017-11-20',118000),
('Theo','Price','theo.price@work.example',4,2,'2022-02-07',87000),
('Nora','Bell','nora.bell@work.example',NULL,3,'2019-01-14',96000),
('Omar','King','omar.king@work.example',NULL,4,'2016-08-22',110000),
('Iris','Young','iris.young@work.example',7,4,'2023-04-03',72000),
('Evan','Ross','evan.ross@work.example',4,2,'2024-05-06',76000),
('Sara','Wood','sara.wood@work.example',1,1,'2024-10-21',81000),
('Zane','Hill','zane.hill@work.example',6,3,'2025-02-10',65000);

INSERT INTO projects (project_name,start_date,end_date,budget) VALUES
('Customer Portal','2023-01-01','2024-06-30',450000),
('Data Warehouse','2023-09-01',NULL,320000),
('Hiring Platform','2024-02-15','2024-12-31',90000),
('Sales Insights','2024-05-01',NULL,175000);

INSERT INTO project_assignments (employee_id,project_id,assigned_on,hours_per_week) VALUES
(1,1,'2023-01-01',6),(2,1,'2023-01-05',24),(3,1,'2023-02-10',18),
(4,2,'2023-09-01',8),(5,2,'2023-09-05',25),(9,2,'2024-05-06',20),
(6,3,'2024-02-15',10),(11,3,'2025-02-10',20),(7,4,'2024-05-01',8),
(8,4,'2024-05-08',28),(4,4,'2024-06-01',6),(10,1,'2024-10-21',16);
