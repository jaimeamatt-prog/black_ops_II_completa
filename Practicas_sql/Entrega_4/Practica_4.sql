--Ejercicio 1 -- piratas del caribe : on stranger tides
SELECT 
    title, 
    budget,
    revenue, 
    release_date,
    vote_average
FROM movies
order by budget desc
limit 1;

--Ejercicio 2 

WITH NEW_CLASIFICACION AS (
    SELECT
        CASE
            WHEN vote_average < 5 THEN 'mala'
            WHEN vote_average >= 5 AND vote_average < 7 THEN 'regular'
            WHEN vote_average > 7 THEN 'buena'
        END AS calificacion
    FROM movies
    WHERE vote_average IS NOT NULL
)
SELECT
    calificacion,
    COUNT(*) AS cantidad_peliculas
FROM NEW_CLASIFICACION
WHERE calificacion IS NOT NULL
GROUP BY calificacion;


--Ejercicio 3

WITH VISTA_ANIDADA AS (
    SELECT
        original_language,
        AVG(vote_average) AS promedio_idioma
    FROM movies
    GROUP BY original_language
)
SELECT
    movies.title,
    movies.original_language,
    movies.vote_average,
    VISTA_ANIDADA.promedio_idioma
FROM movies
JOIN VISTA_ANIDADA
    ON movies.original_language = VISTA_ANIDADA.original_language
WHERE movies.vote_average > VISTA_ANIDADA.promedio_idioma
ORDER BY movies.vote_average DESC;

