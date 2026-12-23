# Alias en SQL
/*
Podemos renombrar el enunciado de una columna
y esto servirá cuando queramos generar un reporte.
La estructura de las tablas no se modifica
de ninguna manera, sino que el cambio es únicamente para el reporte generado.
*/
SELECT  id_producto AS ID,
        producto AS Producto,
        precio  AS Contado,
        precio * 1.05 AS Lista,
        marca AS Marca,
        categoria AS Categoría
  FROM productos
  JOIN marcas
    ON productos.id_marca = marcas.id_marca
  JOIN categorias
    ON productos.id_categoria = categorias.id_categoria;

/* también podemos utilizar un alias
   para los nombres de las tablas1
*/
SELECT  id_producto AS ID,
        producto AS Producto,
        precio AS Contado,
        precio * 1.05 AS Lista,
        marca AS Marca,
        categoria AS Categoría
FROM productos AS p
  JOIN marcas AS m
    ON p.id_marca = m.id_marca
  JOIN categorias AS c
    ON p.id_categoria = c.id_categoria;
