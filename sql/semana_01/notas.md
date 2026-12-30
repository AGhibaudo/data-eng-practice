# Día 1 - Entorno y SELECT
Ejercicio 1:
Se podrían filtrar por tre scolumnas:
1. Año de lanzamiento (release_year)
2. Duración de la renta (rental_duration)
3. Duración (Length).

Experimiento: Al utilizar un alias en el select y querer reutilizarlo en el where, no estamos refiriendonos a la columna de nuestra BD
por ende, no podriamos ejecutar la consulta.
---
## ¿En qué orden evalúa MySQL un query y por qué importa? 
1. Orden de ejecución:
- FROM: Se elige la tabla para obtener los registros de la BD.
- JOIN: Obtiene registros de datos coincidentes de otras tablas.
- WHERE: Filtra los datos base.
- GROUP BY: Agrupa los datos.
- HAVING: Filtra los datos resultantes de la agrupación.
- SELECT: Obtiene los datos finales.
- ORDER BY: Ordena los datos finales.
- LIMIT: Recorta el resultado ya ordenado.

## ¿Cómo se comporta LIKE con mayúsculas en MySQL y cómo lo cambiás?
2. El comportamiento depende del collation de la columna, no del like en sí, con collation por defecto,
la comparación ignora mayúsculas y también acentos.
LIKE BINARY compara byte a byte, permitiendo distinguir ambas cosas.

## Experimento
> ¿Que pasa si usamos un alias del SELECT en el WHERE?

El utilizar el ALIAS en un WHERE es un error, se debe a como se ejecutan las consultas, ya que en el orden de ejecución primero se encuentra el WHERE antes que el SELECT, por ende al hacer referencia a una columna dentro de la cláusula SELECT (la definida como horas), esta todavía no existe, porque no se ejecuto, por ende nos da un error en donde nuestro WHERE no encuentra esa columna denotada en el alias.

# Día 2 - JOINs

## ¿Cuándo un LEFT JOIN te da NULL y cómo lo aprovechás para encontrar 'lo que no existe'?
1. El LEFT JOIN conserva todas las filas de la tabla izquierda, cuando no tiene relación con la tabla de la derecha (pareja), estas columnas salen como nulas (NULL)
* Este null sirve filtrando por ejemplo WHERE primary_key_tabla_derecha IS NULL, nos quedarán solo las filas de la izquierda que no tengan correspondencia.
> ¿Cuando no debemos usarlo ?
* Cuando filtramos por una columna que nunca sea NULL en una fila real (primary key o la columna del join), porque si usamos una columna que pueda ser NULL de verdad, mezclámos filas sin parejas con fials que sí tienen parejas, pero con ese dato vacio. Y un IS NOT NULL sobre es lo mismo que realizar un INNER JOIN.
## Si pongo una condición de la tabla derecha en el WHERE de un LEFT JOIN, ¿qué pasa con el resultado?
2. Las filas sin pareja tienen NULL en esa columna, la condición se cumple y esas filas se descartan.
* El LEFT JOIN funciona como un INNER JOIN y perdemos filas que queríamos conservar.
* Alternativa: Poner la condición en el ON, donde decidimos qué filas de la derecha se emparejan, y las de la izquierda sin pareja se conservan con null.
### Ejemplos
El WHERE se comporta como un INNER JOIN
> SELECT COUNT(DISTINCT f.film_id) FROM film f LEFT JOIN inventory i ON i.film_id = f.film_id WHERE i.store_id = 1;

El ON conserva todas las películas

> SELECT COUNT(DISTINCT f.film_id) FROM film f LEFT JOIN inventory i ON i.film_id = f.film_id AND i.store_id = 1;

# Día 3 - Agregaciones

## ¿Cuándo usás WHERE y cuándo HAVING? Dame un ejemplo con payment
* WHERE se encarga de filtrar las fiilas individuales antes de que se agrupen los datos.
* HAVING filtra los grupos ya formados una vez aplicadas las funciones de agregación (SUM, COUNT, AVG, etc).
Ejemplo
```
    SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total
    FROM customer c JOIN payment p ON c.customer_id = p.customer_id 
    WHERE c.first_name LIKE 'E%'
    GROUP BY c.customer_id, c.first_name, c.last_name
    HAVING SUM(p.amount) >= 125    
```

