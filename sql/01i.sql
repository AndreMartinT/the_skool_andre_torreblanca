-- i) Number of education programmes containing the term "AI"

SELECT
    COUNT(*) AS antal_ai_utbildningar
FROM applications
WHERE LOWER(Utbildningsnamn) LIKE '%ai%';