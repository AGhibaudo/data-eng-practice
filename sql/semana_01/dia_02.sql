# Ejercicios

# E1: Título de cada película junto al nombre de su categoría.
SELECT f.title, c.name
FROM film f JOIN film_category fc ON f.film_id = fc.film_id JOIN category c ON fc.category_id = c.category_id;

# E2: Nombre completo de todos los actores de la película "ACADEMY DINOSAUR"
SELECT a.first_name, a.last_name
FROM film f JOIN film_actor fa ON f.film_id = fa.film_id JOIN actor a ON fa.actor_id = a.actor_id
WHERE f.title = 'ACADEMY DINOSAUR';

# E3: Cada cliente con su ciudad y país. Luego, los 10 países con más clientes.
SELECT c.customer_id, c.first_name, c.last_name, ci.city, co.country
FROM customer c JOIN address a ON c.address_id = a.address_id 
JOIN city ci ON a.city_id = ci.city_id
JOIN country co ON ci.country_id = co.country_id;

SELECT co.country, COUNT(*) as cant_clientes
FROM customer c JOIN address a ON c.address_id = a.address_id 
JOIN city ci ON a.city_id = ci.city_id
JOIN country co ON ci.country_id = co.country_id
GROUP BY(co.country)
ORDER BY cant_clientes DESC
LIMIT 10;

# E4: Cada película con su cantidad de copias en inventory, incluyendo las que no tienen ninguna
SELECT f.film_id, f.title, count(i.inventory_id) AS copias
FROM film f LEFT JOIN inventory i ON f.film_id = i.film_id
GROUP BY f.film_id, f.title
ORDER BY copias, f.title;

/* E5: Todos los clientes con su cantidad de alquileres, incluyendo los que no alquilaron nada. Después, solo
los que nunca alquilaron. */
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) as rentas
FROM customer c LEFT JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) as rentas
FROM customer c LEFT JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_id IS NULL
GROUP BY c.customer_id, c.first_name, c.last_name;

# E6: 20 pares de películas distintas con la misma duración y el mismo rating.
SELECT f1.title AS pelicula_1, f2.title AS pelicula_2, f1.`length`, f1.rating
FROM film f1 JOIN film f2 ON f1.`length` = f2.`length` AND f1.rating = f2.rating AND f1.film_id < f2.film_id
ORDER BY f1.`length`, f1.rating
LIMIT 20;

# E7: Películas con copias en la tienda 1
SELECT COUNT(DISTINCT f.film_id) AS peliculas_con_copias
FROM film f JOIN inventory i ON f.film_id = i.film_id JOIN store s ON i.store_id = s.store_id AND s.store_id = 1;

SELECT COUNT(DISTINCT f.film_id) AS peliculas_con_copias
FROM film f JOIN inventory i ON f.film_id = i.film_id JOIN store s ON i.store_id = s.store_id
WHERE s.store_id = 1;
# El WHERE se evalúa luego del JOIN y se encarga de eliminar filas con store_id NULO (NULL)

/* Experimento
Experimento de duplicación por join. Ejecutá los tres queries y explicá por qué difieren:
SELECT COUNT(*) FROM film;
SELECT COUNT(*) FROM film f JOIN film_actor fa ON fa.film_id = f.film_id;
SELECT COUNT(*), COUNT(DISTINCT f.film_id) FROM film f JOIN film_actor fa ON fa.film_id = f.film_id;
*/
SELECT COUNT(*) FROM film; # Acá solamente se cuentan las películas 

SELECT COUNT(*) FROM film f JOIN film_actor fa ON fa.film_id = f.film_id;
/*
# Acá contamos las películas en donde los actores estan, 
osea si hay un actor en 3 películas se suma ese 3, porque estamos contandos pares película-actor. 
*/

SELECT COUNT(*), COUNT(DISTINCT f.film_id) FROM film f JOIN film_actor fa ON fa.film_id = f.film_id; # Acá mostramos aquellos actores que están en distintas películas
/*
Igual que arriba, salvo que tenemos un DISTINCT de las películas, por ende también contamos la cantidad de películas distintas
en donde hay actores, ya que puede haber películas que no tenga actores. 
 */



