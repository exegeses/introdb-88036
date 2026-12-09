# Orden de resultados
Cuando obtenemos un listado los registros vienen ordenados de manera predeterminada.
Podemos modificar el criterio de orden utilizando el modificador *ORDER BY*

Ejmplo práctico:
```sql
SELECT apellido, nombre, telefono
FROM clientes
ORDER BY apellido;

-- orden inverso "DESC"
SELECT apellido, nombre, dni
FROM clientes
ORDER BY dni DESC;
```
