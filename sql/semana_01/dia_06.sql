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

