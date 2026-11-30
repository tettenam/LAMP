CREATE DATABASE IF NOT EXISTS `db_cognome.nome`;
USE `db_cognome.nome`;
/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.5.29-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: digital_twin_ponte
-- ------------------------------------------------------
-- Server version	10.4.34-MariaDB-1:10.4.34+maria~ubu2004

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
-- Table structure for table `allarmi`
--

DROP TABLE IF EXISTS `allarmi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `allarmi` (
  `id_allarme` int(11) NOT NULL AUTO_INCREMENT,
  `data_ora_allarme` datetime NOT NULL,
  `livello_gravita` enum('Basso','Medio','Critico') NOT NULL,
  `descrizione` varchar(255) NOT NULL,
  `risolto` tinyint(1) DEFAULT 0,
  `id_rilevazione` bigint(20) NOT NULL,
  PRIMARY KEY (`id_allarme`),
  KEY `id_rilevazione` (`id_rilevazione`),
  CONSTRAINT `allarmi_ibfk_1` FOREIGN KEY (`id_rilevazione`) REFERENCES `rilevazioni` (`id_rilevazione`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allarmi`
--

LOCK TABLES `allarmi` WRITE;
/*!40000 ALTER TABLE `allarmi` DISABLE KEYS */;
INSERT INTO `allarmi` VALUES (1,'2026-11-30 08:05:02','Critico','Superata soglia vibrazione accelerometro ACC-001-TIC (2.850 > 2.500 m/s2)',0,2);
/*!40000 ALTER TABLE `allarmi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ponti`
--

DROP TABLE IF EXISTS `ponti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ponti` (
  `id_ponte` int(11) NOT NULL AUTO_INCREMENT,
  `codice_tratta` varchar(20) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `localita` varchar(100) NOT NULL,
  `lunghezza_metri` decimal(8,2) NOT NULL,
  `anno_costruzione` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_ponte`),
  UNIQUE KEY `codice_tratta` (`codice_tratta`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ponti`
--

LOCK TABLES `ponti` WRITE;
/*!40000 ALTER TABLE `ponti` DISABLE KEYS */;
INSERT INTO `ponti` VALUES (1,'FS-MI-TO-01','Viadotto Ticino','Trecate (NO)',420.50,1998),(2,'FS-BO-FI-04','Ponte sul Reno','Bologna (BO)',285.00,2006);
/*!40000 ALTER TABLE `ponti` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rilevazioni`
--

DROP TABLE IF EXISTS `rilevazioni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rilevazioni` (
  `id_rilevazione` bigint(20) NOT NULL AUTO_INCREMENT,
  `timestamp_rilevazione` datetime NOT NULL DEFAULT current_timestamp(),
  `valore_misurato` decimal(10,3) NOT NULL,
  `id_sensore` int(11) NOT NULL,
  PRIMARY KEY (`id_rilevazione`),
  KEY `id_sensore` (`id_sensore`),
  CONSTRAINT `rilevazioni_ibfk_1` FOREIGN KEY (`id_sensore`) REFERENCES `sensori` (`id_sensore`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rilevazioni`
--

LOCK TABLES `rilevazioni` WRITE;
/*!40000 ALTER TABLE `rilevazioni` DISABLE KEYS */;
INSERT INTO `rilevazioni` VALUES (1,'2026-11-30 08:00:00',0.420,1),(2,'2026-11-30 08:05:00',2.850,1),(3,'2026-11-30 08:10:00',310.500,2),(4,'2026-11-30 08:15:00',14.200,3);
/*!40000 ALTER TABLE `rilevazioni` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sensori`
--

DROP TABLE IF EXISTS `sensori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sensori` (
  `id_sensore` int(11) NOT NULL AUTO_INCREMENT,
  `codice_seriale` varchar(30) NOT NULL,
  `tipologia` enum('Accelerometro','Estensimetro','Temperatura','Inclinometro') NOT NULL,
  `unita_misura` varchar(15) NOT NULL,
  `posizione_campata` varchar(50) NOT NULL,
  `soglia_critica` decimal(10,3) NOT NULL,
  `stato` enum('Attivo','Manutenzione','Guasto') DEFAULT 'Attivo',
  `id_ponte` int(11) NOT NULL,
  PRIMARY KEY (`id_sensore`),
  UNIQUE KEY `codice_seriale` (`codice_seriale`),
  KEY `id_ponte` (`id_ponte`),
  CONSTRAINT `sensori_ibfk_1` FOREIGN KEY (`id_ponte`) REFERENCES `ponti` (`id_ponte`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sensori`
--

LOCK TABLES `sensori` WRITE;
/*!40000 ALTER TABLE `sensori` DISABLE KEYS */;
INSERT INTO `sensori` VALUES (1,'ACC-001-TIC','Accelerometro','m/s2','Campata Centrale Pila 3',2.500,'Attivo',1),(2,'EST-002-TIC','Estensimetro','microstrain','Trave Principale Nord',450.000,'Attivo',1),(3,'TMP-003-TIC','Temperatura','°C','Giunto di Dilatazione Est',45.000,'Attivo',1),(4,'ACC-001-REN','Accelerometro','m/s2','Campata Sud Pila 1',2.200,'Manutenzione',2);
/*!40000 ALTER TABLE `sensori` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:23:10
