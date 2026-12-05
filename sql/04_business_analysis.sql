-- =========================================
-- MarketPulse AI
-- Business Analysis SQL Queries
-- Dataset: UCI Bank Marketing
-- Total Records: 45,211
-- =========================================

USE marketpulse_ai;

# Overall campaign performance
SELECT
    COUNT(*) AS total_contacts,
    SUM(conversion_flag) AS total_subscriptions,
    COUNT(*) - SUM(conversion_flag) AS unsuccessful_contacts,
    ROUND(AVG(conversion_flag) * 100, 2) AS conversion_rate_pct
FROM campaign_data;

# Conversion by occupation
SELECT
    job,
    COUNT(*) AS total_contacts,
    SUM(conversion_flag) AS subscriptions,
    ROUND(AVG(conversion_flag) * 100, 2) AS conversion_rate_pct
FROM campaign_data
GROUP BY job
ORDER BY conversion_rate_pct DESC;

# Conversion by education
SELECT
    education,
    COUNT(*) AS total_contacts,
    ROUND(AVG(conversion_flag) * 100, 2) AS conversion_rate_pct
FROM campaign_data
GROUP BY education
ORDER BY conversion_rate_pct DESC;

# Conversion by communication channel
SELECT
    contact,
    COUNT(*) AS total_contacts,
    SUM(conversion_flag) AS subscriptions,
    ROUND(AVG(conversion_flag) * 100, 2) AS conversion_rate_pct
FROM campaign_data
GROUP BY contact
ORDER BY conversion_rate_pct DESC;

# Conversion by previous campaign outcome
SELECT
    poutcome,
    COUNT(*) AS total_contacts,
    SUM(conversion_flag) AS subscriptions,
    ROUND(AVG(conversion_flag) * 100, 2) AS conversion_rate_pct
FROM campaign_data
GROUP BY poutcome
ORDER BY conversion_rate_pct DESC;

# Identify high-potential age groups
SELECT
    age_group,
    COUNT(*) AS total_contacts,
    SUM(conversion_flag) AS subscriptions,
    ROUND(AVG(conversion_flag) * 100, 2) AS conversion_rate_pct
FROM campaign_data
GROUP BY age_group
HAVING COUNT(*) >= 100
ORDER BY conversion_rate_pct DESC;