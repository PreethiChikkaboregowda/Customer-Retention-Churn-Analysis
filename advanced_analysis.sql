-- Q16: What is the average customer lifetime value for churned vs. retained customers?
SELECT Churn,
       count(*) AS total_customers,
       round(AVG(tenure), 2) AS avg_tenure_months,
       round(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
       round(AVG(tenure * MonthlyCharges), 2) AS avg_clv,
       round(min(tenure * MonthlyCharges), 2) AS min_clv,
       round(max(tenure * MonthlyCharges), 2) AS max_clv,
       round(sum(tenure * MonthlyCharges), 2) AS total_clv
FROM telco_customer_churn
GROUP BY Churn;
# The large CLV gap between churned and retained customers reveals the true long-term financial cost of losing a customer beyond just monthly charges.

--  Q17: What is the total and average lifetime value of churned vs. retained customers using actual billing data?
SELECT Churn,
       count(*) AS total_customers,
       round(AVG(TotalCharges), 2) AS avg_lifetime_value,
       round(min(TotalCharges), 2) AS min_lifetime_value,
       round(max(TotalCharges), 2) AS max_lifetime_value,
       round(sum(TotalCharges), 2) AS total_lifetime_value
FROM telco_customer_churn
GROUP BY Churn;
# Retained customers generate significantly higher total revenue over their lifetime, reinforcing that even small improvements in retention have a major financial impact.

-- Q18: How does the calculated CLV compare to actual total charges as a sanity check?
SELECT 
    Churn,
    round(AVG(tenure * MonthlyCharges), 2) AS calculated_clv,
    round(AVG(TotalCharges), 2) AS actual_avg_total_charges,
    round(AVG(tenure * MonthlyCharges) - AVG(TotalCharges), 2) AS difference
FROM telco_customer_churn
GROUP BY Churn;
# A small difference between calculated and actual CLV validates the formula and also highlights mid-contract billing adjustments or discounts applied to customers.

-- Q19: How much revenue could be recovered if churn was reduced by just 5%?
SELECT 
    round(sum(MonthlyCharges), 2) AS total_monthly_revenue_lost,
    round(sum(MonthlyCharges) * 0.05, 2) AS revenue_recovered_at_5percent,
    round(sum(MonthlyCharges) * 0.05 * 12, 2) AS annual_revenue_recovered
FROM telco_customer_churn
WHERE Churn = 'Yes';
# Even a 5% reduction in churn recovers a substantial amount of annual revenue, making retention programs far more cost-effective than acquiring new customers.

-- Q20: Which contract and payment method combinations have a churn rate above the company average?
SELECT Contract, PaymentMethod,
       round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent
FROM telco_customer_churn
GROUP BY Contract, PaymentMethod
HAVING AVG(Churn_Flag) > (
    SELECT AVG(Churn_Flag) FROM telco_customer_churn)
ORDER BY churn_rate_percent DESC;
# These specific combinations are the weakest-performing segments and should be the first targets for pricing, contract, or service improvement strategies.

-- Q21: Who are the high-value customers that have already churned?
WITH high_value_churned AS (
    SELECT customerID, tenure, Contract,
           MonthlyCharges, TotalCharges,
           round(AVG(TotalCharges) OVER(), 2) AS avg_total_charges
    FROM telco_customer_churn
    WHERE Churn = 'Yes')
SELECT *
FROM high_value_churned
WHERE TotalCharges > avg_total_charges
ORDER BY TotalCharges DESC
LIMIT 10;
# These are the most financially damaging losses — high-spending customers who left — and understanding their profile can help prevent similar churns in future.

-- Q22: How does churn rank across different contract types and tenure segments?
SELECT Contract, Tenure_Bucket,
       count(*) AS total_customers,
       sum(Churn_Flag) AS total_churned,
       round(AVG(Churn_Flag) * 100, 2) AS churn_rate_percent,
       RANK() OVER (PARTITION BY Contract ORDER BY AVG(Churn_Flag) DESC) AS churn_rank
FROM telco_customer_churn
GROUP BY Contract, Tenure_Bucket;
# Ranking churn within each contract type reveals exactly which tenure stage is most vulnerable for each contract group, enabling more precise retention timing.