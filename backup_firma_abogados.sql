/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.10-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: firma_abogados
-- ------------------------------------------------------
-- Server version	11.8.10-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Current Database: `firma_abogados`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `firma_abogados` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `firma_abogados`;

--
-- Table structure for table `abogados`
--

DROP TABLE IF EXISTS `abogados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `abogados` (
  `id_abogado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `apellido` varchar(45) NOT NULL,
  `correo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_abogado`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `abogados`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `abogados` WRITE;
/*!40000 ALTER TABLE `abogados` DISABLE KEYS */;
INSERT INTO `abogados` VALUES
(1,'Diane','Campbell','dcampbell@delgado.com'),
(2,'Harold','Gray','hgray@delgado.com'),
(3,'William','Harris','wharris@delgado.com'),
(4,'Keith','Lee','klee@delgado.com'),
(5,'Samuel','Jackson',NULL),
(6,'Ryan','Berry','rberry@delgado.com');
/*!40000 ALTER TABLE `abogados` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `aseguradoras`
--

DROP TABLE IF EXISTS `aseguradoras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `aseguradoras` (
  `id_aseguradora` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_aseguradora`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aseguradoras`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `aseguradoras` WRITE;
/*!40000 ALTER TABLE `aseguradoras` DISABLE KEYS */;
INSERT INTO `aseguradoras` VALUES
(1,'ASSA','300-2772'),
(2,'ANCON','210-8700'),
(3,'CONANCE','208-9500'),
(4,'INTEROCEANICA','205-0700'),
(5,'PARTICULAR',NULL),
(6,'MAPFRE','378-9700');
/*!40000 ALTER TABLE `aseguradoras` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `expedientes`
--

DROP TABLE IF EXISTS `expedientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `expedientes` (
  `id_expediente` int(11) NOT NULL AUTO_INCREMENT,
  `conductor` varchar(100) NOT NULL,
  `numero_caso` varchar(45) NOT NULL,
  `id_aseguradora` int(11) NOT NULL,
  `id_tipo` int(11) NOT NULL,
  `id_abogado` int(11) NOT NULL,
  `id_juzgado` int(11) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `formato` varchar(45) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'Pendiente',
  PRIMARY KEY (`id_expediente`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expedientes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `expedientes` WRITE;
/*!40000 ALTER TABLE `expedientes` DISABLE KEYS */;
INSERT INTO `expedientes` VALUES
(1,'ANTHONY TREJO','5435401',1,1,1,5,'2019-01-07','2019-03-10','5435401','En curso'),
(2,'ANGEL DELGADO','5435402',2,1,2,4,'2019-01-07',NULL,'5435402','Pendiente'),
(3,'RICARDO DE ALBA','5435403',1,2,3,5,'2019-01-07','2019-04-01','5435403','En curso'),
(4,'MARTIN AMADO MARTINEZ','5435404',1,1,4,1,'2017-03-09','2017-06-20','5435404','Cerrado'),
(5,'ERICK VEGA','5435405',2,1,2,3,'2018-02-13','2018-05-30','5435405','Cerrado'),
(6,'MELISSA DIAZ','5435406',3,2,1,6,'2018-11-02',NULL,'5435406','Pendiente'),
(7,'GUILLERMO UNGO','5435407',2,1,3,7,'2019-07-12',NULL,'5435407','Pendiente'),
(8,'GILDA DE GOLDNER','5435408',1,1,1,2,'2019-01-07','2019-02-15','5435408','Cerrado'),
(9,'FRANCO CAMPBELL','5435435',1,2,2,2,'2019-01-09','2019-03-15','5435435','Pendiente');
/*!40000 ALTER TABLE `expedientes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `juzgados`
--

DROP TABLE IF EXISTS `juzgados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `juzgados` (
  `id_juzgado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_juzgado`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `juzgados`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `juzgados` WRITE;
/*!40000 ALTER TABLE `juzgados` DISABLE KEYS */;
INSERT INTO `juzgados` VALUES
(1,'JUZGADO 1RO (PEDREGAL)'),
(2,'JUZGADO 2DO (PEDREGAL)'),
(3,'JUZGADO 3RO (PEDREGAL)'),
(4,'JUZGADO 4TO (PEDREGAL)'),
(5,'JUZGADO 5TO (PEDREGAL)'),
(6,'ALCALDIA DE PANAMA'),
(7,'CHITRE');
/*!40000 ALTER TABLE `juzgados` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tipos_caso`
--

DROP TABLE IF EXISTS `tipos_caso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipos_caso` (
  `id_tipo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  PRIMARY KEY (`id_tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos_caso`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tipos_caso` WRITE;
/*!40000 ALTER TABLE `tipos_caso` DISABLE KEYS */;
INSERT INTO `tipos_caso` VALUES
(1,'TRANSITO'),
(2,'PENAL');
/*!40000 ALTER TABLE `tipos_caso` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `usuario` varchar(45) NOT NULL,
  `contrasena` varchar(45) NOT NULL,
  `nombre` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES
(1,'jperez','1234','Lic. Juan Perez'),
(2,'admin','admin','Administrador');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Temporary table structure for view `vista_expedientes`
--

DROP TABLE IF EXISTS `vista_expedientes`;
/*!50001 DROP VIEW IF EXISTS `vista_expedientes`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vista_expedientes` AS SELECT
 NULL AS `id_expediente`,
 NULL AS `conductor`,
 NULL AS `numero_caso`,
 NULL AS `aseguradora`,
 NULL AS `tipo_caso`,
 NULL AS `abogado`,
 NULL AS `juzgado`,
 NULL AS `fecha_inicio`,
 NULL AS `fecha_fin`,
 NULL AS `estado` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vista_total_aseguradora`
--

DROP TABLE IF EXISTS `vista_total_aseguradora`;
/*!50001 DROP VIEW IF EXISTS `vista_total_aseguradora`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vista_total_aseguradora` AS SELECT
 NULL AS `aseguradora`,
 NULL AS `total_expedientes` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vista_total_estado`
--

DROP TABLE IF EXISTS `vista_total_estado`;
/*!50001 DROP VIEW IF EXISTS `vista_total_estado`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vista_total_estado` AS SELECT
 NULL AS `estado`,
 NULL AS `total` */;
