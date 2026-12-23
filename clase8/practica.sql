# práctica integradora
-- uniendo 2 tablas
-- obtener título año y país de origen
select titulo, anio, pais
from peliculas
join paises
  on peliculas.idPaisOrigen = paises.idPais;

-- uniendo 3 tablas
-- obtener título, género, anio, pais
select titulo, genero, anio, pais
from peliculas
join paises
  on peliculas.idPaisOrigen = paises.idPais
join generos
  on peliculas.idGenero = generos.idGenero;

-- obtener título, género, anio, pais
--  de los géneros "Animación" y "Ciencia Ficción"
select titulo, genero, anio, pais
from peliculas
 join paises
 on peliculas.idPaisOrigen = paises.idPais
 join generos
 on peliculas.idGenero = generos.idGenero
where genero IN("Animación", "Ciencia Ficción");