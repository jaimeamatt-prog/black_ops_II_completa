-- NIVEL 1: BASICO

ATTACH DATABASE 'data/world.db' AS world;
ATTACH DATABASE 'data/moviebig.db' AS moviebig;
ATTACH DATABASE 'data/crash.db' AS crash;

--- EJERCICIO 1
SELECT distinct
    name,
    population
FROM world.country
WHERE continent = 'Europe'
ORDER BY population DESC;

--- EJERCICIO 2

SELECT DISTINCT 
    region
FROM world.country
WHERE continent = 'Africa'
ORDER BY region ASC;

--EJERCICIO 3
SELECT
    title,
    runtime,
    vote_average
FROM moviebig.movies
WHERE runtime BETWEEN 90 AND 100
  AND vote_average > 8
ORDER BY runtime DESC, title ASC;
   

--EJERCICIO 4
SELECT
    title,
    original_language,
    budget
FROM moviebig.movies
WHERE original_language NOT IN ('en', 'es', 'fr') 
AND budget > 50000000
ORDER BY budget DESC;

--EJERCICIO 5
SELECT
    operator,
    fatalities,
    location
FROM crash.crash
WHERE operator LIKE 'Air%'
  AND fatalities >= 100
ORDER BY fatalities DESC;

--EJERCICIO 6
SELECT
    name,
    continent
FROM world.country
WHERE continent = 'Oceania'
  AND indepyear IS NULL
ORDER BY name ASC;

--EJERCICIO 7
SELECT
    CONCAT(UPPER(title), ' (', SUBSTR(release_date, 1, 4), ')') AS ficha,
    vote_average
FROM moviebig.movies
WHERE title LIKE 'The Lord of the Rings%'
   OR title LIKE 'The Hobbit%'
ORDER BY release_date ASC;

-- NIVEL 2: INTERMEDIO

--EJERCICIO 8
SELECT
    SUBSTR(datecrash, 7, 4) AS anio,
    COUNT(*) AS accidentes,
    SUM(fatalities) AS muertos
FROM crash.crash
GROUP BY anio
HAVING COUNT(*) >= 80
ORDER BY accidentes DESC;

--EJERCICIO 9
SELECT
    countrycode,
    COUNT(*) AS ciudades,
    SUM(population) AS poblacion_total
FROM world.city
GROUP BY countrycode
HAVING COUNT(*) > 100
ORDER BY ciudades DESC;

--EJERCICIO 10
SELECT
    city.name AS ciudad,
    country.name AS pais,
    city.population
FROM world.city AS city
INNER JOIN world.country AS country
    ON city.countrycode = country.code
WHERE city.population > 8000000
ORDER BY city.population DESC;

--EJERCICIO 11
WITH clasificacion AS (
    SELECT
        CASE
            WHEN runtime < 90 THEN 'Corta'
            WHEN runtime <= 120 THEN 'Normal'
            ELSE 'Larga'
        END AS tipo
    FROM moviebig.movies
    WHERE runtime IS NOT NULL
)
SELECT
    tipo,
    COUNT(*) AS peliculas
FROM clasificacion
GROUP BY tipo
ORDER BY peliculas DESC;

--EJERCICIO 12
SELECT
    COUNT(*) AS accidentes,
    COUNT(flight_number) AS con_vuelo,
    COUNT(*) - COUNT(flight_number) AS sin_vuelo
FROM crash.crash;

--EJERCICIO 13
SELECT
    language,
    COUNT(*) AS paises
FROM world.countrylanguage
WHERE isofficial = 'T'
GROUP BY language
HAVING COUNT(*) >= 5
ORDER BY paises DESC, language ASC;

-- NIVEL 3: AVANZADO

--EJERCICIO 14
SELECT
    name,
    population
FROM world.country
WHERE population > (
    SELECT AVG(population)
    FROM world.country
)
ORDER BY population DESC;

--EJERCICIO 15
WITH media_continente AS (
    SELECT
        continent,
        ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM world.country
    WHERE continent = 'Africa'
    GROUP BY continent
)
SELECT
    country.name,
    country.continent,
    country.lifeexpectancy,
    media_continente.esperanza_media
FROM world.country AS country
INNER JOIN media_continente
    ON country.continent = media_continente.continent
WHERE country.lifeexpectancy > media_continente.esperanza_media
ORDER BY country.lifeexpectancy DESC;

--EJERCICIO 16
WITH ciudades_por_pais AS (
    SELECT
        countrycode,
        COUNT(*) AS ciudades
    FROM world.city
    GROUP BY countrycode
),
idiomas_por_pais AS (
    SELECT
        countrycode,
        COUNT(*) AS idiomas
    FROM world.countrylanguage
    GROUP BY countrycode
)
SELECT
    country.name,
    ciudades_por_pais.ciudades,
    idiomas_por_pais.idiomas
FROM world.country AS country
INNER JOIN ciudades_por_pais
    ON country.code = ciudades_por_pais.countrycode
INNER JOIN idiomas_por_pais
    ON country.code = idiomas_por_pais.countrycode
WHERE country.continent = 'South America'
ORDER BY ciudades_por_pais.ciudades DESC;

--EJERCICIO 17
WITH clasificacion AS (
    SELECT
        CASE
            WHEN aboard IS NULL OR aboard = 0 THEN 'Sin datos'
            WHEN fatalities = aboard THEN 'Sin supervivientes'
            ELSE 'Con supervivientes'
        END AS categoria
    FROM crash.crash
)
SELECT
    categoria,
    COUNT(*) AS accidentes
FROM clasificacion
GROUP BY categoria
ORDER BY accidentes DESC;

--EJERCICIO 18
SELECT
    operator,
    COUNT(*) AS accidentes,
    ROUND(AVG(fatalities), 1) AS media_muertos
FROM crash.crash
WHERE operator IS NOT NULL
GROUP BY operator
HAVING COUNT(*) >= 30
ORDER BY media_muertos DESC;

--EJERCICIO 19
SELECT
    original_language,
    COUNT(*) AS peliculas,
    ROUND(AVG(vote_average), 2) AS nota
FROM moviebig.movies
GROUP BY original_language
HAVING COUNT(*) >= 20
   AND AVG(vote_average) > (
       SELECT AVG(vote_average)
       FROM moviebig.movies
   )
ORDER BY nota DESC;

--EJERCICIO 20
SELECT
    original_language,
    AVG(vote_average) AS media
FROM moviebig.movies
WHERE runtime IS NOT NULL
  AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6
   AND COUNT(*) >= 20
ORDER BY media DESC;

DETACH DATABASE crash;
DETACH DATABASE moviebig;
DETACH DATABASE world;

