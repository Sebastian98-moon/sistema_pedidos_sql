-- ===========================
-- Datos de prueba
-- ===========================

use sistema_pedidos;


INSERT INTO `categorias` VALUES (1,'Tecnologia'),(2,'Musica'),(3,'Electronica'),(4,'Perifericos'),(5,'Instrumentos');

INSERT INTO `clientes` VALUES (1,'Sebastian','seba@gmail.com'),(2,'Rocio','rocio@gmail.com'),(3,'Franco','fran@gmail.com'),(4,'Magik','magik@gmail.com');

INSERT INTO `pedido_producto` VALUES (1,4,1),(2,1,1),(3,5,15),(5,3,2),(6,1,1);

INSERT INTO `pedidos` VALUES (1,'2026-01-22',4),(2,'2026-01-22',1),(3,'2026-01-22',2),(5,'2026-01-23',3),(6,'2026-01-28',4);

INSERT INTO `productos` VALUES (1,'Bajo SG',990000.00,10,5),(2,'Oktubre',5000.00,4,2),(3,'Teclado',29000.00,5,4),(4,'Moto edge 40',750000.00,4,1),(5,'Led',200.00,90,3);