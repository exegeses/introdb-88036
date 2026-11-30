# Creación de tablas en SQL
Podemos crear una tabla mediante el comando *CREATE TABLE*

Requisitos: para poder crear la tabla debemos activar la base de datos primero. 
No se puede interactuar con una base de datos sino la activamos primero.

¿Cómo se activa una base de datos?
Para activar la base de datos usamos el comando **USE**

En la paleta de código escribimos
```sql
USE introdb;
```

Ahora si estamos listos para crear una tabla
Cuándo creemos una tabla debemos ponerle nombre y estructura.
La estructura es nombres de campos, tipos de datos y restricciones.

Para crear una tabla utilizamos el comando *CREATE TABLE*

```sql
CREATE TABLE nombre
(
    nombreCampo tipoDato [restricciones],
    nombreCampo tipoDato [restricciones],
    nombreCampo tipoDato [restricciones],
    nombreCampo tipoDato [restricciones]
);
```

Ejemplo práctico: 
```sql
CREATE TABLE clientes
(
    idCliente smallint unsigned auto_increment primary key,
    nombre varchar(50) not null,
    apellido varchar(50) not null,
    dni int unsigned unique not null,
    telefono varchar(30) not null,
    email varchar(60),
    fechaAlta date not null
);
```

## Eliminar una tabla
Para eliminar una tabla utilizamos el comando **DROP TABLE**

```sql
DROP TABLE nombreTabla;
```

### Ver la estructrura de una tabla
```sql
describe nombreTabla;
```
