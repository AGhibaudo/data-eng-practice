# E1: Mostrar la estructura de la tabla firm
DESCRIBE film;

# E1.1: Traer 5 filas de la tabla films
SELECT * 
FROM film 
LIMIT 5;

# E2: Títulos y duración de las películas de más de 180 minutos, de mayor a menor duración.
SELECT f.title, f.length
FROM film f
WHERE f.`length` > 180
ORDER BY f.`length` DESC;

# E3: Peliculas con rating 'PG-13' y rental_rate menor a 2.99
SELECT f.title, f.rental_rate 
FROM film f
WHERE f.rental_rate < 2.99 AND f.rating = 'PG-13';

# E4: Clientes activos, cuyo apellido empieza con S
SELECT COUNT(c.active) as active_clients
FROM customer c
WHERE c.active AND c.last_name LIKE 'S%';
# ------------------------------------
# E4.1: Repetir el filtro con LIKE BINARY y s minúscula.
SELECT count(c.active) as active_clients
FROM customer c
WHERE c.active AND c.last_name LIKE BINARY 's%';

# E5: Peliculas cuyo título contengan la palabra LOVE, sin importar mayúsuclas.
SELECT f.film_id, f.title 
FROM film f
WHERE f.title LIKE '%LOVE%';
# ----------- 
# 5.1 Query con Like Binary
SELECT COUNT(title) as love_title_films
FROM film f
WHERE f.title LIKE BINARY '%love%';

# E6: Valores dsitintos de rating que existen en film
SELECT DISTINCT(f.rating)
FROM film f;

# E7: Películas entre 90 y 120 minutos con rating G o PG.
SELECT f.title, f.length, f.rating 
FROM film ford
WHERE (f.length BETWEEN 90 AND 120) AND f.rating IN ('G', 'PG')

# E8: Las 10 películas con menor replacement-cost. Si hay empates, se desempata por título
SELECT f.title, f.replacement_cost 
FROM film f 
ORDER BY f.replacement_cost, f.title
LIMIT 10;

# E9: Cantidad de clientes activos e inactivos
SELECT
	SUM(CASE WHEN c.active = 1 THEN 1 ELSE 0 END) AS active_clients,
	SUM(CASE WHEN c.active = 0 THEN 1 ELSE 0 END) AS inactive_clients
FROM customer c;
