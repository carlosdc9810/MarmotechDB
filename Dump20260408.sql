-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: marmotech
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `configuracion`
--

DROP TABLE IF EXISTS `configuracion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuracion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `idioma` varchar(10) DEFAULT NULL,
  `notificaciones` tinyint(1) DEFAULT NULL,
  `dias_alerta` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `fk_config_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuracion`
--

LOCK TABLES `configuracion` WRITE;
/*!40000 ALTER TABLE `configuracion` DISABLE KEYS */;
INSERT INTO `configuracion` VALUES (1,'es',1,29,1);
/*!40000 ALTER TABLE `configuracion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos`
--

DROP TABLE IF EXISTS `eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(50) NOT NULL,
  `lote_id` int(11) DEFAULT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `gravedad` varchar(20) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'Pendiente',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `eliminado` tinyint(4) DEFAULT 0,
  `usuario_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `lote_id` (`lote_id`),
  KEY `fk_eventos_usuario` (`usuario_id`),
  CONSTRAINT `eventos_ibfk_1` FOREIGN KEY (`lote_id`) REFERENCES `lotes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_eventos_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos`
--

LOCK TABLES `eventos` WRITE;
/*!40000 ALTER TABLE `eventos` DISABLE KEYS */;
INSERT INTO `eventos` VALUES (27,'EV-1774325103528',24,'retiro','defecto de fabrica','2026-03-24','media','En investigación','2026-03-24 04:05:03',1,NULL),(28,'EV-1774327180740',26,'reclamo','Lote vinculado a reclamo de cliente ','2026-03-19','media','Resuelto','2026-03-24 04:39:40',1,NULL),(29,'EV-1774333908611',26,'retiro','Daños durante el transporte','2026-03-24','media','Pendiente','2026-03-24 06:31:48',1,NULL),(30,'EV-1774335211664',28,'reclamo','defecto en la materia prima','2026-03-12','baja','En investigación','2026-03-24 06:53:31',1,NULL),(31,'EV-1774412221183',26,'reclamo','Color inconsistente en varias piezas','2026-03-12','media','Resuelto','2026-03-25 04:17:01',0,NULL),(32,'EV-1774412382587',28,'reclamo','Se detectaron micro fisuras en el 5% del lote','2026-03-13','media','En investigación','2026-03-25 04:19:42',0,NULL),(33,'EV-1774463724475',26,'retiro','defecto en la materia prima','2026-01-13','baja','Pendiente','2026-03-25 18:35:24',0,NULL),(34,'EV-1774744289816',28,'reclamo','Colores incorrectos durante la entrega','2026-03-06','baja','Pendiente','2026-03-29 00:31:29',0,NULL);
/*!40000 ALTER TABLE `eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos_historial`
--

DROP TABLE IF EXISTS `eventos_historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos_historial` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `evento_id` int(11) DEFAULT NULL,
  `campo` varchar(50) DEFAULT NULL,
  `valor_anterior` text DEFAULT NULL,
  `valor_nuevo` text DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `usuario` varchar(100) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_evento_historial` (`evento_id`),
  KEY `fk_evento_historial_usuario` (`usuario_id`),
  CONSTRAINT `fk_evento_historial` FOREIGN KEY (`evento_id`) REFERENCES `eventos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_evento_historial_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos_historial`
--

