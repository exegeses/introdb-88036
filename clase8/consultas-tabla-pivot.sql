# consultas a través de una tabla pivot
/*
    Obtener
       producto, precio (productos)
       razon_social, telefono (proveedores)
*/
select producto, precio, razon_social, telefono
  from productos as prd
   join productos_proveedores as pp
    on prd.id_producto = pp.id_producto
   join proveedores as prv
        on pp.id_proveedor = prv.id_proveedor;

/*
    Obtener
        titulo, rating (peliculas)
        nombre, apellido (actores)
*/
select titulo, rating, nombre, apellido
  from actores
  join peliculas_actores
    on actores.idActor = peliculas_actores.idActor
  join peliculas
    on peliculas.idPelicula = peliculas_actores.idPelicula;