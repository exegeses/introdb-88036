# Filtrado de registros
Cuándo ejecutamos una consulta sin ningún filtro, obtenemos un listado de todos los registros que hay dentro de una tabla.
Implementar un filtro significa poner una condición para indicar que registros queremos obtener.
Pone implementar un filtro usamos la palabra reservada *WHERE*

```sql
SELECT * 
    FROM marcas
   WHERE id_marca = 4; -- "LG"
   
-- obtener un listado de productos con los productos de la marca "LG"
SELECT producto, precio, id_marca
    FROM productos
   WHERE id_marca = 4;
```
```sql
-- obtener un listado de productos con un precio hasta 1000
SELECT producto, precio
    FROM productos
   WHERE precio <= 1000
    ORDER BY precio;
```
```sql
-- obtener nombre, apellido y teléfono de los clientes con apellido "González"
SELECT nombre, apellido, telefono
   FROM clientes
  WHERE apellido = "González";
```
```sql
-- productos de la marca uno con un precio hasta 1200
SELECT producto, precio, id_marca
    FROM productos
  WHERE id_marca = 1
    AND precio <= 1200
  ORDER BY precio;
```
```sql
-- listado de los productos de las marcas 1, 4, 8, 10
SELECT producto, precio, id_marca
    FROM productos
   WHERE id_marca IN(1,4,8,10)
    ORDER BY precio;
```
```sql
-- obtener un listado de productos con un precio entre 100 y 1000
SELECT producto, precio
    FROM productos
   WHERE precio >= 100
    AND precio <= 1000
  ORDER BY precio;
```
Uso de BETWEEN: cuándo estemos trabajando con rangos provenientes de una misma columna, podemos utilizar la palabra reservada *BETWEEN*
```sql
SELECT producto, precio
  FROM productos
  WHERE precio 
			BETWEEN 100 AND 1000;

SELECT nombre, apellido, fechaAlta
  FROM clientes
  WHERE fechaAlta BETWEEN '2024-06-01' AND '2024-08-31';
```
