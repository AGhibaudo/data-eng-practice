# Ejercicios

# E1: Clientes cuyo gasto total supera el gasto promedio por cliente

-- Subconsulta
SELECT a.customer_id, a.total 
FROM customer c JOIN (SELECT customer_id, SUM(amount) AS total
					  FROM payment 
					  GROUP BY customer_id
) a ON c.customer_id = a.customer_id
WHERE a.total > (SELECT AVG(total) 
				FROM (SELECT SUM(amount) AS total 
						FROM payment 
						GROUP BY customer_id) b);

-- CTE
WITH gasto AS (
	SELECT customer_id, SUM(amount) AS total
	FROM payment
	GROUP BY customer_id
)
SELECT customer_id, total
FROM gasto 
WHERE total > (SELECT AVG(total) FROM gasto)

# E2: Películas cuya duración supera el promedio de duración de su mismo rating
SELECT f.title, f.`length`, f.rating
FROM film f
WHERE f.`length` > (SELECT AVG(f1.`length`)
				FROM film f1
				WHERE f1.rating  = f.rating)

# E3: Películas que nunca fueron alquiladas, con NOT EXISTS y con LEFT JOIN
SELECT  f.film_id, f.title
FROM film  f 
	LEFT JOIN inventory i ON f.film_id = i.film_id 
	LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;

-- Con NOT EXISTS
SELECT f.film_id, f.title
FROM film f
WHERE NOT EXISTS (
	SELECT 1
	FROM inventory i 
	JOIN rental r ON r.inventory_id = i.inventory_id
	WHERE i.film_id = f.film_id
);

# E4: Ingresos por tienda y qué porcentaje del total representa cada una
WITH ingresos_por_tienda AS (
  SELECT c.store_id, SUM(p.amount) AS ingresos
  FROM payment p
  JOIN customer c ON c.customer_id = p.customer_id
  GROUP BY c.store_id
),
total AS (
  SELECT SUM(ingresos) AS total FROM ingresos_por_tienda
)
SELECT pt.store_id,
       pt.ingresos,
       ROUND(100 * pt.ingresos / t.total, 2) AS porcentaje
FROM ingresos_por_tienda pt
CROSS JOIN total t;

# E5: Las 5 categorías con más ingresos, encadenando payment, rental, inventory, film, film_category y category
SELECT c.name, SUM(p.amount) AS ingresos
FROM payment p 
	JOIN rental r ON p.rental_id = r.rental_id
	JOIN inventory i ON r.inventory_id = i.inventory_id
	JOIN film_category fc ON fc.film_id = i.film_id
	JOIN category c ON fc.category_id = c.category_id 
GROUP BY c.category_id, c.name
ORDER BY ingresos DESC
LIMIT 5;

# Experimento
/*
Es mucho más simple leer una CTE que una Nested Subquery  
 */
