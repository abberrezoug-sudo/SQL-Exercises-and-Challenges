CREATE DATABASE IF NOT EXISTS employee_management;
USE employee_management;
CREATE TABLE IF NOT EXISTS sql_change_audit (
  audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  entity_name VARCHAR(80) NOT NULL,
  entity_id BIGINT NOT NULL,
  detail VARCHAR(300) NOT NULL,
  changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 141 OLD and NEW make the salary delta explicit.
DROP TRIGGER IF EXISTS trg_employee_salary_audit;
DELIMITER //
CREATE TRIGGER trg_employee_salary_audit AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
  IF OLD.salary <> NEW.salary THEN
    INSERT INTO sql_change_audit (entity_name, entity_id, detail)
    VALUES ('employee_salary', NEW.employee_id,
            CONCAT(OLD.salary, ' -> ', NEW.salary));
  END IF;
END//
DELIMITER ;
-- 142 SIGNAL prevents the invalid row update.
DROP TRIGGER IF EXISTS trg_employee_salary_guard;
DELIMITER //
CREATE TRIGGER trg_employee_salary_guard BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
  IF NEW.salary < OLD.salary THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Salary reductions require approval';
  END IF;
END//
DELIMITER ;
-- 143 Record the newly inserted assignment.
DROP TRIGGER IF EXISTS trg_assignment_insert_audit;
DELIMITER //
CREATE TRIGGER trg_assignment_insert_audit AFTER INSERT ON project_assignments
FOR EACH ROW
BEGIN
  INSERT INTO sql_change_audit (entity_name, entity_id, detail)
  VALUES ('project_assignment', NEW.employee_id,
          CONCAT('project_id=', NEW.project_id, ', hours=', NEW.hours_per_week));
END//
DELIMITER ;
-- 144 Reject excessive weekly allocation before the insert.
DROP TRIGGER IF EXISTS trg_assignment_hours_guard;
DELIMITER //
CREATE TRIGGER trg_assignment_hours_guard BEFORE INSERT ON project_assignments
FOR EACH ROW
BEGIN
  IF NEW.hours_per_week > 40 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Project assignment cannot exceed 40 hours';
  END IF;
END//
DELIMITER ;
-- 145 A BEFORE DELETE trigger can inspect the old employee row.
DROP TRIGGER IF EXISTS trg_employee_delete_audit;
DELIMITER //
CREATE TRIGGER trg_employee_delete_audit BEFORE DELETE ON employees
FOR EACH ROW
BEGIN
  INSERT INTO sql_change_audit (entity_name, entity_id, detail)
  VALUES ('employee_deleted', OLD.employee_id, CONCAT(OLD.first_name, ' ', OLD.last_name));
END//
DELIMITER ;

-- 146 Audit hospital events in a local table created in the hospital schema.
CREATE DATABASE IF NOT EXISTS hospital_management;
CREATE TABLE IF NOT EXISTS hospital_management.sql_change_audit (
  audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  entity_name VARCHAR(80) NOT NULL,
  entity_id BIGINT NOT NULL,
  detail VARCHAR(300) NOT NULL,
  changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
DROP TRIGGER IF EXISTS hospital_management.trg_appointment_audit;
DELIMITER //
CREATE TRIGGER hospital_management.trg_appointment_audit
AFTER INSERT ON hospital_management.appointments
FOR EACH ROW
BEGIN
  INSERT INTO hospital_management.sql_change_audit (entity_name, entity_id, detail)
  VALUES ('appointment', NEW.appointment_id, CONCAT('patient_id=', NEW.patient_id));
END//
DELIMITER ;

-- 147 Transaction insert audit is stored alongside the banking data.
CREATE DATABASE IF NOT EXISTS banking_system;
CREATE TABLE IF NOT EXISTS banking_system.sql_change_audit (
  audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  entity_name VARCHAR(80) NOT NULL,
  entity_id BIGINT NOT NULL,
  detail VARCHAR(300) NOT NULL,
  changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
DROP TRIGGER IF EXISTS banking_system.trg_transaction_audit;
DELIMITER //
CREATE TRIGGER banking_system.trg_transaction_audit
AFTER INSERT ON banking_system.transactions
FOR EACH ROW
BEGIN
  INSERT INTO banking_system.sql_change_audit (entity_name, entity_id, detail)
  VALUES ('bank_transaction', NEW.transaction_id,
          CONCAT('account_id=', NEW.account_id, ', amount=', NEW.amount));
END//
DELIMITER ;

-- 148 Quantity validation complements the table CHECK constraint.
DROP TRIGGER IF EXISTS ecommerce.trg_order_item_quantity_guard;
DELIMITER //
CREATE TRIGGER ecommerce.trg_order_item_quantity_guard
BEFORE INSERT ON ecommerce.order_items
FOR EACH ROW
BEGIN
  IF NEW.quantity < 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order quantity must be positive';
  END IF;
END//
DELIMITER ;

-- 149 Log product price changes to a dedicated ecommerce audit table.
CREATE TABLE IF NOT EXISTS ecommerce.product_price_audit (
  audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  product_id INT NOT NULL,
  old_price DECIMAL(10,2) NOT NULL,
  new_price DECIMAL(10,2) NOT NULL,
  changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
DROP TRIGGER IF EXISTS ecommerce.trg_product_price_audit;
DELIMITER //
CREATE TRIGGER ecommerce.trg_product_price_audit
AFTER UPDATE ON ecommerce.products
FOR EACH ROW
BEGIN
  IF OLD.unit_price <> NEW.unit_price THEN
    INSERT INTO ecommerce.product_price_audit (product_id, old_price, new_price)
    VALUES (NEW.product_id, OLD.unit_price, NEW.unit_price);
  END IF;
END//
DELIMITER ;

-- 150 Trigger catalog provides timing and event information.
SELECT trigger_name, event_manipulation, action_timing, event_object_table
FROM information_schema.triggers
WHERE trigger_schema = 'employee_management' ORDER BY trigger_name;
