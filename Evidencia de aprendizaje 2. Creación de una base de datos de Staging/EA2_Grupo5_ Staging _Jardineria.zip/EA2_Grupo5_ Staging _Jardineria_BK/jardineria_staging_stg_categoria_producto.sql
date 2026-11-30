-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: jardineria_staging
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `stg_categoria_producto`
--

DROP TABLE IF EXISTS `stg_categoria_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_categoria_producto` (
  `Id_Categoria` int NOT NULL,
  `desc_categoria` varchar(50) NOT NULL,
  `fecha_carga` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id_Categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_categoria_producto`
--

LOCK TABLES `stg_categoria_producto` WRITE;
/*!40000 ALTER TABLE `stg_categoria_producto` DISABLE KEYS */;
INSERT INTO `stg_categoria_producto` VALUES (1,'Herbaceas','2026-11-09 22:11:28'),(2,'Herramientas','2026-11-09 22:11:28'),(3,'Aromáticas','2026-11-09 22:11:28'),(4,'Frutales','2026-11-09 22:11:28'),(5,'Ornamentales','2026-11-09 22:11:28'),(6,'Herbaceas','2026-11-09 22:11:28'),(7,'Herramientas','2026-11-09 22:11:28'),(8,'Aromáticas','2026-11-09 22:11:28'),(9,'Frutales','2026-11-09 22:11:28'),(10,'Ornamentales','2026-11-09 22:11:28'),(11,'Herbaceas','2026-11-09 22:11:28'),(12,'Herramientas','2026-11-09 22:11:28'),(13,'Aromáticas','2026-11-09 22:11:28'),(14,'Frutales','2026-11-09 22:11:28'),(15,'Ornamentales','2026-11-09 22:11:28'),(16,'Herbaceas','2026-11-09 22:11:28'),(17,'Herramientas','2026-11-09 22:11:28'),(18,'Aromáticas','2026-11-09 22:11:28'),(19,'Frutales','2026-11-09 22:11:28'),(20,'Ornamentales','2026-11-09 22:11:28'),(21,'Herbaceas','2026-11-09 22:11:28'),(22,'Herramientas','2026-11-09 22:11:28'),(23,'Aromáticas','2026-11-09 22:11:28'),(24,'Frutales','2026-11-09 22:11:28'),(25,'Ornamentales','2026-11-09 22:11:28'),(26,'Herbaceas','2026-11-09 22:11:28'),(27,'Herramientas','2026-11-09 22:11:28'),(28,'Aromáticas','2026-11-09 22:11:28'),(29,'Frutales','2026-11-09 22:11:28'),(30,'Ornamentales','2026-11-09 22:11:28'),(31,'Herbaceas','2026-11-09 22:11:28'),(32,'Herramientas','2026-11-09 22:11:28'),(33,'Aromáticas','2026-11-09 22:11:28'),(34,'Frutales','2026-11-09 22:11:28'),(35,'Ornamentales','2026-11-09 22:11:28'),(36,'Herbaceas','2026-11-09 22:11:28'),(37,'Herramientas','2026-11-09 22:11:28'),(38,'Aromáticas','2026-11-09 22:11:28'),(39,'Frutales','2026-11-09 22:11:28'),(40,'Ornamentales','2026-11-09 22:11:28');
/*!40000 ALTER TABLE `stg_categoria_producto` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-09 22:26:50
