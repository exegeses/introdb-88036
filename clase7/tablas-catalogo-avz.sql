# ejemplo un poquito más avanzado para la tabla productos
CREATE TABLE productos
(
   id_producto SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
   producto VARCHAR(100) UNIQUE NOT NULL,
   precio DECIMAL(10,2) NOT NULL,
   id_marca TINYINT UNSIGNED NOT NULL,
   id_categoria TINYINT UNSIGNED NOT NULL,
   descripcion VARCHAR(1000) NOT NULL,
   imagen VARCHAR(50) NOT NULL,
   activo BOOLEAN NOT NULL,
   CONSTRAINT fk_productos_marcas
       FOREIGN KEY (id_marca) REFERENCES marcas (id_marca)
       ON DELETE RESTRICT
       ON UPDATE CASCADE,
   CONSTRAINT fk_productos_categorias
       FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria)
       ON DELETE RESTRICT
       ON UPDATE CASCADE
) ENGINE=InnoDB;