USE ecommerce_churn_db;

-- 1. Total Customers aur Overall Churn Rate
SELECT 
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct
FROM customer_churn;

-- 2. Complaint karne wale vs na karne wale customers ka churn
SELECT 
    complain,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct
FROM customer_churn
GROUP BY complain;

-- 3. Kis Product Category mein sabse zyada churn hai?
SELECT 
    preferred_order_cat,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct
FROM customer_churn
GROUP BY preferred_order_cat
ORDER BY churn_rate_pct DESC;

-- 4. City Tier (1, 2, 3) ke hisaab se churn
SELECT 
    city_tier,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct
FROM customer_churn
GROUP BY city_tier
ORDER BY churn_rate_pct DESC;

-- 5. Payment Mode (UPI, COD, Card, Wallet) ke hisaab se churn
SELECT 
    preferred_payment_mode,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct
FROM customer_churn
GROUP BY preferred_payment_mode
ORDER BY churn_rate_pct DESC;

-- 6. Satisfaction Score (1 se 5) ke hisaab se churn
SELECT 
    satisfaction_score,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct
FROM customer_churn
GROUP BY satisfaction_score
ORDER BY satisfaction_score;

-- 8. High-Risk Active Customers (Jo abhi churn nahi hue par complaint ki hai)
SELECT 
    customer_id,
    tenure,
    preferred_order_cat,
    city_tier,
    cashback_amount
FROM customer_churn
WHERE churn = 0 AND complain = 1 AND tenure <= 6
LIMIT 20;