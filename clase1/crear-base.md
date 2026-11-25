# creación de bases de datos
Puedes crear una base de datos vamos a utilizar el comando *CREATE DATABASE*

En el panel de código vamos a escribir:
```sql
CREATE DATABASE mi_base;
```
En el nombre de la base de datos no debo
1. Tener símbolos excepto el _ (guión bajo)
2. Tener espacios
3. El nombre de una base de datos existente


Para nuestro curso nos vamos a referir a una base de datos llamada "introdb"

```sql
CREATE DATABASE introdb;
```

Ejemplo avanzado:
> Ejemplo avanzado
```sql
    CREATE DATABASE nombre
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ci;
```


## Eliminar una base de datos
Para eliminar una base de datos
utilizamos el comando *DROP DATABASE*

En el panel de código escribimos:

```sql
    DROP DATABASE nombreBasae;
```