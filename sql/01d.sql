SELECT
    Utbildningsnamn,
    COUNT(*) AS antal_beviljade
FROM applications
WHERE Utbildningsområde = 'Data/IT'
  AND Beslut = 'Beviljad'
GROUP BY Utbildningsnamn
ORDER BY antal_beviljade DESC, Utbildningsnamn;