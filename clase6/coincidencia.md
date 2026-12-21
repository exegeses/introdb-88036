# Consultas con operador de coincidencia
En algunos casos vamos a querer obtener registros que tengan como filtro una palabra o fragmento de una palabra.
Por ejemplo obtener todos los productos qué es la columna descripción contengan la palabra "Smart"

```sql
SELECT producto, precio, descripcion
FROM productos
WHERE descripcion = 'Smart';
```
Esta consulta no tiene ningún resultado ya que busca productos que en la columna descripción diga únicamente "Smart".

Si queremos obtener los registros que *contengan* una palabra o fragmento de una palabra debemos reemplazar el símbolo de igual por la palabra reservada *LIKE* combinado con el símbolo de '%' que puede ocupar uno, varios o incluso ningún carácter

```sql
SELECT producto, precio, descripcion
FROM productos
WHERE descripcion LIKE '%smart%';
```