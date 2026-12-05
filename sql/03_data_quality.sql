USE marketpulse_ai;

-- Check duplicate records across source columns
SELECT
    age, job, marital, education, balance,
    COUNT(*) AS duplicate_count
FROM campaign_data
GROUP BY age, job, marital, education, balance
HAVING COUNT(*) > 1
LIMIT 100;

-- Check missing or NULL values
SELECT
    SUM(age IS NULL) AS missing_age,
    SUM(job IS NULL) AS missing_job,
    SUM(balance IS NULL) AS missing_balance,
    SUM(y IS NULL) AS missing_target
FROM campaign_data;

-- Check invalid age
SELECT COUNT(*) AS invalid_age_records
FROM campaign_data
WHERE age < 18 OR age > 100;

-- Check target values
SELECT y, COUNT(*) AS total_records
FROM campaign_data
GROUP BY y;