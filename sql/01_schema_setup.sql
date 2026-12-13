CREATE DATABASE IF NOT EXISTS ecommerce_churn_db;
USE ecommerce_churn_db;

DROP TABLE IF EXISTS customer_churn;
CREATE TABLE customer_churn(
customer_id INT PRIMARY KEY,
    churn TINYINT,
    tenure INT,
    preferred_login_device VARCHAR(30),
    city_tier TINYINT,
    warehouse_to_home INT,
    preferred_payment_mode VARCHAR(30),
    gender VARCHAR(15),
    hour_spend_on_app INT,
    num_devices_registered INT,
    preferred_order_cat VARCHAR(40),
    satisfaction_score TINYINT,
    marital_status VARCHAR(20),
    num_address INT,
    complain TINYINT,
    order_amount_hike_pct INT,
    coupon_used INT,
    order_count INT,
    days_since_last_order INT,
    cashback_amount DECIMAL(10, 2)
);

SELECT COUNT(*) AS total_rows FROM customer_churn;