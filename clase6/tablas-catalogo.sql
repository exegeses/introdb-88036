# tablas proyecto catálogo
create table marcas
(
    id_marca tinyint unsigned auto_increment primary key,
    marca varchar(50) unique not null
);

create table categorias
(
    id_categoria tinyint unsigned auto_increment primary key,
    categoria varchar(50) unique not null
);

create table productos
(
    id_producto smallint unsigned auto_increment primary key,
    producto varchar(100) unique not null,
    precio decimal(10,2) not null,
    id_marca tinyint unsigned not null,
    id_categoria tinyint unsigned not null,
    descripcion varchar(1000) not null,
    imagen varchar(50) not null,
    activo boolean not null,
    foreign key (id_marca) references marcas (id_marca),
    foreign key (id_categoria) references categorias (id_categoria)
);
