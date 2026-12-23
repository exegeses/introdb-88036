# tabla que relaciona productos con proveedores
create table productos_proveedores
(
    id_producto smallint unsigned not null,
    id_proveedor smallint unsigned not null,
    foreign key (id_producto) references productos (id_producto),
    foreign key (id_proveedor) references proveedores (id_proveedor)
);

