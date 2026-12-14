USE banking_system;

SELECT c.full_name, a.account_type, a.balance
FROM customers AS c
JOIN accounts AS a ON a.customer_id = c.customer_id
WHERE a.status = 'active'
ORDER BY a.balance DESC;

SELECT a.account_id, a.balance,
       SUM(CASE WHEN t.transaction_type = 'deposit' THEN t.amount ELSE 0 END) AS deposits
FROM accounts AS a
LEFT JOIN transactions AS t ON t.account_id = a.account_id
GROUP BY a.account_id, a.balance;
