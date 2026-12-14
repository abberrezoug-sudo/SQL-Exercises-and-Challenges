USE banking_system;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(160) NOT NULL UNIQUE,
    city VARCHAR(80) NOT NULL,
    joined_on DATE NOT NULL
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    account_type ENUM('checking','savings') NOT NULL,
    opened_on DATE NOT NULL,
    balance DECIMAL(12,2) NOT NULL CHECK (balance >= 0),
    status ENUM('active','frozen','closed') NOT NULL DEFAULT 'active',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    transaction_date DATETIME NOT NULL,
    transaction_type ENUM('deposit','withdrawal','transfer') NOT NULL,
    amount DECIMAL(12,2) NOT NULL CHECK (amount > 0),
    description VARCHAR(200),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    INDEX idx_transactions_account_date (account_id, transaction_date)
);