LOCK TABLES `eventos_historial` WRITE;
/*!40000 ALTER TABLE `eventos_historial` DISABLE KEYS */;
INSERT INTO `eventos_historial` VALUES (1,31,'gravedad','alta','media','2026-03-26 02:46:35','admin',NULL),(2,32,'tipo','defecto','reclamo','2026-03-29 02:13:43','Carlos',NULL);
/*!40000 ALTER TABLE `eventos_historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lotes`
--

DROP TABLE IF EXISTS `lotes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lotes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(50) NOT NULL,
  `producto` varchar(100) NOT NULL,
  `fecha_fabricacion` date NOT NULL,
  `fecha_vencimiento` date NOT NULL,
  `cantidad` int(11) NOT NULL,
  `proveedor` varchar(100) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'Activo',
  `observaciones` text DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `motivo_retiro` text DEFAULT NULL,
  `eliminado` tinyint(4) DEFAULT 0,
  `usuario_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero` (`numero`),
  KEY `fk_lotes_usuario` (`usuario_id`),
  CONSTRAINT `fk_lotes_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lotes`
--

LOCK TABLES `lotes` WRITE;
/*!40000 ALTER TABLE `lotes` DISABLE KEYS */;
INSERT INTO `lotes` VALUES (24,'LT-78945','Pisos ceramicos','2026-03-23','2026-05-09',8000,'pinterx','Activo','daño en el 5 % del producto','2026-03-24 01:26:27',NULL,1,NULL),(26,'LT-5101','Mesas cuadruplex','2025-12-31','2026-04-30',2400,'master','Retirado','Color inconsistente en varias piezas del producto','2026-03-24 04:39:00',NULL,0,NULL),(27,'LT-545001','Barillas','2026-03-26','2026-05-15',45001,'steelsz','Activo','mal amnejo','2026-03-24 06:45:54',NULL,1,NULL),(28,'LT-5415','Ceramicas','2026-03-06','2026-03-29',5000,'cerax','Retirado','defecto en produccion','2026-03-24 06:53:05',NULL,0,NULL),(29,'LT-51201','Mesas Triplex','2026-03-28','2026-07-30',4510,'mirax','Activo','','2026-03-27 22:12:55',NULL,1,NULL);
/*!40000 ALTER TABLE `lotes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lotes_historial`
--

DROP TABLE IF EXISTS `lotes_historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lotes_historial` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lote_id` int(11) DEFAULT NULL,
  `campo` varchar(50) DEFAULT NULL,
  `valor_anterior` text DEFAULT NULL,
  `valor_nuevo` text DEFAULT NULL,
  `usuario` varchar(50) DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `usuario_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_lote_historial` (`lote_id`),
  KEY `fk_lote_historial_usuario` (`usuario_id`),
  CONSTRAINT `fk_lote_historial` FOREIGN KEY (`lote_id`) REFERENCES `lotes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_lote_historial_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lotes_historial`
--

LOCK TABLES `lotes_historial` WRITE;
/*!40000 ALTER TABLE `lotes_historial` DISABLE KEYS */;
INSERT INTO `lotes_historial` VALUES (1,26,'cantidad','2000','2500','admin','2026-03-26 02:46:23',NULL),(2,28,'cantidad','5442','5000','admin','2026-03-26 23:11:28',NULL),(3,26,'cantidad','2500','2600','admin','2026-03-27 02:27:35',NULL),(4,26,'proveedor','masterp','master','admin','2026-03-27 02:27:35',NULL),(5,26,'cantidad','2600','2700','Marcos','2026-03-27 02:28:16',NULL),(6,26,'cantidad','2700','2400','Maria','2026-03-27 03:09:18',NULL);
/*!40000 ALTER TABLE `lotes_historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `rol` varchar(20) DEFAULT 'usuario',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(100) DEFAULT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT 1,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expira` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `username_2` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'admin','$2b$10$D/vPmARY2vIhCLVCMs7Sou/w1nSVLiq3vjEs5CPljasQigCCvn.1i','admin','2026-03-19 00:35:08','bladi6945@gmail.com ',NULL,1,'c2965641a4f8d52d0d837bd170fad3c67f881afe57042e07d19717d41e815031','2026-03-29 14:57:02'),(2,'Maria','$2b$10$7hB7Iik/N7dXmydUCt42KuLYg5af7uuewUBIycinYILrlMyWBpzAK','asistente','2026-03-27 00:53:11','','',1,NULL,NULL),(3,'Marcos','$2b$10$cy73mklPkEO7bpHeKPRIH..301iRJOVVsR55hySTg06Ralu76s7AS','asistente','2026-03-27 00:53:11','','',1,NULL,NULL),(5,'Carlos','$2b$10$b/8ahRgz0SCT735h1xA9TuZEiCQcgkazjMzvlKee8Fvs665CktS.2','admin','2026-03-27 05:23:24','carlosdavidcuevas9810@gmail.com','Carlos David Cuevas',1,'cf59857db5155bb8c86dcacd5148b698f36046a0507fa67007854672d513f55d','2026-04-07 08:49:40'),(6,'Karol','$2b$10$F.2pEOm2Tt5Iiuenlh56BeO0smLRa8BhS93IDLbjYS5Mko1aqFsxe','supervisor','2026-03-27 16:12:57','Karol98@gmail.com','Karol Mejia Ortiz',1,NULL,NULL);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-08 14:25:05
