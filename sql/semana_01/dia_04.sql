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

# E2: 
