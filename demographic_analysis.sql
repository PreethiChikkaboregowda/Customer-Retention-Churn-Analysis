
-- Q1: What is the overall churn and retention rate of the company?
SELECT 
    COUNT(*) AS total_customers,
    SUM(Churn_Flag) AS total_churned,
    COUNT(*) - SUM(Churn_Flag) AS total_retained,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent,
    ROUND((1 - AVG(Churn_Flag)) * 100, 2) AS retention_rate_percent
FROM telco_customer_churn;
# 1 in 4 customers have churned (26.54%), indicating a critical retention problem that needs immediate business action.

-- Q2: How does the average tenure differ between churned and retained customers? 
SELECT Churn,
    round(AVG(tenure), 2) AS avg_tenure_months,
    round(MIN(tenure), 2) AS min_tenure,
    round(MAX(tenure), 2) AS max_tenure
FROM telco_customer_churn
GROUP BY Churn;
# Churned customers leave after just ~18 months compared to ~38 months for retained customers, making the first 2 years the highest churn-risk window.

-- Q3: How many customers fall into each tenure segment?
SELECT tenure_bucket, count(*) AS customer_count
FROM telco_customer_churn
GROUP BY tenure_bucket
ORDER BY customer_count DESC;
# Understanding segment size helps the business prioritize which customer group needs the most retention investment.

-- Q4: Do Customers with Partners and Dependents Churn Less?
SELECT Partner, Dependents, 
	   count(*) AS total_customers,
       sum(churn_flag) AS total_churn,
       round(avg(churn_flag)*100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY Partner, Dependents
ORDER BY churn_rate_percent;
# Customers with no partner and no dependents churn the most, suggesting single/independent customers feel the least committed to staying.

-- Q5: How Does Senior Citizen Status Affect Churn? 
SELECT seniorcitizen_label,
       count(*) AS total_customers,
       round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY seniorcitizen_label
ORDER BY churn_rate_percent;
# Senior citizens churn at ~42% compared to ~24% for non-seniors, making them the most at-risk demographic group.

-- Q6: Which contract type has the highest churn rate?
SELECT Contract,
       count(*) AS total_customers,
       sum(Churn_Flag) AS churned_customers,
       round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY Contract
ORDER BY churn_rate_percent DESC;
# Month-to-month customers churn at an alarmingly high rate while two-year contract customers are the most loyal, proving long-term contracts are the best retention tool.

-- Q7: Which payment method is most associated with churn?
SELECT PaymentMethod,
       count(*) AS total_customers,
       sum(Churn_Flag) AS total_churned,
       round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_percent DESC;
# Electronic check users have the highest churn rate, likely because manual payment methods reflect lower commitment than automatic ones.

-- Q8:  Which demographic combination has the highest churn risk?
SELECT gender, SeniorCitizen_Label, Partner, Dependents,
	   count(*) AS total_customers,
       sum(Churn_Flag) AS total_churned,
       round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY gender, SeniorCitizen_Label, Partner, Dependents
HAVING total_customers > 50
ORDER BY churn_rate_percent DESC
LIMIT 5;
# Senior citizens without partners or dependents are the highest-risk demographic group and should be the primary target for loyalty programs.