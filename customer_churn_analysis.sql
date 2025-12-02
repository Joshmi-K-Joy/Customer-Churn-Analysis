-- Customer Churn Analysis Project (MySQL)


-- 1. Create Database
CREATE DATABASE IF NOT EXISTS customer_churn;
USE customer_churn;

-- ===========================================
-- 2. Create Tables

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    signup_date DATE
);

-- Subscriptions Table
CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY,
    customer_id INT,
    plan_type VARCHAR(50),
    monthly_charges DECIMAL(10,2),
    subscription_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Churn Table
CREATE TABLE churn_status (
    churn_id INT PRIMARY KEY,
    customer_id INT,
    churn_date DATE,
    churn_reason VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ===========================================
-- 3. Insert Data into Tables

-- Insert Customers
INSERT INTO customers VALUES
(1, 'Rahul', 25, 'Male', 'Bangalore', '2023-01-10'),
(2, 'Anjali', 30, 'Female', 'Mumbai', '2023-02-15'),
(3, 'Amit', 28, 'Male', 'Delhi', '2023-03-01'),
(4, 'Meena', 35, 'Female', 'Hyderabad', '2023-03-20'),
(5, 'Suresh', 40, 'Male', 'Chennai', '2023-04-05'),
(6, 'Kavya', 26, 'Female', 'Bangalore', '2023-04-18'),
(7, 'Raj', 32, 'Male', 'Pune', '2023-05-10'),
(8, 'Neha', 29, 'Female', 'Mumbai', '2023-06-01'),
(9, 'Arjun', 34, 'Male', 'Delhi', '2023-06-15'),
(10, 'Pooja', 27, 'Female', 'Chennai', '2023-07-01');

-- Insert Subscriptions
INSERT INTO subscriptions VALUES
(101, 1, 'Basic', 499, '2023-01-10'),
(102, 2, 'Premium', 999, '2023-02-15'),
(103, 3, 'Standard', 699, '2023-03-01'),
(104, 4, 'Premium', 999, '2023-03-20'),
(105, 5, 'Basic', 499, '2023-04-05'),
(106, 6, 'Standard', 699, '2023-04-18'),
(107, 7, 'Standard', 699, '2023-05-10'),
(108, 8, 'Basic', 499, '2023-06-01'),
(109, 9, 'Premium', 999, '2023-06-15'),
(110, 10, 'Basic', 499, '2023-07-01');

-- Insert Churn Data
INSERT INTO churn_status VALUES
(1, 2, '2023-08-10', 'High Cost'),
(2, 5, '2023-08-15', 'Poor Service'),
(3, 8, '2023-09-01', 'Switched Provider'),
(4, 10, '2023-09-20', 'Not Interested');

-- ===========================================
-- 4. Data Analysis Queries
-- ===========================================

-- 1. Total Customers
SELECT COUNT(*) AS total_customers FROM customers;

-- 2. Total Churned Customers
SELECT COUNT(*) AS churned_customers FROM churn_status;

-- 3. Churn Rate
SELECT 
ROUND(
(COUNT(churn_status.customer_id) * 100.0) / 
(COUNT(customers.customer_id)), 2) AS churn_rate_percentage
FROM customers
LEFT JOIN churn_status 
ON customers.customer_id = churn_status.customer_id;

-- 4. Customers Who Churned
SELECT c.customer_id, c.name, s.plan_type, ch.churn_reason
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
JOIN churn_status ch ON c.customer_id = ch.customer_id;

-- 5. Churn by Plan Type
SELECT s.plan_type, COUNT(ch.customer_id) AS churn_count
FROM churn_status ch
JOIN subscriptions s ON ch.customer_id = s.customer_id
GROUP BY s.plan_type;

-- 6. Churn by City
SELECT c.city, COUNT(ch.customer_id) AS churn_count
FROM churn_status ch
JOIN customers c ON ch.customer_id = c.customer_id
GROUP BY c.city;

-- 7. Average Monthly Charges of Churned Customers
SELECT AVG(s.monthly_charges) AS avg_churned_monthly_charges
FROM churn_status ch
JOIN subscriptions s ON ch.customer_id = s.customer_id;

-- 8. Active Customers (Not Churned)
SELECT c.customer_id, c.name, s.plan_type
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
WHERE c.customer_id NOT IN (
    SELECT customer_id FROM churn_status
);

-- 9. Revenue Lost Due to Churn
SELECT SUM(s.monthly_charges) AS revenue_lost
FROM churn_status ch
JOIN subscriptions s ON ch.customer_id = s.customer_id;

-- 10. Month-wise Churn Trend
SELECT 
MONTH(churn_date) AS month,
COUNT(customer_id) AS churn_count
FROM churn_status
GROUP BY MONTH(churn_date)
ORDER BY month;