## ¿Por qué COUNT(*) y COUNT(columna) pueden dar distinto?
* COUNT(*) -> Cuenta el total de filas que tiene la tabla (o que cumplen el filtro WHERE), sin importar si sus columnas contienen valores nulos o no.
* COUNT(columna) -> Cuenta únicamente la cantidad de filas donde esa columna en específico no sea NULL. Por lo tanto, si la tabla tiene X filas y esa columna tiene valores NULL, el resultado será X - cantidad de valores NULL.

## Experimento
> Provocá dos errores a propósito. 
    
1) Seleccioná first_name y SUM(amount) sin poner first_name en el GROUP BY (con GROUP BY customer_id). 
* Error 1055 (ONLY_FULL_GROUP_BY): first_name no está en el GROUP BY ni dentro de una agregación, y MySQL
no sabe qué valor mostrar. Se corrige agregando la columna al GROUP BY.
2) Filtrá categorías con WHERE COUNT(*) > 60. Leé cada error y explicá con el orden de evaluación qué está mal.
*  Error 1111 (Invalid use of group function): WHERE se evalúa antes de agrupar, cuando COUNT(*) todavía no
existe. Se corrige haciendo uso de HAVING.

# Día 4 - Subconsultas y CTEs

## ¿Qué es una subconsulta correlacionada y por qué puede ser lenta?
* Una subconsulta correlacionada es uan consulta interna que depende de valores de la consulta externa y que es evaluada por cada fila que procesa esa consulta externa.
* Esta puede ser lenta en tablas grandes, ya que al evaluar cada fila si tenemos una tabla grande, reduciria el rendimiento.

## ¿Cuándo preferís una CTE a una subconsulta?
* Cuando queremos mejorar la legibilidad de nuestro código, para al reutilización de esta en la misma consulta.
* La legibilidad nos ayuda a poder probar cada bloque por separado.
* También se puede utilizar para consultas recursivas, siendo la única forma estándar de recorrer jerarquías o árboles.

# Día 5 - Git

## Por qué conviene trabajar en ramas?
Conviene trabajar en ramas porque permite avanzar en paralelo sin romper lo que ya funciona, logrando probar ideas o soluciones a problemas, cambios de çodigo, entre otros.
## ¿Qué hace cada comando: add, commit, push, merge?
* *add*: Permite especificar que archivos queremos controlar.
* *commit*: Permite confirmar los cambios.
* *push*: Permite enviar los cambios al servidor.
* *merge*: Permite combinar una rama con otra.

# Día 6 - Práctica mixta

##  Explicá ETL vs ELT con un ejemplo de tus datos.
- ETL: Extraemos los datos de una fuente de datos, transformamos los datos que vengan por defecto mal formateados, con valores nulos o con valores atípicos, los cargamos de forma que tengamos un conjunto de datos limpios.
Ejemplo:
* Un script que lea los pagos, descarte aquellos pagos con valores nulos, convierta las fechas y carga solo la tabla limpia de la BD.
- ELT: Extraemos, cargamos a un almacenamiento de datos (Data Warehpise ej), luego esto lo transformamos.
Ejemplo:
* Se copia la Tabla tal cual, luego se crea una tabla limpia a partir de ella.

##  ¿Qué problemas aparecen cuando varios joins multiplican filas?
Al unir una tabla con otra en relación 1:N o N:M y la unión no oesta del lado de muchos, cada fila del lado uno se repite una vez por cad apareja que tenga, si esta tiene muchos joins, estas repeticiones se multiplican entre sí. 
Esto causa:
* Filas duplicadas en el resultado.
* Más volumen, ya que el reusltado intermedio crece y el query es más lento y más caro.
* Agregaciones con reusltados erroneos, ya que cuentan la misma fila varias veces y los totales quedan mal (SUM y COUNT).

# Día 7 - Repaso
Repaso de conceptos varios: Agregaciones, Subqueries, CTE