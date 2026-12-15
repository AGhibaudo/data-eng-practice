# Día 1
Ejercicio 1:
Se podrían filtrar por tre scolumnas:
1. Año de lanzamiento (release_year)
2. Duración de la renta (rental_duration)
3. Duración (Length).

Experimiento: Al utilizar un alias en el select y querer reutilizarlo en el where, no estamos refiriendonos a la columna de nuestra BD
por ende, no podriamos ejecutar la consulta.

1. Orden de ejecución:
- FROM: Se elige la tabla para obtener los registros de la BD.
- JOIN: Obtiene registros de datos coincidentes de otras tablas.
- WHERE: Filtra los datos base.
- GROUP BY: Agrupa los datos.
- HAVING: Filtra los datos resultantes de la agrupación.
- SELECT: Obtiene los datos finales.
- ORDER BY: Ordena los datos finales.
- LIMIT: Recorta el resultado ya ordenado.

2. El comportamiento depende del collation de la columna, no del like en sí, con collation por defecto,
la comparación ignora mayúsculas y también acentos.
LIKE BINARY compara byte a byte, permitiendo distinguir ambas cosas.
