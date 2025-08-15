-- Use or create a database
CREATE DATABASE IF NOT EXISTS wallet_analytics;
USE wallet_analytics;


-- Users table
CREATE TABLE users (
  user_id INT PRIMARY KEY,
  signup_date DATE,
  city VARCHAR(100),
  age_group VARCHAR(20)
);

-- Transactions table
CREATE TABLE transactions (
  transaction_id BIGINT PRIMARY KEY,
  user_id INT,
  amount DECIMAL(10,2),
  txn_date DATETIME,
  payment_mode VARCHAR(50),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Offers table
CREATE TABLE offers (
  offer_id INT PRIMARY KEY,
  description VARCHAR(255),
  start_date DATE,
  end_date DATE,
  min_amount DECIMAL(10,2),
  cashback_percent DECIMAL(5,2)
);

-- Offer redemptions table
CREATE TABLE offer_redemptions (
  redemption_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  offer_id INT,
  redemption_date DATETIME,
  cashback_amount DECIMAL(10,2),
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (offer_id) REFERENCES offers(offer_id)
);

-- Sample data (small set to verify queries)
INSERT INTO users (user_id, signup_date, city, age_group) VALUES
(1, '2023-01-10', 'Bengaluru', '25-34'),
(2, '2023-02-05', 'Mumbai', '18-24'),
(3, '2023-03-11', 'Kolkata', '35-44'),
(4, '2023-06-22', 'Delhi', '25-34'),
(5, '2022-12-30', 'Chennai', '45-54');

INSERT INTO offers (offer_id, description, start_date, end_date, min_amount, cashback_percent) VALUES
(101, '5% cashback on groceries', '2024-07-01', '2024-07-31', 100.00, 5.00),
(102, '20% cashback on food', '2024-07-15', '2024-08-15', 50.00, 20.00),
(103, 'Flat Rs.25 on utilities', '2024-06-01', '2024-06-30', 200.00, 12.50);

INSERT INTO transactions (transaction_id, user_id, amount, txn_date, payment_mode) VALUES
(1000001, 1, 120.00, '2024-07-03 12:10:00', 'UPI'),
(1000002, 2, 60.00, '2024-07-16 18:45:00', 'Card'),
(1000003, 3, 250.00, '2024-06-10 09:30:00', 'UPI'),
(1000004, 1, 80.00, '2024-08-01 20:00:00', 'UPI'),
(1000005, 4, 180.00, '2024-07-20 14:25:00', 'Wallet');

INSERT INTO offer_redemptions (user_id, offer_id, redemption_date, cashback_amount) VALUES
(1, 101, '2024-07-03 12:11:00', 6.00),
(2, 102, '2024-07-16 18:46:00', 12.00),
(3, 103, '2024-06-10 09:35:00', 25.00),
(4, 102, '2024-07-20 14:26:00', 36.00);
