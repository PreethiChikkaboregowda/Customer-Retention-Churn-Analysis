ALTER TABLE `sample`.`customer & churn analysis` 
RENAME TO  `sample`.`telco_customer_churn` ;

SELECT count(*)
FROM telco_customer_churn;

SELECT *
FROM telco_customer_churn
LIMIT 5;

UPDATE telco_customer_churn
SET TotalCharges = '0'
WHERE TRIM(TotalCharges) = '';

ALTER TABLE telco_customer_churn
MODIFY TotalCharges DECIMAL(10,2);

ALTER TABLE telco_customer_churn ADD COLUMN SeniorCitizen_Label TEXT;
UPDATE telco_customer_churn
SET SeniorCitizen_Label = CASE 
    WHEN SeniorCitizen = 1 THEN 'Yes' 
    ELSE 'No' 
END;

SELECT SeniorCitizen_Label, COUNT(*) 
FROM telco_customer_churn
GROUP BY SeniorCitizen_Label;

ALTER TABLE telco_customer_churn ADD COLUMN churn_flag INT;
UPDATE telco_customer_churn
SET churn_flag = CASE
	WHEN churn = 'Yes' THEN 1
    ELSE 0
END;

ALTER TABLE telco_customer_churn ADD COLUMN tenure_bucket TEXT;
UPDATE telco_customer_churn
SET tenure_bucket = CASE
	WHEN tenure BETWEEN 0 AND 12  THEN '0-12 Months'
    WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
    WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
    WHEN tenure BETWEEN 49 AND 60 THEN '49-60 Months'
    ELSE '60+ Months'
END; 

UPDATE telco_customer_churn
SET MultipleLines = 'No'
WHERE MultipleLines = 'No phone service';

UPDATE telco_customer_churn SET OnlineSecurity = 'No' WHERE OnlineSecurity = 'No internet service';
UPDATE telco_customer_churn SET OnlineBackup = 'No' WHERE OnlineBackup = 'No internet service';
UPDATE telco_customer_churn SET DeviceProtection = 'No' WHERE DeviceProtection = 'No internet service';
UPDATE telco_customer_churn SET TechSupport = 'No' WHERE TechSupport = 'No internet service';
UPDATE telco_customer_churn SET StreamingTV = 'No' WHERE StreamingTV = 'No internet service';
UPDATE telco_customer_churn SET StreamingMovies = 'No' WHERE StreamingMovies = 'No internet service';

SELECT 
    COUNT(*) AS total_rows,
    COUNT(TotalCharges) AS non_null_totalcharges,
    SUM(Churn_Flag) AS total_churned,
    COUNT(DISTINCT Tenure_Bucket) AS tenure_buckets,
    COUNT(DISTINCT SeniorCitizen_Label) AS senior_labels
FROM telco_customer_churn;
