create table proveedores
(
    id_proveedor smallint unsigned auto_increment primary key,
    razon_social varchar(100) not null,
    cuit bigint unsigned unique not null,
    telefono varchar(30) not null,
    email varchar(50) not null,
    direccion varchar(100) not null
);
