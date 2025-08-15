-- 1. View all transactions
SELECT * FROM transactions;

-- 2. View all offers
SELECT * FROM offers;

-- 3. Count total transactions
SELECT COUNT(*) AS total_transactions FROM transactions;

-- 4. Count total offers available
SELECT COUNT(*) AS total_offers FROM offers;

-- 5. List all unique cities where users are from
SELECT DISTINCT city FROM users;

-- 6. Find the number of users in each city
SELECT city, COUNT(*) AS total_users
FROM users
GROUP BY city;

-- 7. Find all offers with cashback greater than 10%
SELECT * FROM offers
WHERE cashback_percent > 10;

-- 8. Show all transactions in a specific month
SELECT * FROM transactions
WHERE MONTH(date) = 7 AND YEAR(date) = 2024;

-- 9. Count the number of redemptions per offer
SELECT offer_id, COUNT(*) AS redemption_count
FROM offer_redemptions
GROUP BY offer_id;

-- 10. List the 5 most recent transactions
SELECT * FROM transactions
ORDER BY date DESC
LIMIT 5;

-- 11. Find users who signed up in 2024
SELECT * FROM users
WHERE YEAR(signup_date) = 2024;

-- 12. Show all payment modes used
SELECT DISTINCT payment_mode FROM transactions;

-- 13. Find the average cashback amount per redemption
SELECT AVG(cashback_amount) AS avg_cashback
FROM offer_redemptions;

-- 14. Show the total cashback amount given per offer
SELECT offer_id, SUM(cashback_amount) AS total_cashback
FROM offer_redemptions
GROUP BY offer_id;

-- 15. Find the total number of transactions per payment mode
SELECT payment_mode, COUNT(*) AS total_transactions
FROM transactions
GROUP BY payment_mode;

-- 16. List all users in the age group '18-25'
SELECT * FROM users
WHERE age_group = '18-25';

-- 17. Find offers valid in a specific date range
SELECT * FROM offers
WHERE start_date <= '2024-08-01' AND end_date >= '2024-08-31';

-- 18. Find the minimum and maximum transaction amounts
SELECT MIN(amount) AS min_amount, MAX(amount) AS max_amount
FROM transactions;

-- 19. Count how many offers each user redeemed
SELECT user_id, COUNT(*) AS offers_redeemed
FROM offer_redemptions
GROUP BY user_id;

-- 20. Find all offers with min_amount less than 200
SELECT * FROM offers
WHERE min_amount < 200;


-- 21. Top 10 most redeemed offers
SELECT offer_id, COUNT(*) AS redemption_count
FROM offer_redemptions
GROUP BY offer_id
ORDER BY redemption_count DESC
LIMIT 10;

-- 22. Offers with highest ROI (cashback spend vs transaction volume generated)
SELECT o.offer_id, 
       SUM(t.amount) / SUM(r.cashback_amount) AS roi
FROM offers o
JOIN offer_redemptions r ON o.offer_id = r.offer_id
JOIN transactions t ON r.user_id = t.user_id
GROUP BY o.offer_id
ORDER BY roi DESC;

-- 23. User retention: cashback users vs non-cashback users
SELECT 
  CASE WHEN r.user_id IS NOT NULL THEN 'Cashback User' ELSE 'Non-Cashback User' END AS user_type,
  COUNT(DISTINCT u.user_id) AS total_users
FROM users u
LEFT JOIN offer_redemptions r ON u.user_id = r.user_id
GROUP BY user_type;

-- 24. City-wise offer redemption patterns
SELECT u.city, COUNT(*) AS redemption_count
FROM offer_redemptions r
JOIN users u ON r.user_id = u.user_id
GROUP BY u.city
ORDER BY redemption_count DESC;

-- 25. Average transaction size before and after cashback campaigns
SELECT r.offer_id, 
       AVG(CASE WHEN t.date < r.redemption_date THEN t.amount END) AS avg_before,
       AVG(CASE WHEN t.date >= r.redemption_date THEN t.amount END) AS avg_after
FROM offer_redemptions r
JOIN transactions t ON r.user_id = t.user_id
GROUP BY r.offer_id;

