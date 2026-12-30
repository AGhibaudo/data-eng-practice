# Ejercicios

# E1: Los 5 actores con más películas.
SELECT a.actor_id, a.first_name, a.last_name, count(f.film_id) as peliculas 
FROM film f JOIN film_actor fa ON f.film_id = fa.film_id JOIN actor a ON fa.actor_id = a.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY peliculas DESC, a.last_name
LIMIT 5;

# E2: Las 10 películas más alquiladas, con cantidad de alquileres.
SELECT f.film_id, f.title, COUNT(*) as alquileres
FROM rental r JOIN inventory i ON r.inventory_id = i.inventory_id JOIN film f ON i.film_id = f.film_id
GROUP BY f.film_id, f.title
ORDER BY alquileres DESC, f.title
LIMIT 10;

# E3: Los 5 países con más clientes
SELECT co.country, COUNT(*) as clientes
FROM customer c 
	JOIN store s ON c.store_id  = s.store_id 
	JOIN address a ON s.address_id = a.address_id 
	JOIN city ci ON a.city_id = ci.city_id
	JOIN country co ON ci.country_id = co.country_id
GROUP BY co.country	
ORDER BY clientes DESC, co.country
LIMIT 5;

# E4: Porcentaje de alquileres devueltos con retraso.
SELECT ROUND(100 * SUM(r.return_date > DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY)) / COUNT(*), 2) as pct_tardio
FROM rental r 
	JOIN inventory i ON r.inventory_id = i.inventory_id
	JOIN film f ON i.film_id = f.film_id
WHERE r.rental_date IS NOT NULL

# E5: Duración promedio de alquiler por categoría, en días.
SELECT c.name, ROUND(AVG(TIMESTAMPDIFF(MINUTE, r.rental_date, r.return_date)) / 1400, 2) as dias_promedio
FROM rental r
	JOIN inventory i ON r.inventory_id = i.inventory_id
	JOIN film f ON i.film_id = f.film_id
	JOIN film_category fc ON f.film_id = fc.film_id
	JOIN category c ON fc.category_id = c.category_id
WHERE r.rental_date IS NOT NULL
GROUP BY c.category_id, c.name
ORDER BY dias_promedio DESC

# E6: Actores que nunca trabajaron en una película con rating R
SELECT a.actor_id, a.first_name, a.last_name
FROM actor a
WHERE NOT EXISTS (
	SELECT 1
	FROM film_actor fa 
		JOIN film f ON fa.film_id = f.film_id
	WHERE fa.actor_id = a.actor_id AND f.rating = 'R'
)

# E7: Ingresos por mes
SELECT DATE_FORMAT(payment_date,'%Y-%m') AS mes, SUM(amount) AS ingresos
FROM payment
GROUP BY mes 
ORDER BY mes 

# E8: Películas que están en el inventario de la tienda 1 pero no en el de la tienda 2.
SELECT DISTINCT f.film_id, f.title
FROM film f 
	JOIN inventory i ON f.film_id = i.film_id AND i.store_id = 1
WHERE NOT EXISTS (
	SELECT 1 FROM inventory i2 
	WHERE i2.film_id = f.film_id AND i2.store_id = 2);

# E9: El cliente que más alquileres tiene y cuántos. 
SELECT r.customer_id, COUNT(*) AS alquileres
FROM rental r
GROUP BY r.customer_id
ORDER BY alquileres DESC, customer_id
LIMIT 1;

# E10: Cantidad de clientes por tienda y su gasto promedio.
SELECT c.store_id, 
	COUNT(DISTINCT c.customer_id) as clientes, 
	ROUND(SUM(p.amount) / COUNT(DISTINCT c.customer_id), 2) as gasto_promedio
FROM customer c 
	JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.store_id


