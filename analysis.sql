-- Q9: Do customers with online security and tech support churn less?
SELECT OnlineSecurity, TechSupport,
       count(*) AS total_customers,
       sum(Churn_Flag) AS total_churned,
       round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY OnlineSecurity, TechSupport
ORDER BY churn_rate_percent DESC;
# Customers with neither online security nor tech support churn the most, showing that value-added services significantly improve retention.

-- Q10: Which internet service type has the highest churn rate?
SELECT InternetService,
    count(*) AS total_customers,
    sum(Churn_Flag) AS total_churned,
    round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY InternetService
ORDER BY churn_rate_percent DESC;
# Fiber optic customers churn at a much higher rate despite paying more, suggesting dissatisfaction with price-to-value ratio.

-- Q11: Which combination of services carries the highest churn risk?
SELECT InternetService, OnlineSecurity, TechSupport,
       StreamingTV, StreamingMovies,
       count(*) AS total_customers,
       sum(Churn_Flag) AS total_churned,
       round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY InternetService, OnlineSecurity, TechSupport,
         StreamingTV, StreamingMovies
HAVING total_customers > 50
ORDER BY churn_rate_percent DESC
LIMIT 5;
# Fiber optic customers with no security or support services are the most likely to churn, representing a high-priority retention opportunity.

-- Q12: How much monthly revenue is the company losing due to churn?
SELECT Churn,
       count(*) AS total_customers,
       round(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
       round(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
       round(SUM(TotalCharges), 2) AS total_revenue
FROM telco_customer_churn
GROUP BY Churn;
# Churned customers were generating significant monthly revenue that is now lost, making every percentage point of churn reduction financially impactful.

-- Q13: Which contract and payment method combination retains customers best?
SELECT 
    Contract, PaymentMethod,
    count(*) AS total_customers,
    sum(Churn_Flag) AS total_churned,
    round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY Contract, PaymentMethod
ORDER BY churn_rate_percent ASC
LIMIT 5;
# Two-year contracts with automatic payment methods have near-zero churn, proving that combining long-term commitment with auto-pay is the strongest retention strategy.

-- Q14: Who are the current customers most at risk of churning soon?
SELECT customerID, tenure, Contract, MonthlyCharges, TotalCharges, Churn
FROM telco_customer_churn
WHERE tenure <= 12
    AND Contract = 'Month-to-month'
    AND MonthlyCharges > 65
    AND Churn = 'No'
ORDER BY MonthlyCharges DESC
LIMIT 10;
# These are active customers with short tenure, no long-term commitment, and high monthly charges — the most urgent targets for proactive retention outreach.

-- Q15: Which tenure segment has the highest churn rate?
SELECT Tenure_Bucket,
      count(*) AS total_customers,
      sum(Churn_Flag) AS total_churned,
      round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY Tenure_Bucket
ORDER BY field(Tenure_Bucket, '0-12 Months','13-24 Months',
'25-48 Months','49-60 Months','60+ Months');
# The 0–12 month segment has the highest churn rate, confirming that the first year is the most critical period for customer retention efforts.