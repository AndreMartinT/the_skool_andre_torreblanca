SELECT
    Utbildningsområde,
    COUNT(*) AS antal_beviljade
FROM applications
WHERE Beslut = 'Beviljad'
GROUP BY Utbildningsområde
ORDER BY antal_beviljade DESC;
