/*
Which education providers have the highest number of approved applications within
each education area?

This analysis helps The Skool identify the most successful providers
within each education area. The results can be used to understand the competitive
landscape and analyze which providers are most effective in obtaining approvals.
*/

WITH provider_approvals AS (
    SELECT
        Utbildningsområde,
        "Utbildningsanordnare administrativ enhet" AS provider,
        COUNT(*) AS approved_applications
    FROM applications
    WHERE Beslut = 'Beviljad'
    GROUP BY
        Utbildningsområde,
        "Utbildningsanordnare administrativ enhet"
),

ranked_providers AS (
    SELECT
        Utbildningsområde,
        provider,
        approved_applications,
        ROW_NUMBER() OVER (
            PARTITION BY Utbildningsområde
            ORDER BY approved_applications DESC
        ) AS ranking
    FROM provider_approvals
)

SELECT
    Utbildningsområde,
    provider,
    approved_applications,
    ranking
FROM ranked_providers
WHERE ranking <= 3
ORDER BY
    Utbildningsområde,
    ranking;