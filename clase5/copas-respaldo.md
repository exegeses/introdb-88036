# Generación de backups (copia de respaldo)
1. En la barra de menús ir a "SERVER"
2. clik en "Data Export"

<img src="server-export.png">

3. En la parte central, del lado izquierdo aparecen todas las bases de datos
4. Seleccionar una o varias que queramos hacer backup
5. En la parte central, del lado derecho aparecen todas las tablas de esa/s base/s (seleccionadas)
6. En la parte inferior hay varias partes

<img src="opciones.png">

7. En el desplegable seleccionar una de estas tres opciones
[] Dump Structure and Data
[] Dump Data only
[] Dump Structure only

Dump Structure only: genera un script de SQL con todos los *CREATE TABLE*
Dump Data only: genera un script de SQL con todos los *INSERT INTO TABLE*
Dump Structure and Data: genera un script de SQL con todos los *CREATE TABLE* y sus con los *INSERT INTO TABLE*

8. En el segmento "Export Opcions"
Seleccionar la opción "Export to Self-Contained File"
En esta parte podemos configurar nombre de archivo y ubicación (carpeta de destino)
9. Pulsar botón que dice "Start Export"
