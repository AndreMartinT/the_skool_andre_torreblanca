/*
Which programme names appear in both approved and rejected applications?

This analysis highlights programmes with mixed application outcomes.
The Skool can investigate why some providers receive approval while others are rejected 
for similar educational offerings.
*/

WITH mixed_programmes AS (

    SELECT Utbildningsnamn
    FROM applications
    WHERE Beslut = 'Beviljad'

    INTERSECT

    SELECT Utbildningsnamn
    FROM applications
    WHERE Beslut = 'Avslag'

)

SELECT
    a.Utbildningsnamn,
    SUM(
        CASE
            WHEN a.Beslut = 'Beviljad' THEN 1
            ELSE 0
        END
    ) AS approved,

    SUM(
        CASE
            WHEN a.Beslut = 'Avslag' THEN 1
            ELSE 0
        END
    ) AS rejected

FROM applications a
JOIN mixed_programmes m
    ON a.Utbildningsnamn = m.Utbildningsnamn

GROUP BY a.Utbildningsnamn

ORDER BY approved + rejected DESC;