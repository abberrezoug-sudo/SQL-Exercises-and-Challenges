USE hospital_management;

INSERT INTO departments (department_name) VALUES
('Cardiology'),('Family Medicine'),('Orthopedics'),('Neurology');

INSERT INTO doctors (full_name,specialty,department_id) VALUES
('Dr. Aisha Patel','Cardiology',1),('Dr. Michael Reed','Family Medicine',2),
('Dr. Elena Garcia','Orthopedics',3),('Dr. Samir Khan','Neurology',4),
('Dr. Chloe Martin','Family Medicine',2);

INSERT INTO patients (full_name,email,birth_date,registered_on) VALUES
('Noor Adams','noor@patient.example','1988-04-12','2023-01-10'),
('Eli Brooks','eli@patient.example','1975-09-03','2022-07-14'),
('Maya Chen','maya@patient.example','1999-12-21','2024-02-02'),
('Omar Davis','omar@patient.example','1962-06-18','2021-11-09'),
('Lily Evans','lily@patient.example','2004-03-30','2024-05-20'),
('Arun Flores','arun@patient.example','1981-01-08','2023-08-16'),
('Zara Green','zara@patient.example','1992-11-11','2025-01-03');

INSERT INTO appointments (patient_id,doctor_id,appointment_at,reason,status,fee) VALUES
(1,1,'2024-01-05 09:00:00','Annual review','completed',150),
(2,2,'2024-01-06 10:30:00','Routine checkup','completed',90),
(3,3,'2024-01-08 14:00:00','Knee pain','completed',125),
(4,1,'2024-02-01 11:00:00','Follow-up','completed',100),
(1,4,'2024-02-12 13:30:00','Headache','cancelled',110),
(5,2,'2024-03-03 09:30:00','Vaccination','completed',75),
(6,3,'2024-03-14 15:00:00','Shoulder pain','scheduled',125),
(2,1,'2024-04-01 08:30:00','Cardiac review','completed',150),
(3,2,'2024-05-16 10:00:00','Consultation','scheduled',90),
(7,4,'2025-01-18 12:00:00','Neurology review','scheduled',140);
