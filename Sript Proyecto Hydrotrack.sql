CREATE DATABASE  IF NOT EXISTS `hydrotrack_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `hydrotrack_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: hydrotrack_db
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
-- Table structure for table `consulta_elemento`
--

DROP TABLE IF EXISTS `consulta_elemento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consulta_elemento` (
  `id_consulta` bigint NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_elemento` bigint NOT NULL,
  `fecha_consulta` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `medio_consulta` varchar(30) COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT 'web',
  PRIMARY KEY (`id_consulta`),
  KEY `fk_consulta_usuario` (`id_usuario`),
  KEY `fk_consulta_elemento` (`id_elemento`),
  CONSTRAINT `fk_consulta_elemento` FOREIGN KEY (`id_elemento`) REFERENCES `elemento_hidraulico` (`id_elemento`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_consulta_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consulta_elemento`
--

LOCK TABLES `consulta_elemento` WRITE;
/*!40000 ALTER TABLE `consulta_elemento` DISABLE KEYS */;
/*!40000 ALTER TABLE `consulta_elemento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `elemento_hidraulico`
--

DROP TABLE IF EXISTS `elemento_hidraulico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elemento_hidraulico` (
  `id_elemento` bigint NOT NULL AUTO_INCREMENT,
  `id_tipo_elemento` smallint NOT NULL,
  `ipid` varchar(25) COLLATE utf8mb4_spanish_ci NOT NULL,
  `numero_elemento` varchar(30) COLLATE utf8mb4_spanish_ci NOT NULL,
  `nombre_elemento` varchar(80) COLLATE utf8mb4_spanish_ci NOT NULL,
  `diametro` decimal(10,2) DEFAULT NULL,
  `marca` varchar(60) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `funcion` varchar(120) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `numero_vueltas` smallint DEFAULT NULL,
  `estado_operativo` varchar(30) COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT 'activo',
  `referencia_maximo` varchar(50) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `descripcion_tecnica` text COLLATE utf8mb4_spanish_ci,
  `fecha_registro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_elemento`),
  UNIQUE KEY `uq_elemento_ipid` (`ipid`),
  UNIQUE KEY `uq_elemento_numero` (`numero_elemento`),
  KEY `fk_elemento_tipo` (`id_tipo_elemento`),
  CONSTRAINT `fk_elemento_tipo` FOREIGN KEY (`id_tipo_elemento`) REFERENCES `tipo_elemento` (`id_tipo_elemento`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_elemento_diametro` CHECK (((`diametro` is null) or (`diametro` >= 0))),
  CONSTRAINT `chk_elemento_numero_vueltas` CHECK (((`numero_vueltas` is null) or (`numero_vueltas` >= 0)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `elemento_hidraulico`
--

LOCK TABLES `elemento_hidraulico` WRITE;
/*!40000 ALTER TABLE `elemento_hidraulico` DISABLE KEYS */;
/*!40000 ALTER TABLE `elemento_hidraulico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fotografia`
--

DROP TABLE IF EXISTS `fotografia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fotografia` (
  `id_fotografia` bigint NOT NULL AUTO_INCREMENT,
  `id_elemento` bigint NOT NULL,
  `id_usuario` int NOT NULL,
  `nombre_archivo` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `ruta_archivo` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `fecha_carga` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sincronizado` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_fotografia`),
  KEY `fk_fotografia_elemento` (`id_elemento`),
  KEY `fk_fotografia_usuario` (`id_usuario`),
  CONSTRAINT `fk_fotografia_elemento` FOREIGN KEY (`id_elemento`) REFERENCES `elemento_hidraulico` (`id_elemento`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_fotografia_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_fotografia_sincronizado` CHECK ((`sincronizado` in (0,1)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fotografia`
--

LOCK TABLES `fotografia` WRITE;
/*!40000 ALTER TABLE `fotografia` DISABLE KEYS */;
/*!40000 ALTER TABLE `fotografia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `observacion`
--

DROP TABLE IF EXISTS `observacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `observacion` (
  `id_observacion` bigint NOT NULL AUTO_INCREMENT,
  `id_elemento` bigint NOT NULL,
  `id_usuario` int NOT NULL,
  `fecha_observacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `estado_observacion` varchar(30) COLLATE utf8mb4_spanish_ci NOT NULL,
  `tipo_registro` varchar(50) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `descripcion_observacion` text COLLATE utf8mb4_spanish_ci NOT NULL,
  `sincronizado` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_observacion`),
  KEY `fk_observacion_elemento` (`id_elemento`),
  KEY `fk_observacion_usuario` (`id_usuario`),
  CONSTRAINT `fk_observacion_elemento` FOREIGN KEY (`id_elemento`) REFERENCES `elemento_hidraulico` (`id_elemento`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_observacion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_observacion_sincronizado` CHECK ((`sincronizado` in (0,1)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `observacion`
--

LOCK TABLES `observacion` WRITE;
/*!40000 ALTER TABLE `observacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `observacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `id_rol` tinyint NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(30) COLLATE utf8mb4_spanish_ci NOT NULL,
  `descripcion` varchar(150) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `uq_rol_nombre` (`nombre_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_elemento`
--

DROP TABLE IF EXISTS `tipo_elemento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_elemento` (
  `id_tipo_elemento` smallint NOT NULL AUTO_INCREMENT,
  `nombre_tipo` varchar(50) COLLATE utf8mb4_spanish_ci NOT NULL,
  `descripcion` varchar(150) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  PRIMARY KEY (`id_tipo_elemento`),
  UNIQUE KEY `uq_tipo_elemento_nombre` (`nombre_tipo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_elemento`
--

LOCK TABLES `tipo_elemento` WRITE;
/*!40000 ALTER TABLE `tipo_elemento` DISABLE KEYS */;
/*!40000 ALTER TABLE `tipo_elemento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ubicacion`
--

DROP TABLE IF EXISTS `ubicacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ubicacion` (
  `id_ubicacion` bigint NOT NULL AUTO_INCREMENT,
  `id_elemento` bigint NOT NULL,
  `latitud` decimal(10,7) NOT NULL,
  `longitud` decimal(10,7) NOT NULL,
  `direccion_referencia` varchar(150) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `sector` varchar(80) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `barrio_zona` varchar(80) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `municipio` varchar(80) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `departamento` varchar(80) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  PRIMARY KEY (`id_ubicacion`),
  UNIQUE KEY `uq_ubicacion_elemento` (`id_elemento`),
  CONSTRAINT `fk_ubicacion_elemento` FOREIGN KEY (`id_elemento`) REFERENCES `elemento_hidraulico` (`id_elemento`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_ubicacion_latitud` CHECK ((`latitud` between -(90) and 90)),
  CONSTRAINT `chk_ubicacion_longitud` CHECK ((`longitud` between -(180) and 180))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ubicacion`
--

LOCK TABLES `ubicacion` WRITE;
/*!40000 ALTER TABLE `ubicacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `ubicacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `id_rol` tinyint NOT NULL,
  `nombres` varchar(60) COLLATE utf8mb4_spanish_ci NOT NULL,
  `apellidos` varchar(60) COLLATE utf8mb4_spanish_ci NOT NULL,
  `correo` varchar(120) COLLATE utf8mb4_spanish_ci NOT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `cargo` varchar(60) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `departamento` varchar(80) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_ingreso` date DEFAULT NULL,
  `fecha_registro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uq_usuario_correo` (`correo`),
  KEY `fk_usuario_rol` (`id_rol`),
  CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_usuario_estado` CHECK ((`estado` in (0,1)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-25 19:59:11
