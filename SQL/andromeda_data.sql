/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.13-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: CalipsoProd
-- ------------------------------------------------------
-- Server version	10.11.13-MariaDB-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `ActivationCodes`
--

CREATE DATABASE andromeda;

USE andromeda;

DROP TABLE IF EXISTS `ActivationCodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ActivationCodes` (
  `id` int(11) NOT NULL,
  `code` varchar(6) NOT NULL,
  `expiresAt` datetime NOT NULL,
  `used` tinyint(1) DEFAULT 0,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ActivationCodes_ibfk_1` FOREIGN KEY (`id`) REFERENCES `Students` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ActivationCodes`
--

LOCK TABLES `ActivationCodes` WRITE;
/*!40000 ALTER TABLE `ActivationCodes` DISABLE KEYS */;
/*!40000 ALTER TABLE `ActivationCodes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Attendence`
--

DROP TABLE IF EXISTS `Attendence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Attendence` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `eventID` int(11) NOT NULL,
  `date` date NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`,`eventID`,`date`),
  KEY `eventID` (`eventID`),
  CONSTRAINT `Attendence_ibfk_1` FOREIGN KEY (`id`) REFERENCES `Students` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Attendence_ibfk_2` FOREIGN KEY (`eventID`) REFERENCES `Event` (`eventID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1000000 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Attendence`
--

LOCK TABLES `Attendence` WRITE;
/*!40000 ALTER TABLE `Attendence` DISABLE KEYS */;
/*!40000 ALTER TABLE `Attendence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Event`
--

DROP TABLE IF EXISTS `Event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Event` (
  `eventID` int(11) NOT NULL AUTO_INCREMENT,
  `active` tinyint(1) DEFAULT 1,
  `name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `place` varchar(255) DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `type` enum('conference','course','cultural') DEFAULT NULL,
  `speaker` varchar(255) DEFAULT NULL,
  `staffmembers` varchar(255) DEFAULT NULL,
  `staffimg` varchar(255) DEFAULT NULL,
  `quota` int(11) DEFAULT NULL,
  `team` tinyint(1) DEFAULT NULL,
  `semester` int(11) DEFAULT NULL,
  `register` tinyint(1) DEFAULT NULL,
  `min_members` int(11) DEFAULT NULL,
  `max_members` int(11) DEFAULT NULL,
  `createdBy` int(11) DEFAULT NULL,
  `points` int(11) DEFAULT 0,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`eventID`),
  KEY `createdBy` (`createdBy`),
  CONSTRAINT `Event_ibfk_1` FOREIGN KEY (`createdBy`) REFERENCES `Major` (`majorID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Event`
--

LOCK TABLES `Event` WRITE;
/*!40000 ALTER TABLE `Event` DISABLE KEYS */;
INSERT INTO `Event` VALUES
(1,1,'Fundamentos del Derecho Constitucional','Curso introductorio sobre los principios fundamentales del derecho constitucional, análisis de la carta magna y los derechos humanos. Se revisarán casos emblemáticos y su impacto en la legislación vigente.','Aula 101',NULL,'course','Dr. Roberto Méndez',NULL,NULL,30,0,1,1,NULL,NULL,1,8,'2025-08-18 04:18:18','2025-08-21 17:46:28'),
(2,1,'Derecho Penal Comparado','Conferencia sobre las diferencias y similitudes entre los sistemas penales de distintos países. Se analizarán casos internacionales y las tendencias actuales en materia de justicia penal.','Auditorio Principal',NULL,'conference','Mtra. Claudia Ríos',NULL,NULL,50,0,1,0,NULL,NULL,1,5,'2025-08-18 04:47:58','2025-08-21 02:16:02'),
(3,1,'Taller de Argumentación Jurídica','Taller práctico donde los estudiantes desarrollarán habilidades de argumentación oral y escrita aplicadas al ámbito legal. Se realizarán simulaciones de juicios orales.','Sala de Juicios Orales',NULL,'course','Lic. Fernando Castillo',NULL,NULL,25,0,1,1,NULL,NULL,1,8,'2025-08-18 04:54:20','2025-08-21 02:15:38'),
(4,1,'Historia de las Civilizaciones Antiguas','Curso sobre las grandes civilizaciones de la antigüedad: Mesopotamia, Egipto, Grecia y Roma. Se analizarán sus aportes culturales, políticos y sociales.','Aula 205',NULL,'course','Dra. Mariana Solís',NULL,NULL,30,0,1,1,NULL,NULL,2,8,'2025-08-18 04:56:54','2025-08-25 02:38:52'),
(5,1,'Revolución e Independencia en América Latina','Conferencia sobre los movimientos independentistas latinoamericanos, sus causas, desarrollo y consecuencias en la configuración política actual del continente.','Auditorio de Humanidades',NULL,'conference','Dr. Alejandro Vega',NULL,NULL,60,0,1,0,NULL,NULL,2,5,'2025-08-18 05:00:42','2025-08-21 02:17:11'),
(6,1,'Taller de Paleografía','Taller práctico de lectura e interpretación de documentos históricos. Los participantes aprenderán a descifrar manuscritos de los siglos XVI al XVIII.','Laboratorio de Restauración',NULL,'course','Mtro. Ignacio Herrera',NULL,NULL,20,0,1,1,NULL,NULL,2,8,'2025-08-18 05:06:36','2025-08-21 02:15:12'),
(7,1,'Introducción a la Ética Filosófica','Curso que aborda las principales corrientes éticas desde la antigüedad hasta la filosofía contemporánea. Se discutirán dilemas morales y su aplicación práctica.','Aula 302',NULL,'course','Dr. Ernesto Navarro',NULL,NULL,30,0,1,1,NULL,NULL,3,8,'2025-08-18 05:11:34','2025-08-21 02:15:50'),
(8,1,'Filosofía del Lenguaje','Conferencia sobre las teorías filosóficas del lenguaje, desde Wittgenstein hasta la pragmática contemporánea. Se explorarán los límites entre lenguaje, pensamiento y realidad.','Auditorio de Filosofía',NULL,'conference','Dra. Lucía Paredes',NULL,NULL,50,0,1,0,NULL,NULL,3,5,'2025-08-18 05:16:06','2025-08-21 02:16:47'),
(9,1,'Taller de Lógica Formal','Taller práctico sobre los fundamentos de la lógica proposicional y de predicados. Se resolverán ejercicios de formalización y tablas de verdad.','Aula 304',NULL,'course','Mtro. David Contreras',NULL,NULL,25,0,1,1,NULL,NULL,3,8,'2025-08-18 05:19:48','2025-08-21 02:16:23'),
(10,1,'Teoría Política Contemporánea','Curso sobre las principales teorías políticas del siglo XX y XXI: liberalismo, comunitarismo, republicanismo y teoría crítica.','Aula 401',NULL,'course','Dra. Patricia Fuentes',NULL,NULL,30,0,1,1,NULL,NULL,4,8,'2025-08-18 05:57:30','2025-08-21 16:30:22'),
(11,1,'Geopolítica y Relaciones Internacionales','Conferencia sobre los principales conflictos geopolíticos actuales y el papel de los organismos internacionales en la resolución de disputas.','Auditorio Central',NULL,'conference','Dr. Miguel Ángel Torres',NULL,NULL,60,0,1,0,NULL,NULL,4,5,'2025-08-18 06:11:23','2025-08-21 15:13:38'),
(12,1,'Taller de Análisis de Políticas Públicas','Taller donde los estudiantes aprenderán metodologías para el diseño, implementación y evaluación de políticas públicas. Se trabajará con casos reales.','Aula 403',NULL,'course','Mtra. Gabriela Olvera',NULL,NULL,25,0,1,1,NULL,NULL,4,8,'2025-08-18 06:31:13','2025-08-25 20:19:47');
/*!40000 ALTER TABLE `Event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Major`
--

DROP TABLE IF EXISTS `Major`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Major` (
  `majorID` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`majorID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Major`
--

LOCK TABLES `Major` WRITE;
/*!40000 ALTER TABLE `Major` DISABLE KEYS */;
INSERT INTO `Major` VALUES
(1,'Derecho','2025-08-17 20:03:30','2025-08-17 20:03:30'),
(2,'Historia','2025-08-17 20:03:30','2025-08-17 20:03:30'),
(3,'Filosofía','2025-08-17 20:03:30','2025-08-17 20:03:30'),
(4,'Ciencias Políticas','2025-08-17 20:03:30','2025-08-17 20:03:30');
/*!40000 ALTER TABLE `Major` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Majors_event`
--

DROP TABLE IF EXISTS `Majors_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Majors_event` (
  `majorID` int(11) NOT NULL,
  `eventID` int(11) NOT NULL,
  PRIMARY KEY (`majorID`,`eventID`),
  UNIQUE KEY `Majors_event_majorID_eventID_unique` (`majorID`,`eventID`),
  KEY `eventID` (`eventID`),
  CONSTRAINT `Majors_event_ibfk_1` FOREIGN KEY (`majorID`) REFERENCES `Major` (`majorID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Majors_event_ibfk_2` FOREIGN KEY (`eventID`) REFERENCES `Event` (`eventID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Majors_event`
--

LOCK TABLES `Majors_event` WRITE;
/*!40000 ALTER TABLE `Majors_event` DISABLE KEYS */;
INSERT INTO `Majors_event` VALUES
(1,1),
(1,2),
(1,3),
(2,4),
(2,5),
(2,6),
(3,7),
(3,8),
(3,9),
(4,10),
(4,11),
(4,12);
/*!40000 ALTER TABLE `Majors_event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Package`
--

DROP TABLE IF EXISTS `Package`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Package` (
  `packageID` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `conferences` int(11) DEFAULT NULL,
  `courses` int(11) DEFAULT NULL,
  `cultural` int(11) DEFAULT NULL,
  `majorID` int(11) DEFAULT NULL,
  `eventID` int(11) DEFAULT NULL,
  `active` tinyint(1) DEFAULT 1,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`packageID`),
  KEY `majorID` (`majorID`),
  KEY `eventID` (`eventID`),
  CONSTRAINT `Package_ibfk_33` FOREIGN KEY (`majorID`) REFERENCES `Major` (`majorID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Package_ibfk_34` FOREIGN KEY (`eventID`) REFERENCES `Event` (`eventID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Package`
--

LOCK TABLES `Package` WRITE;
/*!40000 ALTER TABLE `Package` DISABLE KEYS */;
/*!40000 ALTER TABLE `Package` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PasswordResets`
--

DROP TABLE IF EXISTS `PasswordResets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `PasswordResets` (
  `id` int(11) NOT NULL,
  `token` varchar(64) NOT NULL,
  `expiresAt` datetime NOT NULL,
  `used` tinyint(1) DEFAULT 0,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  UNIQUE KEY `token_2` (`token`),
  UNIQUE KEY `token_3` (`token`),
  UNIQUE KEY `token_4` (`token`),
  UNIQUE KEY `token_5` (`token`),
  UNIQUE KEY `token_6` (`token`),
  UNIQUE KEY `token_7` (`token`),
  CONSTRAINT `PasswordResets_ibfk_1` FOREIGN KEY (`id`) REFERENCES `Students` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PasswordResets`
--

LOCK TABLES `PasswordResets` WRITE;
/*!40000 ALTER TABLE `PasswordResets` DISABLE KEYS */;
/*!40000 ALTER TABLE `PasswordResets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Register`
--

DROP TABLE IF EXISTS `Register`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Register` (
  `id` int(11) NOT NULL,
  `eventID` int(11) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`,`eventID`),
  UNIQUE KEY `Register_eventID_id_unique` (`id`,`eventID`),
  KEY `eventID` (`eventID`),
  CONSTRAINT `Register_ibfk_1` FOREIGN KEY (`id`) REFERENCES `Students` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Register_ibfk_2` FOREIGN KEY (`eventID`) REFERENCES `Event` (`eventID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Register`
--

LOCK TABLES `Register` WRITE;
/*!40000 ALTER TABLE `Register` DISABLE KEYS */;
/*!40000 ALTER TABLE `Register` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `RegisterTeam`
--

DROP TABLE IF EXISTS `RegisterTeam`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `RegisterTeam` (
  `id` int(11) NOT NULL,
  `teamID` int(11) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`,`teamID`),
  KEY `teamID` (`teamID`),
  CONSTRAINT `RegisterTeam_ibfk_1` FOREIGN KEY (`teamID`) REFERENCES `Team` (`teamID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `RegisterTeam`
--

LOCK TABLES `RegisterTeam` WRITE;
/*!40000 ALTER TABLE `RegisterTeam` DISABLE KEYS */;
/*!40000 ALTER TABLE `RegisterTeam` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Schedule`
--

DROP TABLE IF EXISTS `Schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Schedule` (
  `scheduleID` int(11) NOT NULL AUTO_INCREMENT,
  `start` datetime DEFAULT NULL,
  `end` datetime DEFAULT NULL,
  `eventID` int(11) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`scheduleID`),
  KEY `eventID` (`eventID`),
  CONSTRAINT `Schedule_ibfk_1` FOREIGN KEY (`eventID`) REFERENCES `Event` (`eventID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Schedule`
--

LOCK TABLES `Schedule` WRITE;
/*!40000 ALTER TABLE `Schedule` DISABLE KEYS */;
INSERT INTO `Schedule` VALUES
(1,'2025-08-25 09:00:00','2025-08-25 12:00:00',1,'2025-08-21 02:15:12','2025-08-21 02:15:12'),
(2,'2025-08-26 09:00:00','2025-08-26 12:00:00',1,'2025-08-21 02:15:12','2025-08-21 02:15:12'),
(3,'2025-08-27 09:00:00','2025-08-27 12:00:00',1,'2025-08-21 02:15:12','2025-08-21 02:15:12'),
(4,'2025-08-25 10:00:00','2025-08-25 11:30:00',2,'2025-08-21 02:15:38','2025-08-21 02:15:38'),
(5,'2025-08-26 10:00:00','2025-08-26 11:30:00',2,'2025-08-21 02:15:38','2025-08-21 02:15:38'),
(6,'2025-08-27 10:00:00','2025-08-27 11:30:00',2,'2025-08-21 02:15:38','2025-08-21 02:15:38'),
(7,'2025-08-25 14:00:00','2025-08-25 17:00:00',3,'2025-08-21 02:15:50','2025-08-21 02:15:50'),
(8,'2025-08-26 14:00:00','2025-08-26 17:00:00',3,'2025-08-21 02:15:50','2025-08-21 02:15:50'),
(9,'2025-08-27 14:00:00','2025-08-27 17:00:00',3,'2025-08-21 02:15:50','2025-08-21 02:15:50'),
(10,'2025-08-25 09:00:00','2025-08-25 12:00:00',4,'2025-08-21 02:16:02','2025-08-21 02:16:02'),
(11,'2025-08-26 09:00:00','2025-08-26 12:00:00',4,'2025-08-21 02:16:02','2025-08-21 02:16:02'),
(12,'2025-08-27 09:00:00','2025-08-27 12:00:00',4,'2025-08-21 02:16:02','2025-08-21 02:16:02'),
(13,'2025-08-25 12:00:00','2025-08-25 13:30:00',5,'2025-08-21 02:16:23','2025-08-21 02:16:23'),
(14,'2025-08-26 12:00:00','2025-08-26 13:30:00',5,'2025-08-21 02:16:23','2025-08-21 02:16:23'),
(15,'2025-08-27 12:00:00','2025-08-27 13:30:00',5,'2025-08-21 02:16:23','2025-08-21 02:16:23'),
(16,'2025-08-25 14:00:00','2025-08-25 17:00:00',6,'2025-08-21 02:16:47','2025-08-21 02:16:47'),
(17,'2025-08-26 14:00:00','2025-08-26 17:00:00',6,'2025-08-21 02:16:47','2025-08-21 02:16:47'),
(18,'2025-08-27 14:00:00','2025-08-27 17:00:00',6,'2025-08-21 02:16:47','2025-08-21 02:16:47'),
(19,'2025-08-25 09:00:00','2025-08-25 12:00:00',7,'2025-08-21 02:17:11','2025-08-21 02:17:11'),
(20,'2025-08-26 09:00:00','2025-08-26 12:00:00',7,'2025-08-21 02:17:11','2025-08-21 02:17:11'),
(21,'2025-08-27 09:00:00','2025-08-27 12:00:00',7,'2025-08-21 02:17:11','2025-08-21 02:17:11'),
(22,'2025-08-25 12:00:00','2025-08-25 13:30:00',8,'2025-08-21 15:13:38','2025-08-21 15:13:38'),
(23,'2025-08-26 12:00:00','2025-08-26 13:30:00',8,'2025-08-21 15:13:38','2025-08-21 15:13:38'),
(24,'2025-08-27 12:00:00','2025-08-27 13:30:00',8,'2025-08-21 15:13:38','2025-08-21 15:13:38'),
(25,'2025-08-25 14:00:00','2025-08-25 17:00:00',9,'2025-08-21 16:20:25','2025-08-21 16:20:25'),
(26,'2025-08-26 14:00:00','2025-08-26 17:00:00',9,'2025-08-21 16:20:25','2025-08-21 16:20:25'),
(27,'2025-08-27 14:00:00','2025-08-27 17:00:00',9,'2025-08-21 16:20:25','2025-08-21 16:20:25'),
(28,'2025-08-25 09:00:00','2025-08-25 12:00:00',10,'2025-08-21 16:21:18','2025-08-21 16:21:18'),
(29,'2025-08-26 09:00:00','2025-08-26 12:00:00',10,'2025-08-21 16:21:18','2025-08-21 16:21:18'),
(30,'2025-08-27 09:00:00','2025-08-27 12:00:00',10,'2025-08-21 16:21:18','2025-08-21 16:21:18'),
(31,'2025-08-25 12:00:00','2025-08-25 13:30:00',11,'2025-08-21 16:21:30','2025-08-21 16:21:30'),
(32,'2025-08-26 12:00:00','2025-08-26 13:30:00',11,'2025-08-21 16:21:30','2025-08-21 16:21:30'),
(33,'2025-08-27 12:00:00','2025-08-27 13:30:00',11,'2025-08-21 16:21:30','2025-08-21 16:21:30'),
(34,'2025-08-25 14:00:00','2025-08-25 17:00:00',12,'2025-08-21 16:26:10','2025-08-21 16:26:10'),
(35,'2025-08-26 14:00:00','2025-08-26 17:00:00',12,'2025-08-21 16:26:10','2025-08-21 16:26:10'),
(36,'2025-08-27 14:00:00','2025-08-27 17:00:00',12,'2025-08-21 16:26:10','2025-08-21 16:26:10');
/*!40000 ALTER TABLE `Schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Students`
--

DROP TABLE IF EXISTS `Students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Students` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `semester` int(11) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `gender` enum('male','female') NOT NULL,
  `kit` tinyint(1) DEFAULT 0,
  `rol` enum('admin','student','staff') DEFAULT 'student',
  `majorID` int(11) DEFAULT NULL,
  `credits` tinyint(1) DEFAULT 0,
  `packageID` int(11) DEFAULT NULL,
  `active` tinyint(1) DEFAULT 0,
  `points` int(11) DEFAULT 0,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `registered` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `majorID` (`majorID`),
  KEY `packageID` (`packageID`),
  CONSTRAINT `Students_ibfk_33` FOREIGN KEY (`majorID`) REFERENCES `Major` (`majorID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Students_ibfk_34` FOREIGN KEY (`packageID`) REFERENCES `Package` (`packageID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Students`
--

LOCK TABLES `Students` WRITE;
/*!40000 ALTER TABLE `Students` DISABLE KEYS */;
INSERT INTO `Students` VALUES
-- Derecho (majorID = 1) - 12 estudiantes
(100001,'Carlos Mendoza López',3,'$2b$10$NCoUfvkFoohztZWtZSBqMOrnP64Cpo.RWCB3bEjCyAm49vyqUJrj6','male',0,'student',1,0,NULL,1,0,'2025-08-18 06:23:03','2025-08-18 06:23:03',0),
(100002,'Ana Lucía Ramos Trejo',5,'$2b$10$pF8XGOG32GxkRhuuYE3DsOmJYwkjcwEYRHAePORY5EX2RYtcjlb4i','female',0,'student',1,0,NULL,1,0,'2025-08-18 05:39:08','2025-08-18 05:39:49',0),
(100003,'Diego Armando Vargas Peña',1,'$2b$10$qaKa.lUCejuoy7jAxHKPKOwWzxJtS/2XKsQgf/Ozv3exJXKoBfcWS','male',0,'student',1,0,NULL,1,0,'2025-08-20 00:32:26','2025-08-31 20:29:06',0),
(100004,'Valentina Torres Guzmán',7,'$2b$10$rVKm2vMQUJp2Oar1feurMuDdLDIoE05vGYlfCpWNmeZU8HbbgVW/u','female',0,'student',1,0,NULL,1,0,'2025-08-19 22:53:08','2025-08-27 19:25:27',0),
(100005,'Roberto Sánchez Ibarra',3,'$2b$10$b/yJoifxC70In6XBdaKXOeQaKUihVgpqSSKB.iHyBYzjH0SYbwVci','male',0,'student',1,0,NULL,1,0,'2025-08-20 02:17:17','2025-08-31 20:14:34',0),
(100006,'Fernanda Castillo Mora',5,'$2b$10$5tPREciBzxYekbMUolsyZu8PAKDDRW7tXRdWw.IqdWkMGumZK/Uk6','female',0,'student',1,0,NULL,1,0,'2025-08-20 19:43:17','2025-08-28 03:27:37',0),
(100007,'Emilio Reyes Salazar',9,'$2b$10$S9ni.qH1cRvKXraIpCsyOu8LnQYu8CNfRNcOjYHzWWJ2TcFGIqPMS','male',0,'student',1,0,NULL,1,0,'2025-08-20 00:27:51','2025-08-31 20:13:19',0),
(100008,'Gabriela Domínguez Flores',1,'$2b$10$jTGjnHj7LGYbqgQVMCAbWunrxwM6lOcajFrzYNWuKFzRLZ8Ga0Nuu','female',0,'student',1,0,NULL,1,0,'2025-08-22 15:47:45','2025-08-25 17:41:42',0),
(100009,'Andrés Felipe Morales Cruz',7,'$2b$10$c19Lw/6UbzNWy2/W3rXeeundHFv61QnZ0Fp/ypH1nmDxINCMuFHFK','male',0,'student',1,0,NULL,1,0,'2025-08-21 16:43:46','2025-08-21 22:07:24',0),
(100010,'Lucía Estrada Cortés',3,'$2b$10$lNxJUlfklk9B1lAbP8xtBOvomeyLNhQZNr2fqxfOIqMTgmYkrQgCu','female',0,'student',1,0,NULL,1,0,'2025-08-20 23:47:42','2025-08-27 17:13:02',0),
(100011,'Jorge Alberto Peña Ríos',5,'$2b$10$N8xqaqba23mZ8XvjUCGIy.5excTi5Qd2D/rvO3WYswmMk4X4ExNme','male',0,'student',1,0,NULL,1,0,'2025-08-20 14:35:58','2025-08-27 05:40:12',0),
(100012,'Paola Andrea Navarro Ruiz',9,'$2b$10$7HnVO/YwSIt2Bm1smPzqu.PnkjSeGCka7hviQo5zD1la/KNcs2ACG','female',0,'student',1,0,NULL,1,0,'2025-08-19 02:50:57','2025-08-19 02:57:33',0),
-- Historia (majorID = 2) - 13 estudiantes
(200001,'Martín Alonso Herrera',2,'$2b$10$9MHvScx7EybIVrbTJ6RJ4.sG92yHps59hMEYhltZRDSMNUxTPPCqS','male',0,'student',2,0,NULL,1,0,'2025-08-19 22:50:11','2025-08-26 16:46:06',0),
(200002,'Sofía Margarita Luna Espinoza',4,'$2b$10$inuzOy.ajoHmTA7X5T9Qcuh2NY2VImXzfbNx054phMbY4VuEvg3Ny','female',0,'student',2,0,NULL,1,0,'2025-08-21 16:01:55','2025-08-27 19:25:06',0),
(200003,'Tomás Eduardo Vega Montes',6,'$2b$10$SyM.VegdFehaksYw2w7j3ehem2UNZsTkgQmZktosZMzG2bvYisUpC','male',0,'student',2,0,NULL,1,0,'2025-08-18 03:02:48','2025-08-26 14:48:51',0),
(200004,'Camila Beatriz Ortiz Lara',8,'$2b$10$iLZvWPgykbAVe1S4oRiuduzSdEKeagYtIXhtNxe4cM9tEbJuslW2G','female',0,'student',2,0,NULL,1,0,'2025-08-20 01:03:04','2025-08-26 16:49:14',0),
(200005,'Ricardo Daniel Fuentes Aguirre',2,'$2b$10$eoby4A8Fvwe2A2Z24n7JFOti/YbR.MDkTBNSxSfUVKJEqg6I6YraS','male',0,'student',2,0,NULL,1,0,'2025-08-20 00:37:09','2025-08-31 20:07:09',0),
(200006,'Isabel Cristina Paredes Velasco',4,'$2b$10$2GdzJGZbtuoloKmrzy5Kxu9TTNXgPyuIOc3tCuXkb4m2kIIrIQG5a','female',0,'student',2,0,NULL,1,0,'2025-08-20 00:34:27','2025-08-20 00:34:27',0),
(200007,'Ángel Eduardo Campos Delgado',6,'$2b$10$/3KSXsZkZNP.wo3iEsHkm.JpbuYFR91KhtEnkw2kdAlSAODNyZe1C','male',0,'student',2,0,NULL,1,0,'2025-08-20 05:48:53','2025-08-27 22:38:35',0),
(200008,'Regina Patricia Solano Acosta',8,'$2b$10$OCo.ugLQ9MJdvJho9WtYpeo6tjjPsthyPcup7kc4WlMEWNmkKW9aK','female',0,'student',2,0,NULL,1,0,'2025-08-21 03:04:18','2025-08-31 19:43:24',0),
(200009,'Francisco Javier Romero Pineda',1,'$2b$10$neEZX3E9CgcGm8JF820xTeWdKw0eooMognpkYoSr0VEfEhKFArQ7K','male',0,'student',2,0,NULL,1,0,'2025-08-19 03:09:18','2025-08-19 03:10:07',0),
(200010,'Daniela Monserrat Ávila Guerrero',3,'$2b$10$hO/FJamFhwikqPcPcQigbe97BzquXyrIPgDbxKcz8kVtdAMnI2NvC','female',0,'student',2,0,NULL,1,0,'2025-08-20 13:52:36','2025-08-31 19:41:03',0),
(200011,'Héctor Manuel Guzmán Bravo',5,'$2b$10$/.7dJr7eqymi9uEuTVpK6.Pqj4P/JwKtoa8np.am.Q1VpbMbtznXa','male',0,'student',2,0,NULL,1,0,'2025-08-20 00:32:39','2025-08-25 13:35:55',0),
(200012,'María José Duarte Sandoval',7,'$2b$10$fNBKa.yMpSx5MdAqR7XbEONuFx38q.uprRFLQRyLN2OQ0Hks1WGxK','female',0,'student',2,0,NULL,1,0,'2025-08-20 01:15:58','2025-08-27 17:58:38',0),
(200013,'Ernesto Palacios Zavala',9,'$2b$10$xm88MzBrp8cpjKzLCsJg8OTZ5OGIkR6gYdzRWZqGCG8nFISsvr6.e','male',0,'student',2,0,NULL,1,0,'2025-08-20 19:44:46','2025-08-20 19:44:46',0),
-- Filosofía (majorID = 3) - 11 estudiantes
(300001,'Alejandro Iván Contreras Medina',2,'$2b$10$dSlXHrdpS3wuRThzaSTYru9QSWhhEd4pmNQ20LwVnrS70qiFSZyhC','male',0,'student',3,0,NULL,1,0,'2025-08-20 01:21:32','2025-08-31 20:07:31',0),
(300002,'Natalia Esperanza Ríos Camacho',4,'$2b$10$yZZQlADEqnOubB51wld7Hu2O1AM1Sp3xYZbOsVvkFZ5rizdkKEdoq','female',0,'student',3,0,NULL,1,0,'2025-08-19 19:08:36','2025-08-19 22:46:50',0),
(300003,'Santiago José Carrillo Montoya',6,'$2b$10$m9ENHSKL4qCTLxFQlZ6XhOaPoiMv8sR1updi1nn26LR1ulEBEgxHy','male',0,'student',3,0,NULL,1,0,'2025-08-19 14:51:51','2025-08-19 14:54:10',0),
(300004,'Mariana del Carmen Espino Rojas',8,'$2b$10$o0RqgecsclV3dMJAfpPpZ.y/b9.YSXTDrfEf0g.MBf.lWTPPOBJKG','female',0,'student',3,0,NULL,1,0,'2025-08-20 07:45:48','2025-08-27 23:02:17',0),
(300005,'Óscar Emiliano Durán Salas',1,'$2b$10$zQdBXngR87LmZOd3O/BIVOFIeq37K0RWT1gdtIVTmoQrMvZ1qtHo2','male',0,'student',3,0,NULL,1,0,'2025-08-20 00:49:02','2025-08-28 03:27:45',0),
(300006,'Aurora Celeste Bermúdez Ochoa',3,'$2b$10$KGxuCVrffxzGr7URVuJCx.6BS7vaCCREMNF4K8zyiYwldsDv71JCq','female',0,'student',3,0,NULL,1,0,'2025-08-20 00:27:05','2025-08-31 20:04:22',0),
(300007,'Luis Fernando Arce Villanueva',5,'$2b$10$vsLaeoEspMmWL/ti87B6nOhCPb2aLwrEPO9bGY/1.xVtbsHjddjEm','male',0,'student',3,0,NULL,1,0,'2025-08-18 20:37:39','2025-08-19 03:03:14',0),
(300008,'Renata Valdés Cervantes',7,'$2b$10$TMHnV75ISywFLGrUuwFbX.om3Bk4zjS/q/6w/lCTEnd47zzNmbY12','female',0,'student',3,0,NULL,1,0,'2025-08-20 00:21:28','2025-08-27 13:56:56',0),
(300009,'Pablo Enrique Miranda Gallegos',9,'$2b$10$66jGgfVfKqvpXLS1utHx2u9RBQCSvOVcOfMdxpCnsJ0cFzodwDfC2','male',0,'student',3,0,NULL,1,0,'2025-08-20 05:51:50','2025-08-27 18:04:05',0),
(300010,'Jimena Catalina Orozco Maldonado',1,'$2b$10$kb9s9mTB0BXqkmDGUlGXhuQxW9DxWerP2reFPNZDrfyA0YFUn3or6','female',0,'student',3,0,NULL,1,0,'2025-08-19 02:58:40','2025-08-19 03:02:10',0),
(300011,'Manuel Ignacio Serrano Paz',3,'$2b$10$7ofZX5hVy6h1VM7NsA9YkeaZkAjepvpBy/XZ3iIb0q9QD4N.SgJHu','male',0,'student',3,0,NULL,1,0,'2025-08-20 00:24:10','2025-08-31 20:03:01',0),
-- Ciencias Políticas (majorID = 4) - 14 estudiantes
(400001,'Eduardo Antonio Ramírez Ponce',2,'$2b$10$5NAOvtcN2k0NhSi6zM9zpeFSqctLCqfXB3N4W51CBlwkB4PvQb5H.','male',0,'student',4,0,NULL,1,0,'2025-08-20 00:56:44','2025-08-31 20:29:21',0),
(400002,'Ximena Paulina Aguilar Bernal',4,'$2b$10$FvoasSiA1E0bFz5FBmHRWuMNKcHAjXi3avkl7/OhNqKYNUNQ9PJ2G','female',0,'student',4,0,NULL,1,0,'2025-08-20 00:41:37','2025-08-31 19:38:17',0),
(400003,'Sebastián Alonso Cruz Téllez',6,'$2b$10$C1BxprhszMIQkYufrRYseOoHo5gi8rR/6zthIJn/sf0yyxRrP.JNW','male',0,'student',4,0,NULL,1,0,'2025-08-20 00:31:40','2025-08-28 23:14:43',0),
(400004,'Diana Estela Juárez Monroy',8,'$2b$10$BHT2SMpLEjk2aTsx1K/fG.2oDTGXwpp61LC39RNOJlW7xcwo8FN6i','female',0,'student',4,0,NULL,1,0,'2025-08-19 02:50:19','2025-08-20 18:17:23',0),
(400005,'Marco Antonio Villalobos Soto',1,'$2b$10$SxZFCYvfhta87ibIc2t5Lus7BdXmbgfiIu/RLV6xkDMo3TzBE3PXy','male',0,'student',4,0,NULL,1,0,'2025-08-20 00:32:26','2025-08-27 15:01:27',0),
(400006,'Ariadna Nicole Pacheco Figueroa',3,'$2b$10$BQ.KlQyX6YzEI2K6oLy5DOu71FiJVe6g34EptvZTnTNBoXAmQXGqe','female',0,'student',4,0,NULL,1,0,'2025-08-20 14:43:55','2025-08-20 15:30:14',0),
(400007,'Iván Alejandro Coronado Leyva',5,'$2b$10$e1HM21c4IUe8vfNWmMkwP.P5IQSa5yFRbG5QfQmv/CzT.OzWWy1oC','male',0,'student',4,0,NULL,1,0,'2025-08-20 13:33:14','2025-08-24 05:41:20',0),
(400008,'Renata Estefanía Guerrero Tapia',7,'$2b$10$QuhyXpBmAaBKp6fP9K9A2e9mwPm7rM.wd6dvrDD5ak8cOssx0TRGi','female',0,'student',4,0,NULL,1,0,'2025-08-20 00:48:43','2025-08-27 23:33:10',0),
(400009,'Leonardo David Méndez Quiroga',9,'$2b$10$cCMnpWskkB9f0BvvjwaGl.PxRxdJEBdBgEj9vZgonBuvrV9sE6tz2','male',0,'student',4,0,NULL,1,0,'2025-08-20 00:24:42','2025-08-20 00:24:42',0),
(400010,'Melissa Andrea Chávez Ornelas',2,'$2b$10$5Qj9RlJgMJ9RmsbJp7ifZu16yTpnih5iKcS7ers2BPDWdKVGsxvhC','female',0,'student',4,0,NULL,1,0,'2025-08-20 17:00:38','2025-08-27 22:47:04',0),
(400011,'Hugo César Espinosa Quintero',4,'$2b$10$sIMnzdnIUciq7LNAJK1E2ucQ9aj3VFTQRWHHfIC.Du00ohIT2Jgj.','male',0,'student',4,0,NULL,1,0,'2025-08-20 03:27:34','2025-08-27 14:02:09',0),
(400012,'Valeria Montserrat Ibáñez León',6,'$2b$10$Xx22lA4ddjfPmhIOFu7K/euCf8wQC8ACaDCnUWA3yMCWQg5Mv8KWG','female',0,'student',4,0,NULL,1,0,'2025-08-20 01:03:47','2025-08-27 19:28:53',0),
(400013,'Adrián Felipe Lozano Barrera',8,'$2b$10$3HMgTbFnc58AsVGpOKGRqua4P3XL1UHF7cVtTXUpqnUndea1rxSU6','male',0,'student',4,0,NULL,1,0,'2025-08-20 00:55:40','2025-08-27 22:48:36',0),
(400014,'Carolina Itzel Mantilla Suárez',1,'$2b$10$j4.WdogSHla..sdwL1WMF.0yd7m5UdBarkFF9/GUns88GXxSXh4HS','female',0,'student',4,0,NULL,1,0,'2025-08-20 00:26:15','2025-08-31 20:03:32',0);
/*!40000 ALTER TABLE `Students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Team`
--

DROP TABLE IF EXISTS `Team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Team` (
  `teamID` int(11) NOT NULL AUTO_INCREMENT,
  `eventID` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`teamID`),
  KEY `eventID` (`eventID`),
  CONSTRAINT `Team_ibfk_1` FOREIGN KEY (`eventID`) REFERENCES `Event` (`eventID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Team`
--

LOCK TABLES `Team` WRITE;
/*!40000 ALTER TABLE `Team` DISABLE KEYS */;
/*!40000 ALTER TABLE `Team` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-19 14:30:01