
-- h) Share of distance-learning and campus-based programmes within each education area

SELECT
    Utbildningsområde,

    ROUND(
        100.0 * SUM(CASE WHEN Studieform = 'Distans' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS andel_distans,

    ROUND(
        100.0 * SUM(CASE WHEN Studieform = 'Bunden' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS andel_bunden

FROM applications
GROUP BY Utbildningsområde
ORDER BY Utbildningsområde;