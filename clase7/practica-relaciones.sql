-- obtener titulo, genero, anio
SELECT titulo, genero, anio
  FROM peliculas, generos
 WHERE peliculas.idGenero = generos.idGenero;

-- obtener titulo, genero, director, anio
SELECT titulo, genero, nombre, apellido, anio
  FROM peliculas, generos, directores
 WHERE peliculas.idGenero = generos.idGenero
  AND  peliculas.idDirector = directores.idDirector;

-- obtener titulo, genero, director, anio, pais
SELECT titulo, genero, nombre, apellido, anio, pais
FROM peliculas, generos, directores, paises
WHERE peliculas.idGenero = generos.idGenero
  AND peliculas.idDirector = directores.idDirector
  AND peliculas.idPaisOrigen = paises.idPais;

-- -------
-- obtener titulo, genero, anio
SELECT titulo, genero, anio
  FROM peliculas
  JOIN generos
    ON peliculas.idGenero = generos.idGenero;

-- obtener titulo, genero, director, anio
SELECT titulo, genero, nombre, apellido, anio
  FROM peliculas
  JOIN generos
    ON peliculas.idGenero = generos.idGenero
  JOIN directores
    ON peliculas.idDirector = directores.idDirector;

-- obtener titulo, genero, director, anio, pais
SELECT titulo, genero, nombre, apellido, anio, pais
FROM peliculas
  JOIN generos
    ON peliculas.idGenero = generos.idGenero
  JOIN directores
    ON peliculas.idDirector = directores.idDirector
  JOIN paises
    ON peliculas.idPaisOrigen = paises.idPais;