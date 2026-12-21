# Consultas con relaciones
Cuándo queramos obtener datos provenientes de dos o más tablas, debemos implementar relaciones.
Tenemos dos técnicas para lograrlo

1. Relación implícita
2. Relacion explícita (JOIN)


## 1. Relación implícita
Para lograr esta técnica, debemos mencionar después del *FROM* el listado de todas las tablas que intervienen en la consulta.
Y luego mediante un filtro igualamos la clave for´anea de la tabla principal con la clave primaria de la otra tabla.

Sintaxis: 
```sql
SELECT campoTabla1, campoTabla1, campoTabla2
  FROM tabla1, tabla2
  WHERE tabla1.fk = tabla2.pk;

SELECT campoTabla1, campoTabla1, campoTabla2, campoTabla3
  FROM tabla1, tabla2, tabla3
 WHERE tabla1.fk = tabla2.pk
  AND tabla1.fk = tabla3.pk;
```

Ejemplos prácticos: 
```sql
SELECT producto, precio, marca
  FROM productos, marcas
  WHERE productos.id_marca = marcas.id_marca;

SELECT producto, precio, categoria
  FROM productos, categorias
  WHERE productos.id_categoria = categorias.id_categoria; 

SELECT producto, precio, marca, categoria
  FROM productos, marcas, categorias
  WHERE productos.id_marca = marcas.id_marca
    AND productos.id_categoria = categorias.id_categoria;
```

## 2. Relacion explícita (JOIN)
Para lograr esta relación, no mencionamos en el listado de las tablas (después del *FROM*) todas las tablas necesarias.
Sólo mencionamos una única tabla.
Para mencionar la otra tabla utilizamos la palabra reservada *JOIN*
Finalmente mediante la palabra reservada *ON* igualamos la clave foránea de la primera tabla con la clave primaria de la otra tabla.

Sintaxis:
```sql
SELECT campoTabla1, campoTabla1, campoTabla2
  FROM tabla1
  JOIN tabla2
    ON tabla1.fk = tabla2.pk;

SELECT campoTabla1, campoTabla1, campoTabla2, campoTabla3
  FROM tabla1
  JOIN tabla2
    ON bla1.fk = tabla2.pk
  JOIN tabla3
    ON tabla1.fk = tabla3.pk;
```

Ejemplos prácticos:
```sql
SELECT producto, precio, marca
  FROM productos
  JOIN marcas
    ON productos.id_marca = marcas.id_marca;

SELECT producto, precio, categoria
  FROM productos
  JOIN categorias 
    ON productos.id_categoria = categorias.id_categoria;

SELECT producto, precio, marca, categoria
  FROM productos
  JOIN marcas 
    ON productos.id_marca = marcas.id_marca
  JOIN categorias
    ON productos.id_categoria = categorias.id_categoria;
```

