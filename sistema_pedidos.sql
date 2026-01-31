
DROP TABLE IF EXISTS `categorias`;
CREATE TABLE `categorias` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



LOCK TABLES `categorias` WRITE;

INSERT INTO `categorias` VALUES (1,'Tecnologia'),(2,'Musica'),(3,'Electronica'),(4,'Perifericos'),(5,'Instrumentos');

UNLOCK TABLES;



DROP TABLE IF EXISTS `clientes`;
CREATE TABLE `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



LOCK TABLES `clientes` WRITE;

INSERT INTO `clientes` VALUES (1,'Sebastian','seba@gmail.com'),(2,'Rocio','rocio@gmail.com'),(3,'Franco','fran@gmail.com'),(4,'Magik','magik@gmail.com');
UNLOCK TABLES;


DROP TABLE IF EXISTS `pedido_producto`;
CREATE TABLE `pedido_producto` (
  `id_pedido` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  PRIMARY KEY (`id_pedido`,`id_producto`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `pedido_producto_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  CONSTRAINT `pedido_producto_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


LOCK TABLES `pedido_producto` WRITE;
INSERT INTO `pedido_producto` VALUES (1,4,1),(2,1,1),(3,5,15),(5,3,2),(6,1,1);
UNLOCK TABLES;



DROP TABLE IF EXISTS `pedidos`;
CREATE TABLE `pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `fecha` date DEFAULT NULL,
  `id_cliente` int DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



LOCK TABLES `pedidos` WRITE;
INSERT INTO `pedidos` VALUES (1,'2026-01-22',4),(2,'2026-01-22',1),(3,'2026-01-22',2),(5,'2026-01-23',3),(6,'2026-01-28',4);
UNLOCK TABLES;


DROP TABLE IF EXISTS `productos`;
CREATE TABLE `productos` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `id_categoria` int DEFAULT NULL,
  PRIMARY KEY (`id_producto`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



LOCK TABLES `productos` WRITE;
INSERT INTO `productos` VALUES (1,'Bajo SG',990000.00,10,5),(2,'Oktubre',5000.00,4,2),(3,'Teclado',29000.00,5,4),(4,'Moto edge 40',750000.00,4,1),(5,'Led',200.00,90,3);
UNLOCK TABLES;


DROP TABLE IF EXISTS `venta_categoria`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = @saved_cs_client;



DROP TABLE IF EXISTS `venta_detallada`;

SET @saved_cs_client     = @@character_set_client;
SET character_set_client = @saved_cs_client;

