-- a) Number of applications per education area, sorted by highest number of applications

SELECT
    Utbildningsområde,
    COUNT(*) AS antal_ansokningar
FROM applications
GROUP BY Utbildningsområde
ORDER BY antal_ansokningar DESC;
