-- c) Number of REJECTED applications per education area

SELECT
    Utbildningsområde,
    COUNT(*) AS antal_avslagna
FROM applications
WHERE Beslut = 'Avslag'
GROUP BY Utbildningsområde
ORDER BY antal_avslagna DESC;