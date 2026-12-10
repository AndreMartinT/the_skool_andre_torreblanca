-- g) Top 5 counties by number of approved applications

SELECT
    Län,
    COUNT(*) AS antal_beviljade
FROM applications
WHERE Beslut = 'Beviljad'
GROUP BY Län
ORDER BY antal_beviljade DESC
LIMIT 5;