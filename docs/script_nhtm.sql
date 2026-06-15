-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: nhtm_db
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `bitacora_mantenimiento`
--

DROP TABLE IF EXISTS `bitacora_mantenimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bitacora_mantenimiento` (
  `id_mantenimiento` int NOT NULL AUTO_INCREMENT,
  `id_nodo` int DEFAULT NULL,
  `tecnico` varchar(50) DEFAULT NULL,
  `descripcion_falla` text,
  `solucion` text,
  `fecha_reparacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_mantenimiento`),
  KEY `id_nodo` (`id_nodo`),
  CONSTRAINT `bitacora_mantenimiento_ibfk_1` FOREIGN KEY (`id_nodo`) REFERENCES `nodos_red` (`id_nodo`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bitacora_mantenimiento`
--

LOCK TABLES `bitacora_mantenimiento` WRITE;
/*!40000 ALTER TABLE `bitacora_mantenimiento` DISABLE KEYS */;
INSERT INTO `bitacora_mantenimiento` VALUES (2,16,'Fredy','Falla detectada por monitoreo automático','Se restablecio la conexion ','2026-05-20 13:36:30'),(3,16,'Fredy','Falla detectada por monitoreo automático','se realizo mantenimiento','2026-05-20 13:37:41'),(4,16,'Fredy','Falla detectada por monitoreo automático','se realizo mantenimiento\n','2026-05-20 13:38:41'),(5,16,'Fredy','Falla detectada por monitoreo automático','Se reactivo la red ','2026-05-20 14:19:02'),(6,18,'Fredy','Falla detectada por monitoreo automático','prueba','2026-06-15 22:09:20');
/*!40000 ALTER TABLE `bitacora_mantenimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nodos_red`
--

DROP TABLE IF EXISTS `nodos_red`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nodos_red` (
  `id_nodo` int NOT NULL AUTO_INCREMENT,
  `hostname` varchar(50) DEFAULT NULL,
  `direccion_ip` varchar(15) DEFAULT NULL,
  `tipo_equipo` enum('Switch','Router','Servidor') DEFAULT NULL,
  `latencia_ms` double DEFAULT '0',
  `estado` enum('Estable','Alerta','Caido') DEFAULT 'Estable',
  PRIMARY KEY (`id_nodo`),
  UNIQUE KEY `direccion_ip` (`direccion_ip`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nodos_red`
--

LOCK TABLES `nodos_red` WRITE;
/*!40000 ALTER TABLE `nodos_red` DISABLE KEYS */;
INSERT INTO `nodos_red` VALUES (16,'Switch 1','10.135.68.57','Switch',0,'Caido'),(18,'Switch 2','10.135.68.36','Switch',10,'Estable');
/*!40000 ALTER TABLE `nodos_red` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `rol` enum('Administrador','Tecnico') DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Daniel','Administrador','admin123'),(2,'Fredy','Tecnico','soporte123');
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

-- Dump completed on 2026-06-15 16:19:50
