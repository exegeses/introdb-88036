# Modificación de registros con SQL
Para modificar un registro dentro de una tabla utilizamos el comando *UPDATE*
Debemos implementar un filtro para indicar cuál es el registro que queremos modificar. 
Implementamos un filtro con la palabra reservada *WHERE* seguida de una condición.

Sintaxis:
```sql
UPDATE nombreTabla
   SET
       campo = valor,
       campo = valor
  WHERE condición;
```

Ejemplo práctico: 
```sql
UPDATE clientes
   SET
       telefono = '1166679788',
       email = 'any.martinez@mail.com'
  WHERE idCliente = 5;
```
## Caso práctico: 
Suponiendo que tenemos una tabla llamada "productos".
Y dentro de la tabla productos tenemos una columna llamada "precio" y otra columna llamada "id_marca".
Si queremos modificar el precio de todos los productos de una misma marca.

```sql
UPDATE productos
   SET
       precio = precio * 1.03
  WHERE id_marca = 25;
```

Variante: modificar el precio de los productos 6, 9 y 12.

```sql
UPDATE productos
   SET
       precio = precio * 1.03
  WHERE id_producto = 6
     OR id_producto = 9
     OR id_producto = 12;
```
```sql
UPDATE productos
   SET
       precio = precio * 1.03
  WHERE id_producto IN(6, 9, 12);
```

----
Safe Update: MySQL Workbench cuenta con un módulo seguro para modificaciones y para bajas.
Si yo me olvido de insertar el filtro **WHERE** me daría error. Pero cuidado que esto no es una característica de lenguaje SQL.