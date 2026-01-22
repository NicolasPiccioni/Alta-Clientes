-- MySQL dump 10.13  Distrib 5.7.17, for Win64 (x86_64)
--
-- Host: localhost    Database: sistema_clientes
-- ------------------------------------------------------
-- Server version	5.7.18-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `dni` varchar(15) DEFAULT NULL,
  `cuil` varchar(15) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `sexo` varchar(10) NOT NULL,
  `fecha_nacimiento` varchar(100) NOT NULL,
  `direccion` varchar(150) NOT NULL,
  `nacionalidad` varchar(50) NOT NULL,
  `localidad` varchar(50) NOT NULL,
  `provincia` varchar(50) NOT NULL,
  `correo_electronico` varchar(100) NOT NULL,
  `telefono` varchar(10) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `dni` (`dni`),
  UNIQUE KEY `cuil` (`cuil`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'12345678','20123456789','Juan','Perez','M','1990-05-14','Calle 123','Argentina','Rosario','Santa Fe','juan.perez@example.com','3411234567'),(2,'23456789','20234567890','Maria','Lopez','F','1985-08-22','Av. Libertad 456','Argentina','La Plata','Buenos Aires','maria.lopez@example.com','2219876543'),(3,'34567890','20345678901','Carlos','Sanchez','M','1978-02-10','San Martin 789','Argentina','Cordoba','Cordoba','carlos.sanchez@example.com','3516543210'),(4,'45678901','20456789012','Lucia','Fernandez','F','1992-07-19','Mitre 321','Argentina','Mendoza','Mendoza','lucia.fernandez@example.com','2611122334'),(5,'56789012','20567890123','Ana','Torres','F','1995-11-30','Belgrano 852','Argentina','Salta','Salta','ana.torres@example.com','3875566778'),(6,'67890123','20678901234','Diego','Ramirez','M','1980-01-25','Colon 147','Argentina','Neuquen','Neuquen','diego.ramirez@example.com','2994433221'),(7,'78901234','20789012345','Paula','Martinez','F','1988-04-12','Rivadavia 963','Argentina','San Miguel','Tucuman','paula.martinez@example.com','3819988776'),(8,'89012345','20890123456','Jorge','Gomez','M','1975-09-09','Italia 753','Argentina','San Juan','San Juan','jorge.gomez@example.com','2641122334'),(9,'90123456','20901234567','Camila','Diaz','F','1993-12-05','Urquiza 112','Argentina','Posadas','Misiones','camila.diaz@example.com','3765566778'),(10,'90123458','20901234568','Maria','Diaz','F','1993-12-11','Los orcos 112','Argentina','Posadas','Misiones','maria.diaz@example.com','3765566778'),(11,'91234567','20912345678','Fernando','Alvarez','M','1982-06-17','French 554','Argentina','San Salvador','Jujuy','fernando.alvarez@example.com','3881122334'),(12,'87652225','20876522253','Rosa','Lukaku','F','2006-10-27','Garnica 25','Argentina','Garin','Buenos Aires','Rosa@hotmail.com','54654'),(13,'43588921','20435889213','NicolÃ¡s','Piccioni','M','2001-08-08','Leandro Alem 540','Argentino','Escobar','Buenos Aires','Nicolas_Piccioni@hotmail.com','3484541916');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `usuario` varchar(50) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `usuario` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'admin','pass');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'sistema_clientes'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-22  4:03:16
