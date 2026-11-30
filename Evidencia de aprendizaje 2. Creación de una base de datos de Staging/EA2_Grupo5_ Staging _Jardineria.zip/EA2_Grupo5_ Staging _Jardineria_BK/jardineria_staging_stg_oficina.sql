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
-- Table structure for table `stg_oficina`
--

DROP TABLE IF EXISTS `stg_oficina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_oficina` (
  `ID_oficina` int NOT NULL,
  `descripcion` varchar(10) NOT NULL,
  `ciudad` varchar(30) NOT NULL,
  `pais` varchar(50) NOT NULL,
  `region` varchar(50) DEFAULT NULL,
  `fecha_carga` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID_oficina`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_oficina`
--

LOCK TABLES `stg_oficina` WRITE;
/*!40000 ALTER TABLE `stg_oficina` DISABLE KEYS */;
INSERT INTO `stg_oficina` VALUES (1,'BCN-ES','Barcelona','España','Barcelona','2026-11-09 22:11:28'),(2,'BOS-USA','Boston','EEUU','MA','2026-11-09 22:11:28'),(3,'LON-UK','Londres','Inglaterra','EMEA','2026-11-09 22:11:28'),(4,'MAD-ES','Madrid','España','Madrid','2026-11-09 22:11:28'),(5,'PAR-FR','Paris','Francia','EMEA','2026-11-09 22:11:28'),(6,'SFC-USA','San Francisco','EEUU','CA','2026-11-09 22:11:28'),(7,'SYD-AU','Sydney','Australia','APAC','2026-11-09 22:11:28'),(8,'TAL-ES','Talavera de la Reina','España','Castilla-LaMancha','2026-11-09 22:11:28'),(9,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','2026-11-09 22:11:28'),(10,'BCN-ES','Barcelona','España','Barcelona','2026-11-09 22:11:28'),(11,'BOS-USA','Boston','EEUU','MA','2026-11-09 22:11:28'),(12,'LON-UK','Londres','Inglaterra','EMEA','2026-11-09 22:11:28'),(13,'MAD-ES','Madrid','España','Madrid','2026-11-09 22:11:28'),(14,'PAR-FR','Paris','Francia','EMEA','2026-11-09 22:11:28'),(15,'SFC-USA','San Francisco','EEUU','CA','2026-11-09 22:11:28'),(16,'SYD-AU','Sydney','Australia','APAC','2026-11-09 22:11:28'),(17,'TAL-ES','Talavera de la Reina','España','Castilla-LaMancha','2026-11-09 22:11:28'),(18,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','2026-11-09 22:11:28'),(19,'BCN-ES','Barcelona','España','Barcelona','2026-11-09 22:11:28'),(20,'BOS-USA','Boston','EEUU','MA','2026-11-09 22:11:28'),(21,'LON-UK','Londres','Inglaterra','EMEA','2026-11-09 22:11:28'),(22,'MAD-ES','Madrid','España','Madrid','2026-11-09 22:11:28'),(23,'PAR-FR','Paris','Francia','EMEA','2026-11-09 22:11:28'),(24,'SFC-USA','San Francisco','EEUU','CA','2026-11-09 22:11:28'),(25,'SYD-AU','Sydney','Australia','APAC','2026-11-09 22:11:28'),(26,'TAL-ES','Talavera de la Reina','España','Castilla-LaMancha','2026-11-09 22:11:28'),(27,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','2026-11-09 22:11:28'),(28,'BCN-ES','Barcelona','España','Barcelona','2026-11-09 22:11:28'),(29,'BOS-USA','Boston','EEUU','MA','2026-11-09 22:11:28'),(30,'LON-UK','Londres','Inglaterra','EMEA','2026-11-09 22:11:28'),(31,'MAD-ES','Madrid','España','Madrid','2026-11-09 22:11:28'),(32,'PAR-FR','Paris','Francia','EMEA','2026-11-09 22:11:28'),(33,'SFC-USA','San Francisco','EEUU','CA','2026-11-09 22:11:28'),(34,'SYD-AU','Sydney','Australia','APAC','2026-11-09 22:11:28'),(35,'TAL-ES','Talavera de la Reina','España','Castilla-LaMancha','2026-11-09 22:11:28'),(36,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','2026-11-09 22:11:28'),(37,'BCN-ES','Barcelona','España','Barcelona','2026-11-09 22:11:28'),(38,'BOS-USA','Boston','EEUU','MA','2026-11-09 22:11:28'),(39,'LON-UK','Londres','Inglaterra','EMEA','2026-11-09 22:11:28'),(40,'MAD-ES','Madrid','España','Madrid','2026-11-09 22:11:28'),(41,'PAR-FR','Paris','Francia','EMEA','2026-11-09 22:11:28'),(42,'SFC-USA','San Francisco','EEUU','CA','2026-11-09 22:11:28'),(43,'SYD-AU','Sydney','Australia','APAC','2026-11-09 22:11:28'),(44,'TAL-ES','Talavera de la Reina','España','Castilla-LaMancha','2026-11-09 22:11:28'),(45,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','2026-11-09 22:11:28'),(46,'BCN-ES','Barcelona','España','Barcelona','2026-11-09 22:11:28'),(47,'BOS-USA','Boston','EEUU','MA','2026-11-09 22:11:28'),(48,'LON-UK','Londres','Inglaterra','EMEA','2026-11-09 22:11:28'),(49,'MAD-ES','Madrid','España','Madrid','2026-11-09 22:11:28'),(50,'PAR-FR','Paris','Francia','EMEA','2026-11-09 22:11:28'),(51,'SFC-USA','San Francisco','EEUU','CA','2026-11-09 22:11:28'),(52,'SYD-AU','Sydney','Australia','APAC','2026-11-09 22:11:28'),(53,'TAL-ES','Talavera de la Reina','España','Castilla-LaMancha','2026-11-09 22:11:28'),(54,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','2026-11-09 22:11:28'),(55,'BCN-ES','Barcelona','España','Barcelona','2026-11-09 22:11:28'),(56,'BOS-USA','Boston','EEUU','MA','2026-11-09 22:11:28'),(57,'LON-UK','Londres','Inglaterra','EMEA','2026-11-09 22:11:28'),(58,'MAD-ES','Madrid','España','Madrid','2026-11-09 22:11:28'),(59,'PAR-FR','Paris','Francia','EMEA','2026-11-09 22:11:28'),(60,'SFC-USA','San Francisco','EEUU','CA','2026-11-09 22:11:28'),(61,'SYD-AU','Sydney','Australia','APAC','2026-11-09 22:11:28'),(62,'TAL-ES','Talavera de la Reina','España','Castilla-LaMancha','2026-11-09 22:11:28'),(63,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','2026-11-09 22:11:28'),(64,'BCN-ES','Barcelona','España','Barcelona','2026-11-09 22:11:28'),(65,'BOS-USA','Boston','EEUU','MA','2026-11-09 22:11:28'),(66,'LON-UK','Londres','Inglaterra','EMEA','2026-11-09 22:11:28'),(67,'MAD-ES','Madrid','España','Madrid','2026-11-09 22:11:28'),(68,'PAR-FR','Paris','Francia','EMEA','2026-11-09 22:11:28'),(69,'SFC-USA','San Francisco','EEUU','CA','2026-11-09 22:11:28'),(70,'SYD-AU','Sydney','Australia','APAC','2026-11-09 22:11:28'),(71,'TAL-ES','Talavera de la Reina','España','Castilla-LaMancha','2026-11-09 22:11:28'),(72,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','2026-11-09 22:11:28');
/*!40000 ALTER TABLE `stg_oficina` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-09 22:26:49
