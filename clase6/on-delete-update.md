| Opción | Qué hace en `ON DELETE` / `ON UPDATE` | Requisito o nota importante en MySQL |
| :--- | :--- | :--- |
| **`RESTRICT`** | Bloquea el borrado o actualización en la tabla padre si existen filas hijas relacionadas. | Opción segura para evitar borrar o romper datos referenciados. |
| **`NO ACTION`** | En MySQL se comporta igual que `RESTRICT`: impide la operación si hay filas hijas relacionadas. | Equivalente práctico a `RESTRICT` en `InnoDB`. |
| **`CASCADE`** | Borra o actualiza automáticamente las filas hijas relacionadas cuando cambia o se borra la fila padre. | Úsalo con cuidado: en `ON DELETE CASCADE` puede eliminar muchos registros en cascada. |
| **`SET NULL`** | Pone en `NULL` la columna foránea en las filas hijas cuando se borra o actualiza la fila padre. | La columna foránea debe permitir `NULL` (no puede tener `NOT NULL`). |
| **`SET DEFAULT`** | Es aceptada al parsear la sentencia, pero no está soportada en `InnoDB`. | Provoca un error al ejecutarse en tablas `InnoDB`. |