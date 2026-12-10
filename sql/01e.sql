-- e) Number of REJECTED applications per education programme name within Data/IT

SELECT
    Utbildningsnamn,
    COUNT(*) AS antal_avslagna
FROM applications
WHERE Utbildningsområde = 'Data/IT'
  AND Beslut = 'Avslag'
GROUP BY Utbildningsnamn
ORDER BY antal_avslagna DESC, Utbildningsnamn;