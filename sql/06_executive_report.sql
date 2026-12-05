# Create the executive KPI view
USE marketpulse_ai;

CREATE OR REPLACE VIEW vw_executive_marketing_report AS
SELECT
    COUNT(*) AS total_contacts,

    SUM(conversion_flag) AS total_subscriptions,

    COUNT(*) - SUM(conversion_flag)
        AS unsuccessful_contacts,

    ROUND(
        AVG(conversion_flag) * 100, 2
    ) AS conversion_rate_pct,

    ROUND(
        AVG(age), 1
    ) AS average_age,

    ROUND(
        AVG(balance), 2
    ) AS average_balance,

    ROUND(
        AVG(campaign), 2
    ) AS average_campaign_contacts,

    SUM(CASE
        WHEN poutcome = 'success' THEN 1
        ELSE 0
    END) AS previous_success_contacts

FROM campaign_data;


SELECT *
FROM vw_executive_marketing_report;


# Identify the top-performing occupation
SELECT
    job,
    total_contacts,
    subscriptions,
    conversion_rate_pct,
    conversion_rank
FROM vw_occupation_performance
WHERE total_contacts >= 100
ORDER BY conversion_rate_pct DESC
LIMIT 5;

# Identify the best-performing communication channel
SELECT
    contact,
    total_contacts,
    subscriptions,
    conversion_rate_pct
FROM vw_channel_performance
WHERE total_contacts >= 100
ORDER BY conversion_rate_pct DESC;

# Identify the best-performing age group
SELECT
    age_group,
    total_contacts,
    subscriptions,
    conversion_rate_pct
FROM vw_age_group_performance
WHERE total_contacts >= 100
ORDER BY conversion_rate_pct DESC;