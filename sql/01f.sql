-- f) Number of APPROVED applications per education provider administrative unit and education programme name within Data/IT

SELECT
    "Utbildningsanordnare administrativ enhet",
    Utbildningsnamn,
    COUNT(*) AS antal_beviljade
FROM applications
WHERE Utbildningsområde = 'Data/IT'
  AND Beslut = 'Beviljad'
GROUP BY
    "Utbildningsanordnare administrativ enhet",
    Utbildningsnamn
ORDER BY antal_beviljade DESC,
         "Utbildningsanordnare administrativ enhet",
         Utbildningsnamn;