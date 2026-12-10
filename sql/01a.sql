SELECT
    Utbildningsområde,
    COUNT(*) AS antal_ansokningar
FROM applications
GROUP BY Utbildningsområde
ORDER BY antal_ansokningar DESC;
