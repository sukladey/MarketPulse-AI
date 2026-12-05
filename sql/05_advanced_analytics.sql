# Rank occupations by conversion rate

USE marketpulse_ai;

SELECT
    job,
    COUNT(*) AS total_contacts,
    SUM(conversion_flag) AS subscriptions,
    ROUND(AVG(conversion_flag) * 100, 2) AS conversion_rate,
    RANK() OVER (
        ORDER BY AVG(conversion_flag) DESC
    ) AS conversion_rank
FROM campaign_data
GROUP BY job;

# Calculate each occupations share of total subscriptions

SELECT
    job,
    SUM(conversion_flag) AS subscriptions,
    ROUND(
        SUM(conversion_flag) * 100.0 /
        SUM(SUM(conversion_flag)) OVER(),
        2
    ) AS subscription_share_pct
FROM campaign_data
GROUP BY job
ORDER BY subscription_share_pct DESC;

# Rank age groups by conversion rate
SELECT
    age_group,
    COUNT(*) AS total_contacts,
    ROUND(AVG(conversion_flag) * 100, 2) AS conversion_rate,
    DENSE_RANK() OVER (
        ORDER BY AVG(conversion_flag) DESC
    ) AS age_group_rank
FROM campaign_data
GROUP BY age_group;

# Calculate cumulative subscriptions by month
WITH monthly_data AS (
    SELECT
        month,
        MONTH(
            STR_TO_DATE(
                CONCAT('01-', month, '-2026'),
                '%d-%b-%Y'
            )
        ) AS month_number,
        SUM(conversion_flag) AS subscriptions
    FROM campaign_data
    GROUP BY month
)

SELECT
    month,
    subscriptions,
    SUM(subscriptions) OVER (
        ORDER BY month_number
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_subscriptions
FROM monthly_data
ORDER BY month_number;