-- MySQL dump 10.13  Distrib 8.0.43, for macos15 (x86_64)
--
-- Host: 127.0.0.1    Database: introdb88036
-- ------------------------------------------------------
-- Server version	9.0.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `idCliente` smallint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `dni` int unsigned NOT NULL,
  `telefono` varchar(30) NOT NULL,
  `email` varchar(60) DEFAULT NULL,
  `fechaAlta` date NOT NULL,
  PRIMARY KEY (`idCliente`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Lucía','González',30123456,'1123456789','lucia.gonzalez@mail.con','2024-05-12'),(2,'Martín','Pérez',28987654,'1139876543','martin.perez@mail.com','2024-06-01'),(3,'Sofía','Ramírez',32555444,'1144455566','sofia.ramirez@mail.com','2024-06-15'),(4,'Carlos','López',27666777,'1155566677','carlos.lopez@mail.com','2024-06-20'),(5,'Ana','Martínez',33444555,'1166679788','any.martinez@mail.com','2024-06-25'),(6,'Diego','Fernández',34112233,'1122334455','diego.fernandez@mail.com','2024-07-02'),(7,'Valentina','Díaz',35223344,'1133445566','valentina.diaz@mail.com','2024-07-05'),(8,'Mateo','Ruiz',29334455,'1144556677','mateo.ruiz@mail.com','2024-07-10'),(9,'Camila','Torres',36445566,'1155667788','camila.torres@mail.com','2024-07-14'),(10,'Lucas','Sosa',31556677,'1166778899','lucas.sosa@mail.com','2024-07-19'),(11,'Martina','Castro',37667788,'1122446688','martina.castro@mail.com','2024-07-23'),(12,'Nicolás','Ortiz',26778899,'1133557799','nicolas.ortiz@mail.com','2024-08-01'),(13,'Julieta','Silva',38889900,'1144668800','julieta.silva@mail.com','2024-08-06'),(14,'Tomás','Núñez',30990011,'1155779911','tomas.nunez@mail.com','2024-08-11'),(15,'Agustina','Molina',39101122,'1166880022','agustina.molina@mail.com','2024-08-15'),(16,'Franco','Vega',28212233,'1122558811','franco.vega@mail.com','2024-08-20'),(17,'Florencia','Ramos',40323344,'1133669922','florencia.ramos@mail.com','2024-08-25'),(18,'Sebastián','Medina',32434455,'1144770043','sebastian.medina@mail.com','2024-09-02'),(19,' Micaela','Herrera',41545566,'1155881144','micaela.herrera@mail.com','2024-09-07'),(20,'Joaquín','Aguirre',27656677,'1166992255','joaquin.aguirre@mail.com','2024-09-12'),(21,'Candela','Benítez',42767788,'1122669933','candela.benitez@mail.com','2024-09-18'),(22,'Ignacio','Navarro',33878899,'1133770044','ignacio.navarro@mail.com','2024-09-22'),(23,'Rocío','Acosta',43989900,'1144881155','rocio.acosta@mail.com','2024-09-28'),(24,'Lautaro','Cabrera',29091011,'1155992266',NULL,'2024-10-03'),(25,'Bianca','Gutiérrez',44102122,'1166003377','bianca.gutierrez@mail.com','2024-10-10');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores`
--

DROP TABLE IF EXISTS `proveedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedores` (
  `id_proveedor` smallint unsigned NOT NULL AUTO_INCREMENT,
  `razon_social` varchar(100) NOT NULL,
  `cuit` bigint unsigned NOT NULL,
  `telefono` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `direccion` varchar(100) NOT NULL,
  PRIMARY KEY (`id_proveedor`),
  UNIQUE KEY `cuit` (`cuit`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
INSERT INTO `proveedores` VALUES (1,'Distribuidora del Sur S.A.',30711223349,'1141223344','ventas@distribuidoradelsur.com.ar','Av. Rivadavia 4520, CABA'),(2,'TecnoInsumos Buenos Aires S.R.L.',30712345678,'1142334455','contacto@tecnoinsumosba.com.ar','Av. Córdoba 2890, CABA'),(3,'Logística Río de la Plata S.A.',30713456789,'1143445566','operaciones@logisticarlp.com.ar','Av. Huergo 1140, CABA'),(4,'Papelera Central S.R.L.',30714567890,'1144556677','pedidos@papeleracentral.com.ar','Av. Entre Ríos 1650, CABA'),(5,'Soluciones Gráficas del Plata',20321122334,'1145667788','info@graficasdelplata.com.ar','Defensa 820, San Telmo, CABA'),(6,'Mayorista Alimentos Andinos S.A.',30715678901,'1146778899','compras@alimentosandinos.com.ar','Av. Juan B. Justo 3410, CABA'),(7,'Ferretería Industrial Norte S.R.L.',30716789012,'1147889900','ventas@ferreinorte.com.ar','Av. Cabildo 3980, Núñez, CABA'),(8,'Servicios de Limpieza Urbana S.A.',30717890123,'1148990011','administracion@limpiezaurbana.com.ar','Av. Corrientes 5120, Villa Crespo, CABA'),(9,'Importadora Electrónica Sur S.R.L.',30718901234,'1150112233','soporte@importadorasur.com.ar','Lavalle 1430, CABA'),(10,'Packing y Envases Pampeanos S.A.',30719012345,'1151223344','cotizaciones@packingpampeano.com.ar','Av. Directorio 2740, Flores, CABA'),(11,'Redes y Telecomunicaciones Metrópoli',30720123456,'1152334455','noc@redesmetropoli.com.ar','Florida 640, CABA'),(12,'Química Industrial del Oeste S.R.L.',30721234567,'1153445566','ventas@quimicaoeste.com.ar','Av. Gaona 4190, CABA'),(13,'Maderera y Herrajes San Martín',27283344556,'1154556677','contacto@madererasanmartin.com.ar','Av. Warnes 1820, CABA'),(14,'Transporte de Cargas Porteño S.A.',30722345678,'1155667788','logistica@cargasporteno.com.ar','Av. Suárez 2150, Barracas, CABA'),(15,'Uniformes y Seguridad Laboral S.R.L.',30723456789,'1156778899','ventas@seguridadlaboral.com.ar','Av. Santa Fe 3280, CABA'),(16,'Repuestos Automotor Centro S.A.',30724567890,'1157889900','mostrador@repuestoscentro.com.ar','Av. San Juan 2490, CABA'),(17,'Bebidas y Refrescos del Litoral S.R.L.',30725678901,'1158990011','pedidos@bebidaslitoral.com.ar','Av. Belgrano 2960, CABA'),(18,'Mobiliario y Equipamiento Oficina S.A.',30726789012,'1159001122','proyectos@oficinaequipamiento.com.ar','Av. Callao 1180, Recoleta, CABA'),(19,'Insumos Médicos y Laboratorio S.R.L.',30727890123,'1160112233','ventas@insumoslab.com.ar','Marcelo T. de Alvear 2140, CABA'),(20,'Energía y Climatización Integral S.A.',30728901234,'1161223344','servicio@climatizacionintegral.com.ar','Av. Congreso 4850, Villa Urquiza, CABA');
/*!40000 ALTER TABLE `proveedores` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 11:33:37