SET character_set_client = @saved_cs_client;

--
-- Current Database: `firma_abogados`
--

USE `firma_abogados`;

--
-- Final view structure for view `vista_expedientes`
--

/*!50001 DROP VIEW IF EXISTS `vista_expedientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_expedientes` AS select `e`.`id_expediente` AS `id_expediente`,`e`.`conductor` AS `conductor`,`e`.`numero_caso` AS `numero_caso`,`a`.`nombre` AS `aseguradora`,`t`.`nombre` AS `tipo_caso`,concat(`ab`.`nombre`,' ',`ab`.`apellido`) AS `abogado`,`j`.`nombre` AS `juzgado`,`e`.`fecha_inicio` AS `fecha_inicio`,`e`.`fecha_fin` AS `fecha_fin`,`e`.`estado` AS `estado` from ((((`expedientes` `e` join `aseguradoras` `a`) join `tipos_caso` `t`) join `abogados` `ab`) join `juzgados` `j`) where `e`.`id_aseguradora` = `a`.`id_aseguradora` and `e`.`id_tipo` = `t`.`id_tipo` and `e`.`id_abogado` = `ab`.`id_abogado` and `e`.`id_juzgado` = `j`.`id_juzgado` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_total_aseguradora`
--

/*!50001 DROP VIEW IF EXISTS `vista_total_aseguradora`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_total_aseguradora` AS select `a`.`nombre` AS `aseguradora`,count(0) AS `total_expedientes` from (`aseguradoras` `a` join `expedientes` `e`) where `a`.`id_aseguradora` = `e`.`id_aseguradora` group by `a`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_total_estado`
--

/*!50001 DROP VIEW IF EXISTS `vista_total_estado`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_total_estado` AS select `expedientes`.`estado` AS `estado`,count(0) AS `total` from `expedientes` group by `expedientes`.`estado` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-08 23:41:20
