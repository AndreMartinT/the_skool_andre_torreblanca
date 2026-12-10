/*
Which programmes contain keywords related to AI, Data, Machine Learning, or Analytics?

Demand for AI and data-related skills continues to grow. 
Identifying these programmes helps The Skool understand emerging educational trends and
potential opportunities for future programme development.
*/

SELECT
    Utbildningsnamn,
    Utbildningsområde,
    Beslut
FROM applications
WHERE regexp_matches(
    LOWER(Utbildningsnamn),
    'ai|data|machine learning|analytics'
)
ORDER BY Utbildningsnamn;