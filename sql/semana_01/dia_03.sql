# Ejercicios

/* E1:  En una sola consulta sobre payment: cantidad de pagos, clientes distintos,
suma, promedio, mínimo y máximo de amount.*/
SELECT COUNT(p.payment_id) AS pagos, 
	COUNT(DISTINCT p.customer_id) AS clientes, 
	SUM(p.amount) AS total, 
	AVG(p.amount) AS promedio,
	MIN(p.amount) AS minimo,
	MAX(p.amount) AS maximo
FROM payment p 

# E2: Cantidad de películas por rating, de mayor a menor.
SELECT DISTINCT rating, COUNT(*) as peliculas
FROM film 
GROUP BY rating
ORDER BY peliculas DESC

# E3: Cantidad de películas por categoría, mostrando solo las categorías con más de 60.
SELECT c.name ,COUNT(f.film_id) as peliculas
FROM film f JOIN film_category fc ON f.film_id = fc.film_id JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
HAVING COUNT(*) > 60
ORDER BY peliculas DESC;

# E4: Los 10 clientes que más gastaron (id, nombre, apellido y total).
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) as total
FROM customer c JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total DESC
LIMIT 10;

# E5: Clasificá las películas en 'corta' (menos de 60), 'media' (60 a 120) y 'larga' (más de 120) y contá cuántas hay de cada una.
SELECT CASE 
	WHEN `length` < 60 THEN 'corta'
	WHEN `length` BETWEEN 60 AND 120 THEN 'media'
	ELSE "larga"
END AS clasificacion, COUNT(*) as peliculas
FROM film
GROUP BY clasificacion

# E6: Por rating: total de películas y cuántas tienen rental_rate = 0.99, en la misma fila.
SELECT rating, COUNT(*) as total, SUM(CASE WHEN rental_rate = 0.99 THEN 1 ELSE 0 END) AS baratas
FROM film
GROUP BY rating

# E7:  En rental: la diferencia entre COUNT(*) y COUNT(return_date)
SELECT COUNT(*) total, COUNT(r.return_date) AS devueltos, COUNT(*) - COUNT(r.return_date) AS sin_devolver
FROM rental r 

# E8: Cantidad de pagos por cliente y promedio de ese número entre todos los clientes.
SELECT COUNT(*) / COUNT(DISTINCT customer_id) AS promedio_pagos_por_cliente
FROM payment;