-- 26. Find inactive users (no transactions in last 3 months)
SELECT u.user_id, u.city
FROM users u
LEFT JOIN transactions t ON u.user_id = t.user_id
GROUP BY u.user_id, u.city
HAVING MAX(t.date) < DATE_SUB(CURDATE(), INTERVAL 3 MONTH) OR MAX(t.date) IS NULL;

-- 27. Users with more than 3 offer redemptions
SELECT user_id, COUNT(*) AS redemption_count
FROM offer_redemptions
GROUP BY user_id
HAVING redemption_count > 3;

-- 28. Most popular payment mode for cashback users
SELECT t.payment_mode, COUNT(*) AS usage_count
FROM transactions t
JOIN offer_redemptions r ON t.user_id = r.user_id
GROUP BY t.payment_mode
ORDER BY usage_count DESC;

-- 29. Monthly transaction growth rate
SELECT 
    DATE_FORMAT(date, '%Y-%m') AS month,
    COUNT(*) AS transactions_count,
    LAG(COUNT(*)) OVER (ORDER BY DATE_FORMAT(date, '%Y-%m')) AS prev_month_count,
    ROUND(((COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY DATE_FORMAT(date, '%Y-%m'))) / LAG(COUNT(*)) OVER (ORDER BY DATE_FORMAT(date, '%Y-%m'))) * 100, 2) AS growth_rate
FROM transactions
GROUP BY month;

-- 30. Average cashback per user
SELECT user_id, AVG(cashback_amount) AS avg_cashback
FROM offer_redemptions
GROUP BY user_id;

-- 31. Offer with longest duration
SELECT offer_id, DATEDIFF(end_date, start_date) AS duration_days
FROM offers
ORDER BY duration_days DESC
LIMIT 1;

-- 32. Find the age group with highest redemption count
SELECT u.age_group, COUNT(*) AS redemption_count
FROM offer_redemptions r
JOIN users u ON r.user_id = u.user_id
GROUP BY u.age_group
ORDER BY redemption_count DESC;

-- 33. Most profitable offer (highest transaction amount generated)
SELECT o.offer_id, SUM(t.amount) AS total_amount
FROM offers o
JOIN offer_redemptions r ON o.offer_id = r.offer_id
JOIN transactions t ON r.user_id = t.user_id
GROUP BY o.offer_id
ORDER BY total_amount DESC;

-- 34. Find the earliest offer redemption date per user
SELECT user_id, MIN(redemption_date) AS first_redemption
FROM offer_redemptions
GROUP BY user_id;

-- 35. Cashback usage percentage
SELECT 
  (COUNT(DISTINCT r.user_id) / COUNT(DISTINCT u.user_id)) * 100 AS cashback_usage_percentage
FROM users u
LEFT JOIN offer_redemptions r ON u.user_id = r.user_id;

-- 36. City with highest average transaction amount
SELECT u.city, AVG(t.amount) AS avg_transaction
FROM transactions t
JOIN users u ON t.user_id = u.user_id
GROUP BY u.city
ORDER BY avg_transaction DESC
LIMIT 1;

-- 37. Top 5 users by total cashback earned
SELECT user_id, SUM(cashback_amount) AS total_cashback
FROM offer_redemptions
GROUP BY user_id
ORDER BY total_cashback DESC
LIMIT 5;

-- 38. Total cashback spent per month
SELECT DATE_FORMAT(redemption_date, '%Y-%m') AS month, SUM(cashback_amount) AS total_cashback
FROM offer_redemptions
GROUP BY month
ORDER BY month;

-- 39. Find offers with no redemptions
SELECT o.offer_id, o.description
FROM offers o
LEFT JOIN offer_redemptions r ON o.offer_id = r.offer_id
WHERE r.offer_id IS NULL;

-- 40. Highest ROI offer by city
SELECT u.city, o.offer_id, SUM(t.amount) / SUM(r.cashback_amount) AS roi
FROM offers o
JOIN offer_redemptions r ON o.offer_id = r.offer_id
JOIN transactions t ON r.user_id = t.user_id
JOIN users u ON u.user_id = r.user_id
GROUP BY u.city, o.offer_id
ORDER BY roi DESC;
