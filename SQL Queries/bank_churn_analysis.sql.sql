-- BANK CUSTOMER CHURN ANALYSIS PROJECT --

CREATE DATABASE BANK_CHURN;
USE BANK_CHURN;

RENAME TABLE `bank customer churn prediction`
TO customers;

SHOW TABLES;

-- DATA ANALYSIS --

-- Question 1: How many customers are present in the dataset?
SELECT COUNT(*) AS total_customers
FROM `bank customer churn prediction`;

-- Question 2: How many customers have churned and what is the churn rate?
SELECT
COUNT(*) AS total_customers,
SUM(churn) AS churned_customers,
ROUND(AVG(churn)*100,2) AS churn_rate
FROM customers;

-- Question 3: Which country has the highest customer churn?
SELECT
country,
COUNT(*) AS customers,
SUM(churn) AS churned_customers,
ROUND(AVG(churn)*100,2) AS churn_rate
FROM customers
GROUP BY country
ORDER BY churn_rate DESC;

-- Question 4: Are active members less likely to churn?
SELECT
active_member,
COUNT(*) AS customers,
SUM(churn) AS churned_customers,
ROUND(AVG(churn)*100,2) AS churn_rate
FROM customers
GROUP BY active_member;

-- Question 5: Which gender has the highest customer churn?
SELECT
gender,
COUNT(*) AS customers,
SUM(churn) AS churned_customers,
ROUND(AVG(churn)*100,2) AS churn_rate
FROM customers
GROUP BY gender;

-- Question 6: Which age group has the highest customer churn?
SELECT
CASE
    WHEN age < 30 THEN 'Under 30'
    WHEN age BETWEEN 30 AND 50 THEN '30-50'
    ELSE 'Above 50'
END AS age_group,
COUNT(*) AS customers,
SUM(churn) AS churned_customers,
ROUND(AVG(churn)*100,2) AS churn_rate
FROM customers
GROUP BY age_group
ORDER BY churn_rate DESC;

-- Question 7: How does customer churn vary by number of products?
SELECT
products_number,
COUNT(*) AS customers,
SUM(churn) AS churned_customers,
ROUND(AVG(churn)*100,2) AS churn_rate
FROM customers
GROUP BY products_number
ORDER BY products_number;

-- Question 8: Which balance segment has the highest customer churn?
SELECT
CASE
    WHEN balance = 0 THEN 'Zero Balance'
    WHEN balance < 50000 THEN 'Low Balance'
    WHEN balance < 100000 THEN 'Medium Balance'
    ELSE 'High Balance'
END AS balance_segment,
COUNT(*) AS customers,
SUM(churn) AS churned_customers,
ROUND(AVG(churn)*100,2) AS churn_rate
FROM customers
GROUP BY balance_segment
ORDER BY churn_rate DESC;

-- Question 9: How does credit score affect customer churn?
SELECT
CASE
    WHEN credit_score < 500 THEN 'Poor'
    WHEN credit_score BETWEEN 500 AND 700 THEN 'Average'
    ELSE 'Good'
END AS credit_segment,
COUNT(*) AS customers,
SUM(churn) AS churned_customers,
ROUND(AVG(churn)*100,2) AS churn_rate
FROM customers
GROUP BY credit_segment
ORDER BY churn_rate DESC;

-- KEY BUSINESS INSIGHTS --

-- Insight 1: Germany recorded the highest customer churn rate.
-- Insight 2: Customers aged 30-50 represented the largest churn segment.
-- Insight 3: Female customers churned slightly more than male customers.
-- Insight 4: Customers with only one product showed the highest churn.
-- Insight 5: High-balance customers contributed the largest share of churn.
-- Insight 6: Credit score alone was not the strongest predictor of churn.
-- Insight 7: Product ownership and balance levels were key churn indicators.









