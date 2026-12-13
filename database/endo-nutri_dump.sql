-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: endo_nutri
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `endo_nutri`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `endo_nutri` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `endo_nutri`;

--
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `appointment_id` int NOT NULL,
  `patient_id` int DEFAULT NULL,
  `doctor_type` varchar(255) DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`appointment_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (1,1,'Endocrinologist','2026-09-01','First visit. HbA1c ordered.'),(2,1,'Nutritionist','2026-09-15','Diet plan explained'),(3,2,'Endocrinologist','2026-09-05','Tiredness, weight gain'),(4,3,'Nutritionist','2026-09-10','BMI 35.6, start weight-loss plan'),(5,6,'Endocrinologist','2026-09-18','Control visit'),(6,7,'Nutritionist','2026-09-20','Weight-loss goal: -10 kg in 6 months'),(7,10,'Endocrinologist','2026-10-21','First visit'),(8,10,'Nutritionist','2026-11-10','Diet plan explained'),(9,11,'Endocrinologist','2026-08-04','First visit'),(10,11,'Nutritionist','2026-08-22','Diet plan explained'),(11,12,'Endocrinologist','2026-06-07','First visit'),(12,12,'Nutritionist','2026-07-06','Diet plan explained'),(13,13,'Endocrinologist','2026-09-16','First visit'),(14,14,'Endocrinologist','2026-07-07','First visit'),(15,15,'Endocrinologist','2026-07-22','First visit'),(16,15,'Nutritionist','2026-08-07','Diet plan explained'),(17,16,'Endocrinologist','2026-06-26','First visit'),(18,16,'Nutritionist','2026-07-17','Diet plan explained'),(19,17,'Endocrinologist','2026-06-04','First visit'),(20,17,'Nutritionist','2026-06-13','Diet plan explained'),(21,18,'Endocrinologist','2026-08-20','First visit'),(22,18,'Nutritionist','2026-09-17','Diet plan explained'),(23,19,'Endocrinologist','2026-07-09','First visit'),(24,19,'Nutritionist','2026-08-01','Diet plan explained'),(25,20,'Endocrinologist','2026-08-23','First visit'),(26,20,'Nutritionist','2026-09-02','Diet plan explained'),(27,21,'Endocrinologist','2026-07-15','First visit'),(28,21,'Nutritionist','2026-07-23','Diet plan explained'),(29,22,'Endocrinologist','2026-07-18','First visit'),(30,22,'Nutritionist','2026-08-06','Diet plan explained'),(31,23,'Endocrinologist','2026-08-23','First visit'),(32,23,'Nutritionist','2026-09-15','Diet plan explained'),(33,24,'Endocrinologist','2026-10-18','First visit'),(34,25,'Endocrinologist','2026-08-11','First visit'),(35,25,'Nutritionist','2026-09-04','Diet plan explained'),(36,26,'Endocrinologist','2026-06-16','First visit'),(37,26,'Nutritionist','2026-07-04','Diet plan explained'),(38,27,'Endocrinologist','2026-08-05','First visit'),(39,27,'Nutritionist','2026-08-25','Diet plan explained'),(40,28,'Endocrinologist','2026-07-26','First visit'),(41,28,'Nutritionist','2026-08-21','Diet plan explained'),(42,29,'Endocrinologist','2026-07-02','First visit'),(43,29,'Nutritionist','2026-07-18','Diet plan explained'),(44,30,'Endocrinologist','2026-08-30','First visit'),(45,30,'Nutritionist','2026-09-25','Diet plan explained'),(46,31,'Endocrinologist','2026-10-17','First visit'),(47,31,'Nutritionist','2026-11-14','Diet plan explained'),(48,32,'Endocrinologist','2026-07-16','First visit'),(49,32,'Nutritionist','2026-08-09','Diet plan explained'),(50,33,'Endocrinologist','2026-10-09','First visit'),(51,33,'Nutritionist','2026-10-20','Diet plan explained'),(52,34,'Endocrinologist','2026-09-26','First visit'),(53,35,'Endocrinologist','2026-08-16','First visit'),(54,35,'Nutritionist','2026-09-03','Diet plan explained'),(55,36,'Endocrinologist','2026-10-11','First visit'),(56,36,'Nutritionist','2026-11-07','Diet plan explained'),(57,37,'Endocrinologist','2026-10-17','First visit'),(58,37,'Nutritionist','2026-11-02','Diet plan explained'),(59,38,'Endocrinologist','2026-07-08','First visit'),(60,38,'Nutritionist','2026-07-20','Diet plan explained'),(61,39,'Endocrinologist','2026-06-19','First visit'),(62,39,'Nutritionist','2026-07-08','Diet plan explained'),(63,40,'Endocrinologist','2026-06-23','First visit'),(64,40,'Nutritionist','2026-07-15','Diet plan explained'),(65,41,'Endocrinologist','2026-07-21','First visit'),(66,41,'Nutritionist','2026-08-11','Diet plan explained'),(67,42,'Endocrinologist','2026-07-01','First visit'),(68,42,'Nutritionist','2026-07-18','Diet plan explained'),(69,43,'Endocrinologist','2026-06-06','First visit'),(70,43,'Nutritionist','2026-06-30','Diet plan explained'),(71,44,'Endocrinologist','2026-08-04','First visit'),(72,44,'Nutritionist','2026-08-15','Diet plan explained'),(73,45,'Endocrinologist','2026-07-24','First visit'),(74,45,'Nutritionist','2026-08-14','Diet plan explained'),(75,46,'Endocrinologist','2026-07-14','First visit'),(76,46,'Nutritionist','2026-08-12','Diet plan explained'),(77,47,'Endocrinologist','2026-08-28','First visit'),(78,47,'Nutritionist','2026-09-14','Diet plan explained'),(79,48,'Endocrinologist','2026-10-10','First visit'),(80,48,'Nutritionist','2026-11-09','Diet plan explained'),(81,49,'Endocrinologist','2026-06-20','First visit'),(82,49,'Nutritionist','2026-07-14','Diet plan explained'),(83,50,'Endocrinologist','2026-10-13','First visit'),(84,50,'Nutritionist','2026-10-24','Diet plan explained'),(85,51,'Endocrinologist','2026-10-25','First visit'),(86,51,'Nutritionist','2026-11-02','Diet plan explained'),(87,52,'Endocrinologist','2026-10-04','First visit'),(88,52,'Nutritionist','2026-10-28','Diet plan explained'),(89,53,'Endocrinologist','2026-06-25','First visit'),(90,53,'Nutritionist','2026-07-13','Diet plan explained'),(91,54,'Endocrinologist','2026-10-05','First visit'),(92,54,'Nutritionist','2026-10-18','Diet plan explained'),(93,55,'Endocrinologist','2026-06-21','First visit'),(94,56,'Endocrinologist','2026-09-02','First visit'),(95,56,'Nutritionist','2026-09-21','Diet plan explained'),(96,57,'Endocrinologist','2026-10-30','First visit'),(97,58,'Endocrinologist','2026-10-26','First visit'),(98,58,'Nutritionist','2026-11-16','Diet plan explained'),(99,59,'Endocrinologist','2026-07-01','First visit'),(100,59,'Nutritionist','2026-07-31','Diet plan explained'),(101,60,'Endocrinologist','2026-08-03','First visit'),(102,60,'Nutritionist','2026-08-29','Diet plan explained'),(103,61,'Endocrinologist','2026-09-28','First visit'),(104,61,'Nutritionist','2026-10-09','Diet plan explained'),(105,62,'Endocrinologist','2026-06-28','First visit'),(106,62,'Nutritionist','2026-07-18','Diet plan explained'),(107,63,'Endocrinologist','2026-06-10','First visit'),(108,63,'Nutritionist','2026-06-28','Diet plan explained'),(109,64,'Endocrinologist','2026-08-13','First visit'),(110,64,'Nutritionist','2026-09-08','Diet plan explained'),(111,65,'Endocrinologist','2026-10-21','First visit'),(112,65,'Nutritionist','2026-10-30','Diet plan explained'),(113,66,'Endocrinologist','2026-06-20','First visit'),(114,66,'Nutritionist','2026-07-20','Diet plan explained'),(115,67,'Endocrinologist','2026-10-06','First visit'),(116,67,'Nutritionist','2026-11-02','Diet plan explained'),(117,68,'Endocrinologist','2026-10-26','First visit'),(118,68,'Nutritionist','2026-11-23','Diet plan explained'),(119,69,'Endocrinologist','2026-06-02','First visit'),(120,69,'Nutritionist','2026-06-28','Diet plan explained'),(121,70,'Endocrinologist','2026-09-07','First visit'),(122,70,'Nutritionist','2026-09-22','Diet plan explained'),(123,71,'Endocrinologist','2026-08-23','First visit'),(124,71,'Nutritionist','2026-09-04','Diet plan explained'),(125,72,'Endocrinologist','2026-07-15','First visit'),(126,72,'Nutritionist','2026-08-07','Diet plan explained'),(127,73,'Endocrinologist','2026-10-31','First visit'),(128,73,'Nutritionist','2026-11-23','Diet plan explained'),(129,74,'Endocrinologist','2026-06-04','First visit'),(130,74,'Nutritionist','2026-06-24','Diet plan explained'),(131,75,'Endocrinologist','2026-09-09','First visit'),(132,75,'Nutritionist','2026-10-01','Diet plan explained'),(133,76,'Endocrinologist','2026-06-26','First visit'),(134,76,'Nutritionist','2026-07-16','Diet plan explained'),(135,77,'Endocrinologist','2026-07-19','First visit'),(136,77,'Nutritionist','2026-08-12','Diet plan explained'),(137,78,'Endocrinologist','2026-09-27','First visit'),(138,78,'Nutritionist','2026-10-17','Diet plan explained'),(139,79,'Endocrinologist','2026-08-03','First visit'),(140,79,'Nutritionist','2026-08-23','Diet plan explained'),(141,80,'Endocrinologist','2026-06-20','First visit'),(142,81,'Endocrinologist','2026-10-21','First visit'),(143,81,'Nutritionist','2026-11-16','Diet plan explained'),(144,82,'Endocrinologist','2026-10-11','First visit'),(145,82,'Nutritionist','2026-10-27','Diet plan explained'),(146,83,'Endocrinologist','2026-09-19','First visit'),(147,84,'Endocrinologist','2026-09-14','First visit'),(148,84,'Nutritionist','2026-10-05','Diet plan explained'),(149,85,'Endocrinologist','2026-06-15','First visit'),(150,85,'Nutritionist','2026-06-24','Diet plan explained'),(151,86,'Endocrinologist','2026-06-30','First visit'),(152,86,'Nutritionist','2026-07-29','Diet plan explained'),(153,87,'Endocrinologist','2026-06-14','First visit'),(154,87,'Nutritionist','2026-07-04','Diet plan explained'),(155,88,'Endocrinologist','2026-06-01','First visit'),(156,88,'Nutritionist','2026-06-17','Diet plan explained'),(157,89,'Endocrinologist','2026-06-27','First visit'),(158,90,'Endocrinologist','2026-10-18','First visit'),(159,90,'Nutritionist','2026-10-27','Diet plan explained'),(160,91,'Endocrinologist','2026-09-30','First visit'),(161,91,'Nutritionist','2026-10-09','Diet plan explained'),(162,92,'Endocrinologist','2026-08-08','First visit'),(163,93,'Endocrinologist','2026-07-22','First visit'),(164,93,'Nutritionist','2026-08-18','Diet plan explained'),(165,94,'Endocrinologist','2026-06-11','First visit'),(166,94,'Nutritionist','2026-06-29','Diet plan explained'),(167,95,'Endocrinologist','2026-09-28','First visit'),(168,95,'Nutritionist','2026-10-26','Diet plan explained'),(169,96,'Endocrinologist','2026-08-29','First visit'),(170,96,'Nutritionist','2026-09-10','Diet plan explained'),(171,97,'Endocrinologist','2026-10-18','First visit'),(172,97,'Nutritionist','2026-11-17','Diet plan explained'),(173,98,'Endocrinologist','2026-07-27','First visit'),(174,99,'Endocrinologist','2026-09-27','First visit'),(175,99,'Nutritionist','2026-10-14','Diet plan explained'),(176,100,'Endocrinologist','2026-08-07','First visit'),(177,100,'Nutritionist','2026-09-02','Diet plan explained'),(178,101,'Endocrinologist','2026-07-16','First visit'),(179,101,'Nutritionist','2026-08-04','Diet plan explained'),(180,102,'Endocrinologist','2026-10-04','First visit'),(181,102,'Nutritionist','2026-10-12','Diet plan explained'),(182,103,'Endocrinologist','2026-09-16','First visit'),(183,103,'Nutritionist','2026-10-15','Diet plan explained'),(184,104,'Endocrinologist','2026-08-18','First visit'),(185,104,'Nutritionist','2026-08-25','Diet plan explained'),(186,105,'Endocrinologist','2026-10-30','First visit'),(187,105,'Nutritionist','2026-11-13','Diet plan explained'),(188,106,'Endocrinologist','2026-07-15','First visit'),(189,106,'Nutritionist','2026-08-09','Diet plan explained'),(190,107,'Endocrinologist','2026-09-16','First visit'),(191,107,'Nutritionist','2026-09-26','Diet plan explained'),(192,108,'Endocrinologist','2026-06-25','First visit'),(193,108,'Nutritionist','2026-07-14','Diet plan explained'),(194,109,'Endocrinologist','2026-07-14','First visit'),(195,109,'Nutritionist','2026-08-08','Diet plan explained'),(196,110,'Endocrinologist','2026-09-28','First visit'),(197,110,'Nutritionist','2026-10-27','Diet plan explained'),(198,111,'Endocrinologist','2026-06-27','First visit'),(199,111,'Nutritionist','2026-07-11','Diet plan explained'),(200,112,'Endocrinologist','2026-10-29','First visit'),(201,113,'Endocrinologist','2026-08-15','First visit'),(202,113,'Nutritionist','2026-09-03','Diet plan explained'),(203,114,'Endocrinologist','2026-07-02','First visit'),(204,114,'Nutritionist','2026-07-14','Diet plan explained'),(205,115,'Endocrinologist','2026-07-26','First visit'),(206,115,'Nutritionist','2026-08-05','Diet plan explained'),(207,116,'Endocrinologist','2026-08-09','First visit'),(208,116,'Nutritionist','2026-09-02','Diet plan explained'),(209,117,'Endocrinologist','2026-07-29','First visit'),(210,117,'Nutritionist','2026-08-16','Diet plan explained'),(211,118,'Endocrinologist','2026-10-03','First visit'),(212,118,'Nutritionist','2026-10-22','Diet plan explained'),(213,119,'Endocrinologist','2026-07-11','First visit'),(214,119,'Nutritionist','2026-08-06','Diet plan explained'),(215,120,'Endocrinologist','2026-06-06','First visit');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `endocrinologist`
--

DROP TABLE IF EXISTS `endocrinologist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `endocrinologist` (
  `endocrinologist_id` int NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `speciality` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `hospital_id` int DEFAULT NULL,
  PRIMARY KEY (`endocrinologist_id`),
  KEY `hospital_id` (`hospital_id`),
  CONSTRAINT `endocrinologist_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospital` (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `endocrinologist`
--

LOCK TABLES `endocrinologist` WRITE;
/*!40000 ALTER TABLE `endocrinologist` DISABLE KEYS */;
INSERT INTO `endocrinologist` VALUES (1,'Laura García','Diabetes','l.garcia@lapaz-hosp.es',1),(2,'Miguel Torres','Thyroid','m.torres@sancarlos-hosp.es',2),(3,'Elena Sánchez','Obesity','e.sanchez@husal-hosp.es',3),(4,'Antonio Navarro','Thyroid','a.navarro@lapaz-hosp.es',1),(5,'Rosa Delgado','Metabolism','r.delgado@lapaz-hosp.es',1),(6,'Beatriz Molina','Obesity','b.molina@sancarlos-hosp.es',2),(7,'Sergio Castillo','Diabetes','s.castillo@sancarlos-hosp.es',2),(8,'Fernando Herrera','Diabetes','f.herrera@husal-hosp.es',3),(9,'Pilar Marcos','Thyroid','p.marcos@husal-hosp.es',3),(10,'Marta Vidal','Diabetes','m.vidal@clinic-hosp.es',4),(11,'Jordi Puig','Thyroid','j.puig@clinic-hosp.es',4),(12,'Núria Serra','Obesity','n.serra@clinic-hosp.es',4),(13,'Oriol Ferrer','Metabolism','o.ferrer@clinic-hosp.es',4);
/*!40000 ALTER TABLE `endocrinologist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospital`
--

DROP TABLE IF EXISTS `hospital`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospital` (
  `hospital_id` int NOT NULL,
  `hospital_name` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospital`
--

LOCK TABLES `hospital` WRITE;
/*!40000 ALTER TABLE `hospital` DISABLE KEYS */;
INSERT INTO `hospital` VALUES (1,'Hospital Universitario La Paz','Madrid','+34 910 000 001'),(2,'Hospital Clínico San Carlos','Madrid','+34 910 000 002'),(3,'Hospital Universitario de Salamanca','Salamanca','+34 923 000 003'),(4,'Hospital Clínic de Barcelona','Barcelona','+34 932 000 004');
/*!40000 ALTER TABLE `hospital` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medical_test`
--

DROP TABLE IF EXISTS `medical_test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medical_test` (
  `test_id` int NOT NULL,
  `patient_id` int DEFAULT NULL,
  `test_type` varchar(255) DEFAULT NULL,
  `result` varchar(255) DEFAULT NULL,
  `test_date` date DEFAULT NULL,
  `test_results` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`test_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `medical_test_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medical_test`
--

LOCK TABLES `medical_test` WRITE;
/*!40000 ALTER TABLE `medical_test` DISABLE KEYS */;
INSERT INTO `medical_test` VALUES (1,1,'HbA1c','8.1 %','2026-09-03','Diabetes range'),(2,2,'TSH','7.2 mIU/L','2026-09-05','High'),(3,3,'Fasting glucose','118 mg/dL','2026-09-10','Impaired fasting glucose'),(4,4,'HbA1c','6.9 %','2026-09-12','Diabetes range'),(5,5,'TSH','0.1 mIU/L','2026-09-15','Low'),(6,6,'HbA1c','7.4 %','2026-09-18','Diabetes range'),(7,7,'Fasting glucose','96 mg/dL','2026-09-20','Normal'),(8,8,'TSH','5.1 mIU/L','2026-09-22','High'),(9,9,'HbA1c','6 %','2026-09-25','Prediabetes range'),(10,10,'HbA1c','8.9 %','2026-10-26','Diabetes range'),(11,11,'HbA1c','9.4 %','2026-08-07','Diabetes range'),(12,12,'HbA1c','7.7 %','2026-06-11','Diabetes range'),(13,13,'TSH','8.9 mIU/L','2026-09-20','High'),(14,14,'TSH','8.3 mIU/L','2026-07-09','High'),(15,15,'LDL cholesterol','166 mg/dL','2026-07-26','High'),(16,16,'HbA1c','8.6 %','2026-07-01','Diabetes range'),(17,17,'Fasting glucose','92 mg/dL','2026-06-08',NULL),(18,18,'Blood pressure','160/99 mmHg','2026-08-22','Stage 2 hypertension'),(19,19,'HbA1c','8.9 %','2026-07-13','Diabetes range'),(20,20,'HbA1c','8.0 %','2026-08-27','Diabetes range'),(21,21,'Fasting glucose','95 mg/dL','2026-07-19',NULL),(22,22,'Fasting glucose','109 mg/dL','2026-07-22',NULL),(23,23,'HbA1c','6.0 %','2026-08-24','Prediabetes range'),(24,24,'TSH','10.4 mIU/L','2026-10-20','High'),(25,25,'HbA1c','6.2 %','2026-08-13','Prediabetes range'),(26,26,'HbA1c','8.7 %','2026-06-18','Diabetes range'),(27,27,'HbA1c','9.4 %','2026-08-06','Diabetes range'),(28,28,'HbA1c','7.9 %','2026-07-27','Diabetes range'),(29,29,'HbA1c','8.8 %','2026-07-05','Diabetes range'),(30,30,'HbA1c','8.5 %','2026-09-02','Diabetes range'),(31,31,'HbA1c','8.2 %','2026-10-20','Diabetes range'),(32,32,'HbA1c','6.7 %','2026-07-21','Diabetes range'),(33,33,'HbA1c','6.3 %','2026-10-13','Prediabetes range'),(34,34,'TSH','0.17 mIU/L','2026-09-30','Low'),(35,35,'HbA1c','8.2 %','2026-08-19','Diabetes range'),(36,36,'Fasting glucose','102 mg/dL','2026-10-16',NULL),(37,37,'Triglycerides','161 mg/dL','2026-10-22','High'),(38,38,'Fasting glucose','93 mg/dL','2026-07-09',NULL),(39,39,'TSH','6.7 mIU/L','2026-06-22','High'),(40,40,'HbA1c','8.9 %','2026-06-26','Diabetes range'),(41,41,'Fasting glucose','106 mg/dL','2026-07-24',NULL),(42,42,'Fasting glucose','109 mg/dL','2026-07-05',NULL),(43,43,'HbA1c','6.2 %','2026-06-10','Prediabetes range'),(44,44,'HbA1c','7.6 %','2026-08-09','Diabetes range'),(45,45,'HbA1c','8.1 %','2026-07-29','Diabetes range'),(46,46,'HbA1c','7.5 %','2026-07-19','Diabetes range'),(47,47,'HbA1c','8.4 %','2026-08-31','Diabetes range'),(48,48,'LDL cholesterol','192 mg/dL','2026-10-15','High'),(49,49,'HbA1c','9.1 %','2026-06-22','Diabetes range'),(50,50,'LDL cholesterol','199 mg/dL','2026-10-18','High'),(51,51,'Fasting glucose','94 mg/dL','2026-10-28',NULL),(52,52,'HbA1c','9.4 %','2026-10-07','Diabetes range'),(53,53,'Fasting glucose','108 mg/dL','2026-06-28',NULL),(54,54,'Triglycerides','206 mg/dL','2026-10-07','High'),(55,55,'TSH','7.3 mIU/L','2026-06-26','High'),(56,56,'HbA1c','6.6 %','2026-09-07','Diabetes range'),(57,57,'Bone densitometry (T-score)','-2.7','2026-11-03','Osteoporosis'),(58,58,'HbA1c','8.4 %','2026-10-31','Diabetes range'),(59,59,'HbA1c','9.4 %','2026-07-04','Diabetes range'),(60,60,'HbA1c','7.1 %','2026-08-05','Diabetes range'),(61,61,'Triglycerides','254 mg/dL','2026-10-03','High'),(62,62,'Triglycerides','181 mg/dL','2026-07-03','High'),(63,63,'HbA1c','9.4 %','2026-06-14','Diabetes range'),(64,64,'Blood pressure','162/90 mmHg','2026-08-18','Stage 2 hypertension'),(65,65,'Fasting glucose','120 mg/dL','2026-10-26',NULL),(66,66,'Fasting glucose','100 mg/dL','2026-06-25',NULL),(67,67,'TSH','7.8 mIU/L','2026-10-11','High'),(68,68,'Blood pressure','160/92 mmHg','2026-10-29','Stage 2 hypertension'),(69,69,'Triglycerides','216 mg/dL','2026-06-07','High'),(70,70,'Blood pressure','156/102 mmHg','2026-09-11','Stage 2 hypertension'),(71,71,'TSH','10.6 mIU/L','2026-08-25','High'),(72,72,'HbA1c','7.5 %','2026-07-20','Diabetes range'),(73,73,'Blood pressure','152/98 mmHg','2026-11-05','Stage 2 hypertension'),(74,74,'HbA1c','6.1 %','2026-06-08','Prediabetes range'),(75,75,'TSH','12.0 mIU/L','2026-09-11','High'),(76,76,'Fasting glucose','107 mg/dL','2026-06-29',NULL),(77,77,'HbA1c','9.1 %','2026-07-22','Diabetes range'),(78,78,'HbA1c','9.1 %','2026-09-28','Diabetes range'),(79,79,'Fasting glucose','98 mg/dL','2026-08-06',NULL),(80,80,'TSH','7.8 mIU/L','2026-06-21','High'),(81,81,'Fasting glucose','108 mg/dL','2026-10-26',NULL),(82,82,'LDL cholesterol','179 mg/dL','2026-10-16','High'),(83,83,'TSH','0.23 mIU/L','2026-09-23','Low'),(84,84,'Fasting glucose','94 mg/dL','2026-09-19',NULL),(85,85,'HbA1c','7.3 %','2026-06-16','Diabetes range'),(86,86,'HbA1c','9.5 %','2026-07-01','Diabetes range'),(87,87,'HbA1c','7.5 %','2026-06-17','Diabetes range'),(88,88,'Fasting glucose','98 mg/dL','2026-06-03',NULL),(89,89,'TSH','0.07 mIU/L','2026-07-01','Low'),(90,90,'TSH','9.8 mIU/L','2026-10-22','High'),(91,91,'HbA1c','9.2 %','2026-10-05','Diabetes range'),(92,92,'Bone densitometry (T-score)','-3.2','2026-08-12','Osteoporosis'),(93,93,'HbA1c','5.8 %','2026-07-27','Prediabetes range'),(94,94,'Blood pressure','168/100 mmHg','2026-06-12','Stage 2 hypertension'),(95,95,'Triglycerides','220 mg/dL','2026-10-02','High'),(96,96,'HbA1c','7.7 %','2026-08-31','Diabetes range'),(97,97,'HbA1c','6.1 %','2026-10-22','Prediabetes range'),(98,98,'TSH','10.0 mIU/L','2026-07-29','High'),(99,99,'Blood pressure','164/102 mmHg','2026-10-01','Stage 2 hypertension'),(100,100,'Testosterone','1.06 ng/mL','2026-08-10','High'),(101,101,'Fasting glucose','97 mg/dL','2026-07-21',NULL),(102,102,'Testosterone','0.63 ng/mL','2026-10-09','High'),(103,103,'HbA1c','7.8 %','2026-09-17','Diabetes range'),(104,104,'Fasting glucose','105 mg/dL','2026-08-19',NULL),(105,105,'HbA1c','9.3 %','2026-10-31','Diabetes range'),(106,106,'Fasting glucose','102 mg/dL','2026-07-17',NULL),(107,107,'Testosterone','0.89 ng/mL','2026-09-21','High'),(108,108,'LDL cholesterol','183 mg/dL','2026-06-29','High'),(109,109,'HbA1c','6.7 %','2026-07-19','Diabetes range'),(110,110,'Testosterone','0.63 ng/mL','2026-09-29','High'),(111,111,'Blood pressure','149/101 mmHg','2026-06-30','Stage 2 hypertension'),(112,112,'Bone densitometry (T-score)','-3.2','2026-11-02','Osteoporosis'),(113,113,'HbA1c','9.1 %','2026-08-18','Diabetes range'),(114,114,'HbA1c','8.8 %','2026-07-05','Diabetes range'),(115,115,'Fasting glucose','116 mg/dL','2026-07-27',NULL),(116,116,'HbA1c','9.2 %','2026-08-14','Diabetes range'),(117,117,'HbA1c','6.3 %','2026-07-30','Prediabetes range'),(118,118,'HbA1c','6.7 %','2026-10-04','Diabetes range'),(119,119,'Triglycerides','216 mg/dL','2026-07-15','High'),(120,120,'TSH','6.8 mIU/L','2026-06-10','High');
/*!40000 ALTER TABLE `medical_test` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medication`
--

DROP TABLE IF EXISTS `medication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medication` (
  `medication_id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `pubchem_cid` int DEFAULT NULL,
  `medication_chembl_id` varchar(20) DEFAULT NULL,
  `inchikey` char(27) DEFAULT NULL,
  `molecular_formula` varchar(50) DEFAULT NULL,
  `molecular_weight` decimal(7,2) DEFAULT NULL,
  PRIMARY KEY (`medication_id`),
  UNIQUE KEY `pubchem_cid` (`pubchem_cid`),
  UNIQUE KEY `medication_chembl_id` (`medication_chembl_id`),
  UNIQUE KEY `inchikey` (`inchikey`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medication`
--

LOCK TABLES `medication` WRITE;
/*!40000 ALTER TABLE `medication` DISABLE KEYS */;
INSERT INTO `medication` VALUES (1,'Levothyroxine',5819,'CHEMBL1624','XUIIKFGFIJCVMT-LBPRGKRZSA-N','C15H11I4NO4',776.87),(2,'Metformin',4091,'CHEMBL1431','XZWYZXLIPXDOLR-UHFFFAOYSA-N','C4H11N5',129.16),(3,'Methimazole',1349907,'CHEMBL1515','PMRYVIKBURPHAH-UHFFFAOYSA-N','C4H6N2S',114.17),(4,'Insulin glargine',118984454,'CHEMBL1201497','COCFEDIXXNGUNL-RFKWWTKHSA-N','C267H404N72O78S6',6063.00),(5,'Insulin detemir',16137271,'CHEMBL2104391','UGOZVNFCFYTPAZ-IOXYNQHNSA-N','C267H402N64O76S6',5917.00),(6,'Semaglutide',56843331,'CHEMBL2108724','DLSWIYLPEUIQAV-CCUURXOWSA-N','C187H291N45O59',4114.00),(7,'Atorvastatin',60823,'CHEMBL1487','XUKUURHRXDUEBC-KAYWLYCHSA-N','C33H35FN2O5',558.60),(8,'Enalapril',5388962,'CHEMBL578','GBXSMTUPTTWBMN-XIRDDKMYSA-N','C20H28N2O5',376.40),(9,'Alendronic acid',2088,'CHEMBL870','OGSPWJRAVKPPFI-UHFFFAOYSA-N','C4H13NO7P2',249.10);
/*!40000 ALTER TABLE `medication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medication_target`
--

DROP TABLE IF EXISTS `medication_target`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medication_target` (
  `medication_id` int NOT NULL,
  `target_chembl_id` varchar(20) NOT NULL,
  `action_type` varchar(50) DEFAULT NULL,
  `mechanism_of_action` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`medication_id`,`target_chembl_id`),
  KEY `target_chembl_id` (`target_chembl_id`),
  CONSTRAINT `medication_target_ibfk_1` FOREIGN KEY (`medication_id`) REFERENCES `medication` (`medication_id`),
  CONSTRAINT `medication_target_ibfk_2` FOREIGN KEY (`target_chembl_id`) REFERENCES `target` (`target_chembl_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medication_target`
--

LOCK TABLES `medication_target` WRITE;
/*!40000 ALTER TABLE `medication_target` DISABLE KEYS */;
INSERT INTO `medication_target` VALUES (1,'CHEMBL2111462','AGONIST','Thyroid hormone receptor agonist'),(2,'CHEMBL2363065','INHIBITOR','Mitochondrial complex I (NADH dehydrogenase) inhibitor'),(2,'CHEMBL3391681','INHIBITOR','Mitochondrial glycerol-3-phosphate dehydrogenase inhibitor'),(3,'CHEMBL1839','INHIBITOR','Thyroid peroxidase inhibitor'),(4,'CHEMBL1981','AGONIST','Insulin receptor agonist'),(5,'CHEMBL1981','AGONIST','Insulin receptor agonist'),(6,'CHEMBL1784','AGONIST','Glucagon-like peptide 1 receptor agonist'),(7,'CHEMBL402','INHIBITOR','HMG-CoA reductase inhibitor'),(8,'CHEMBL1808','INHIBITOR','Angiotensin-converting enzyme inhibitor'),(9,'CHEMBL1782','INHIBITOR','Farnesyl diphosphate synthase inhibitor');
/*!40000 ALTER TABLE `medication_target` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nutritionist`
--

DROP TABLE IF EXISTS `nutritionist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nutritionist` (
  `nutritionist_id` int NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `hospital_id` int DEFAULT NULL,
  PRIMARY KEY (`nutritionist_id`),
  KEY `hospital_id` (`hospital_id`),
  CONSTRAINT `nutritionist_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospital` (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nutritionist`
--

LOCK TABLES `nutritionist` WRITE;
/*!40000 ALTER TABLE `nutritionist` DISABLE KEYS */;
INSERT INTO `nutritionist` VALUES (1,'Ana Ruiz','ana.ruiz@lapaz-hosp.es',1),(2,'Pablo Martin','p.martin@sancarlos-hosp.es',2),(3,'Lucía Gómez',NULL,3),(4,'Teresa Blanco','t.blanco@lapaz-hosp.es',1),(5,'Clara Rubio','c.rubio@sancarlos-hosp.es',2),(6,'Daniel Prieto','d.prieto@husal-hosp.es',3),(7,'Laia Font','l.font@clinic-hosp.es',4),(8,'Marc Soler','m.soler@clinic-hosp.es',4);
/*!40000 ALTER TABLE `nutritionist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient`
--

DROP TABLE IF EXISTS `patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient` (
  `patient_id` int NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `weight` decimal(10,0) DEFAULT NULL,
  `height` decimal(10,0) DEFAULT NULL,
  `diagnosis` varchar(255) DEFAULT NULL,
  `endocrinologist_id` int DEFAULT NULL,
  `nutritionist_id` int DEFAULT NULL,
  PRIMARY KEY (`patient_id`),
  KEY `endocrinologist_id` (`endocrinologist_id`),
  KEY `nutritionist_id` (`nutritionist_id`),
  CONSTRAINT `patient_ibfk_1` FOREIGN KEY (`endocrinologist_id`) REFERENCES `endocrinologist` (`endocrinologist_id`),
  CONSTRAINT `patient_ibfk_2` FOREIGN KEY (`nutritionist_id`) REFERENCES `nutritionist` (`nutritionist_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient`
--

LOCK TABLES `patient` WRITE;
/*!40000 ALTER TABLE `patient` DISABLE KEYS */;
INSERT INTO `patient` VALUES (1,'Carlos Pérez',58,'Male',92,178,'Type 2 Diabetes',1,1),(2,'María López',36,'Female',70,165,'Hypothyroidism',2,2),(3,'Javier Fernandez',50,'Male',105,172,'Obesity',3,3),(4,'Sofía Moreno',43,'Female',68,162,'Type 2 Diabetes',1,1),(5,'Andrés Romero',25,'Male',NULL,180,'Hyperthyroidism',2,2),(6,'Carmen Ortega',71,'Female',80,158,'Type 2 Diabetes',1,1),(7,'David Jiménez',31,'Male',113,185,'Obesity',3,3),(8,'Isabel Castro',47,'Female',61,170,'Hypothyroidism',2,2),(9,'Raúl Díaz',38,'Male',88,180,'Prediabetes',1,1),(10,'Tomás Cortés',77,'Male',125,185,'Type 2 Diabetes',1,1),(11,'Andrea Romero',63,'Female',77,155,'Type 2 Diabetes',1,4),(12,'Eva Gómez',80,'Female',86,169,'Type 2 Diabetes',1,1),(13,'Cristina Cabrera',73,'Female',84,171,'Hypothyroidism',4,NULL),(14,'Óscar Muñoz',70,'Male',95,181,'Hypothyroidism',4,NULL),(15,'Iván Alonso',74,'Male',84,173,'Dyslipidemia',5,4),(16,'Silvia Gutiérrez',48,'Female',69,167,'Type 1 Diabetes',1,4),(17,'Marta Gutiérrez',37,'Female',99,167,'Obesity',1,4),(18,'Marta Martínez',52,'Female',74,171,'Hypertension',5,4),(19,'Iván Núñez',53,'Male',129,190,'Type 2 Diabetes',1,4),(20,'Raquel Gutiérrez',67,'Female',63,152,'Type 2 Diabetes',1,4),(21,'Paula Torres',41,'Female',107,166,'Obesity',1,4),(22,'Mario Ortiz',21,'Male',113,169,'Obesity',1,1),(23,'Nerea Ramírez',40,'Female',74,160,'Prediabetes',1,4),(24,'Luis Alonso',38,'Male',62,172,'Hypothyroidism',4,NULL),(25,'Inés Rubio',52,'Female',88,173,'Prediabetes',1,1),(26,'Pablo Ortiz',22,'Male',78,190,'Type 1 Diabetes',1,1),(27,'Alejandro Alonso',34,'Male',64,175,'Type 1 Diabetes',1,1),(28,'Luis Cortés',67,'Male',109,175,'Type 2 Diabetes',1,4),(29,'Luis Gómez',19,'Male',86,188,'Type 1 Diabetes',1,4),(30,'Marta Iglesias',52,'Female',83,157,'Type 2 Diabetes',1,1),(31,'Lorena Martínez',38,'Female',80,165,'Gestational Diabetes',1,1),(32,'Eva González',75,'Female',81,165,'Type 2 Diabetes',1,1),(33,'Manuel Ortiz',35,'Male',109,185,'Prediabetes',1,1),(34,'Nerea Castro',46,'Female',53,160,'Graves Disease',4,NULL),(35,'Julia González',76,'Female',87,152,'Type 2 Diabetes',1,1),(36,'Iván Medina',64,'Male',116,183,'Obesity',1,4),(37,'Raquel Gómez',63,'Female',102,170,'Metabolic Syndrome',5,1),(38,'Luis Medina',54,'Male',118,170,'Obesity',6,2),(39,'Beatriz Hernández',44,'Female',64,158,'Hypothyroidism',2,5),(40,'Hugo Sanz',67,'Male',124,186,'Type 2 Diabetes',7,2),(41,'Luis Ramírez',40,'Male',141,188,'Obesity',6,5),(42,'José Díaz',44,'Male',94,171,'Obesity',6,5),(43,'Iván Romero',52,'Male',96,189,'Prediabetes',7,5),(44,'Cristina Medina',37,'Female',60,153,'Type 1 Diabetes',7,2),(45,'Alejandro Sanz',52,'Male',126,186,'Type 2 Diabetes',7,5),(46,'Adrián Cortés',22,'Male',63,169,'Type 1 Diabetes',7,5),(47,'Silvia Díaz',71,'Female',68,153,'Type 2 Diabetes',7,5),(48,'Patricia Rivera',70,'Female',68,163,'Dyslipidemia',7,2),(49,'Rubén Ramírez',78,'Male',104,184,'Type 2 Diabetes',7,5),(50,'Jorge Cabrera',53,'Male',74,165,'Dyslipidemia',6,5),(51,'Diego Núñez',54,'Male',94,171,'Obesity',6,2),(52,'Diego Alonso',67,'Male',91,169,'Type 2 Diabetes',7,2),(53,'Alejandro Rodríguez',29,'Male',99,175,'Obesity',6,5),(54,'Manuel Flores',42,'Male',112,178,'Metabolic Syndrome',6,2),(55,'Pablo Sanz',60,'Male',86,184,'Hypothyroidism',2,NULL),(56,'Raquel Marín',43,'Female',54,152,'Type 1 Diabetes',7,5),(57,'Inés Castro',59,'Female',59,169,'Osteoporosis',7,NULL),(58,'Irene Núñez',26,'Female',67,154,'Gestational Diabetes',7,2),(59,'Inés Iglesias',79,'Female',70,160,'Type 2 Diabetes',7,2),(60,'Paula Muñoz',37,'Female',69,159,'Gestational Diabetes',7,5),(61,'Paula Iglesias',56,'Female',79,152,'Metabolic Syndrome',6,5),(62,'Pablo Núñez',58,'Male',96,167,'Metabolic Syndrome',8,6),(63,'Ignacio Ortiz',58,'Male',127,187,'Type 2 Diabetes',8,6),(64,'Adrián Martínez',48,'Male',78,174,'Hypertension',3,6),(65,'Alba Romero',45,'Female',86,166,'Obesity',3,3),(66,'Lucía Vázquez',37,'Female',118,172,'Obesity',3,3),(67,'Irene González',69,'Female',66,156,'Hypothyroidism',9,3),(68,'Inés Ortiz',61,'Female',66,159,'Hypertension',3,6),(69,'Elena Sánchez',55,'Female',86,157,'Metabolic Syndrome',8,3),(70,'Elena Cabrera',52,'Female',64,155,'Hypertension',8,6),(71,'Iván Flores',31,'Male',88,184,'Hypothyroidism',9,6),(72,'Víctor Flores',50,'Male',86,182,'Type 1 Diabetes',8,6),(73,'Paula Núñez',69,'Female',86,172,'Hypertension',3,6),(74,'Jorge Flores',65,'Male',98,184,'Prediabetes',8,6),(75,'Mario Muñoz',60,'Male',82,183,'Hypothyroidism',9,3),(76,'Jorge Vega',27,'Male',105,171,'Obesity',3,6),(77,'Sara Méndez',66,'Female',86,173,'Type 2 Diabetes',8,3),(78,'Elena Martínez',22,'Female',71,169,'Type 1 Diabetes',8,3),(79,'Lorena Iglesias',23,'Female',89,165,'Obesity',3,6),(80,'Laura Vázquez',75,'Female',60,161,'Hypothyroidism',9,NULL),(81,'José Rodríguez',57,'Male',101,174,'Obesity',3,6),(82,'Rubén Méndez',53,'Male',107,187,'Dyslipidemia',8,3),(83,'Sara Vázquez',41,'Female',62,164,'Hyperthyroidism',9,NULL),(84,'Alejandro Vázquez',44,'Male',125,188,'Obesity',3,6),(85,'Andrea Torres',61,'Female',81,164,'Type 2 Diabetes',8,3),(86,'Guillem Bosch',78,'Male',116,185,'Type 2 Diabetes',10,7),(87,'Víctor Torres',80,'Male',96,188,'Type 2 Diabetes',10,8),(88,'Marta Núñez',49,'Female',105,170,'Obesity',12,8),(89,'Lucía Vega',39,'Female',49,156,'Graves Disease',11,NULL),(90,'Aina Pujol',30,'Female',65,160,'Hashimoto Thyroiditis',11,7),(91,'Montserrat Mas',23,'Female',58,164,'Type 1 Diabetes',10,8),(92,'Berta Casals',84,'Female',61,159,'Osteoporosis',13,NULL),(93,'Hugo Vega',57,'Male',96,191,'Prediabetes',10,8),(94,'Gemma Bosch',61,'Female',92,167,'Hypertension',13,8),(95,'Lucía Alonso',60,'Female',92,168,'Metabolic Syndrome',13,7),(96,'Aina Martínez',58,'Female',97,160,'Type 2 Diabetes',10,7),(97,'Ona Ferrer',48,'Female',80,165,'Prediabetes',10,7),(98,'Neus Soler',46,'Female',62,169,'Hashimoto Thyroiditis',11,NULL),(99,'José Méndez',74,'Male',90,166,'Hypertension',13,7),(100,'Silvia Flores',19,'Female',91,168,'Polycystic Ovary Syndrome',13,8),(101,'Irene Martínez',65,'Female',95,175,'Obesity',12,8),(102,'Lucía Martínez',19,'Female',78,152,'Polycystic Ovary Syndrome',13,8),(103,'Sara Vega',26,'Female',73,161,'Gestational Diabetes',10,8),(104,'Paula Cabrera',25,'Female',76,152,'Obesity',12,7),(105,'Ona Soler',73,'Female',87,154,'Type 2 Diabetes',10,7),(106,'Ona Martínez',65,'Female',99,154,'Obesity',12,8),(107,'Sara Iglesias',24,'Female',63,167,'Polycystic Ovary Syndrome',13,8),(108,'Pol Sala',61,'Male',79,175,'Dyslipidemia',13,7),(109,'Rocío Núñez',26,'Female',58,164,'Type 1 Diabetes',10,8),(110,'Aina Bosch',22,'Female',93,174,'Polycystic Ovary Syndrome',13,7),(111,'Álvaro Méndez',45,'Male',79,174,'Hypertension',13,8),(112,'Marta Hernández',85,'Female',62,156,'Osteoporosis',13,NULL),(113,'Montserrat Martínez',70,'Female',101,174,'Type 2 Diabetes',10,7),(114,'Alberto González',48,'Male',92,178,'Type 2 Diabetes',10,7),(115,'Luis Rivera',22,'Male',146,184,'Obesity',12,7),(116,'Sara González',22,'Female',67,163,'Type 1 Diabetes',10,8),(117,'Hugo Méndez',62,'Male',88,181,'Prediabetes',10,8),(118,'Ignacio Gutiérrez',49,'Male',84,186,'Type 1 Diabetes',10,8),(119,'Mireia Ramírez',61,'Female',78,156,'Metabolic Syndrome',13,8),(120,'Xavier Sala',54,'Male',64,167,'Hypothyroidism',11,NULL);
/*!40000 ALTER TABLE `patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription`
--

DROP TABLE IF EXISTS `prescription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription` (
  `prescription_id` int NOT NULL,
  `patient_id` int DEFAULT NULL,
  `endocrinologist_id` int DEFAULT NULL,
  `medication` varchar(255) DEFAULT NULL,
  `dosage` varchar(255) DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `medication_id` int DEFAULT NULL,
  PRIMARY KEY (`prescription_id`),
  KEY `patient_id` (`patient_id`),
  KEY `endocrinologist_id` (`endocrinologist_id`),
  KEY `medication_id` (`medication_id`),
  CONSTRAINT `prescription_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`),
  CONSTRAINT `prescription_ibfk_2` FOREIGN KEY (`endocrinologist_id`) REFERENCES `endocrinologist` (`endocrinologist_id`),
  CONSTRAINT `prescription_ibfk_3` FOREIGN KEY (`medication_id`) REFERENCES `medication` (`medication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription`
--

LOCK TABLES `prescription` WRITE;
/*!40000 ALTER TABLE `prescription` DISABLE KEYS */;
INSERT INTO `prescription` VALUES (1,1,1,'Metformin','850 mg twice daily','2026-09-03',2),(2,2,2,'Levothyroxine','50 mcg once daily','2026-09-08',1),(3,4,1,'Metformin','500 mg once daily','2026-09-12',2),(4,5,2,'Methimazole','10 mg once daily','2026-09-16',3),(5,10,1,'Metformin','850 mg twice daily','2026-10-30',2),(6,11,1,'Metformin','1000 mg twice daily','2026-08-14',2),(7,12,1,'Metformin','850 mg twice daily','2026-06-17',2),(8,13,4,'Levothyroxine','25 mcg once daily','2026-09-21',1),(9,14,4,'Levothyroxine','25 mcg once daily','2026-07-16',1),(10,15,5,'Atorvastatin','20 mg once daily','2026-07-29',7),(11,16,1,'Insulin glargine','14 units at night','2026-07-04',4),(12,18,5,'Enalapril','10 mg once daily','2026-08-30',8),(13,19,1,'Metformin','500 mg once daily','2026-07-17',2),(14,20,1,'Metformin','500 mg once daily','2026-08-27',2),(15,26,1,'Insulin glargine','14 units at night','2026-06-26',4),(16,27,1,'Insulin glargine','14 units at night','2026-08-11',4),(17,28,1,'Metformin','1000 mg twice daily','2026-08-01',2),(18,29,1,'Insulin glargine','14 units at night','2026-07-12',4),(19,30,1,'Metformin','1000 mg twice daily','2026-09-03',2),(20,32,1,'Metformin','850 mg twice daily','2026-07-26',2),(21,34,4,'Methimazole','20 mg once daily','2026-10-01',3),(22,35,1,'Metformin','1000 mg twice daily','2026-08-19',2),(23,36,1,'Semaglutide','0.5 mg once weekly','2026-10-19',6),(24,39,2,'Levothyroxine','75 mcg once daily','2026-06-28',1),(25,40,7,'Metformin','500 mg once daily','2026-06-27',2),(26,43,7,'Metformin','500 mg once daily','2026-06-16',2),(27,44,7,'Insulin glargine','18 units at night','2026-08-13',4),(28,45,7,'Metformin','500 mg once daily','2026-08-03',2),(29,46,7,'Insulin glargine','22 units at night','2026-07-24',4),(30,47,7,'Metformin','850 mg twice daily','2026-09-03',2),(31,48,7,'Atorvastatin','20 mg once daily','2026-10-19',7),(32,49,7,'Metformin','1000 mg twice daily','2026-06-30',2),(33,50,6,'Atorvastatin','20 mg once daily','2026-10-20',7),(34,52,7,'Metformin','850 mg twice daily','2026-10-14',2),(35,55,2,'Levothyroxine','25 mcg once daily','2026-06-25',1),(36,56,7,'Insulin glargine','18 units at night','2026-09-09',4),(37,57,7,'Alendronic acid','70 mg once weekly','2026-11-05',9),(38,58,7,'Insulin detemir','10 units at night','2026-10-30',5),(39,59,7,'Metformin','850 mg twice daily','2026-07-10',2),(40,61,6,'Metformin','850 mg once daily','2026-10-08',2),(41,62,8,'Metformin','850 mg once daily','2026-07-01',2),(42,63,8,'Metformin','1000 mg twice daily','2026-06-12',2),(43,64,3,'Enalapril','10 mg once daily','2026-08-22',8),(44,65,3,'Semaglutide','0.5 mg once weekly','2026-10-25',6),(45,67,9,'Levothyroxine','75 mcg once daily','2026-10-09',1),(46,69,8,'Metformin','850 mg once daily','2026-06-10',2),(47,70,8,'Enalapril','20 mg once daily','2026-09-16',8),(48,71,9,'Levothyroxine','75 mcg once daily','2026-09-02',1),(49,72,8,'Insulin glargine','18 units at night','2026-07-19',4),(50,75,9,'Levothyroxine','50 mcg once daily','2026-09-16',1),(51,77,8,'Metformin','500 mg once daily','2026-07-22',2),(52,78,8,'Insulin glargine','14 units at night','2026-10-06',4),(53,80,9,'Levothyroxine','75 mcg once daily','2026-06-27',1),(54,82,8,'Atorvastatin','40 mg once daily','2026-10-18',7),(55,83,9,'Methimazole','15 mg once daily','2026-09-27',3),(56,84,3,'Semaglutide','2.4 mg once weekly','2026-09-20',6),(57,85,8,'Metformin','1000 mg twice daily','2026-06-25',2),(58,86,10,'Metformin','500 mg once daily','2026-07-08',2),(59,87,10,'Metformin','1000 mg twice daily','2026-06-18',2),(60,89,11,'Methimazole','20 mg once daily','2026-06-30',3),(61,90,11,'Levothyroxine','50 mcg once daily','2026-10-22',1),(62,91,10,'Insulin glargine','18 units at night','2026-10-10',4),(63,92,13,'Alendronic acid','70 mg once weekly','2026-08-14',9),(64,93,10,'Metformin','500 mg once daily','2026-07-27',2),(65,94,13,'Enalapril','20 mg once daily','2026-06-18',8),(66,95,13,'Metformin','850 mg once daily','2026-10-01',2),(67,96,10,'Metformin','1000 mg twice daily','2026-09-04',2),(68,97,10,'Metformin','500 mg once daily','2026-10-23',2),(69,99,13,'Enalapril','20 mg once daily','2026-09-30',8),(70,102,13,'Metformin','500 mg twice daily','2026-10-09',2),(71,107,13,'Metformin','500 mg twice daily','2026-09-25',2),(72,108,13,'Atorvastatin','40 mg once daily','2026-06-28',7),(73,109,10,'Insulin glargine','14 units at night','2026-07-16',4),(74,112,13,'Alendronic acid','70 mg once weekly','2026-10-31',9),(75,113,10,'Metformin','500 mg once daily','2026-08-22',2),(76,114,10,'Metformin','1000 mg twice daily','2026-07-09',2),(77,115,12,'Semaglutide','2.4 mg once weekly','2026-07-28',6),(78,116,10,'Insulin glargine','14 units at night','2026-08-19',4),(79,118,10,'Insulin glargine','14 units at night','2026-10-09',4),(80,120,11,'Levothyroxine','100 mcg once daily','2026-06-08',1);
/*!40000 ALTER TABLE `prescription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `target`
--

DROP TABLE IF EXISTS `target`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `target` (
  `target_chembl_id` varchar(20) NOT NULL,
  `target_name` varchar(255) DEFAULT NULL,
  `target_type` varchar(50) DEFAULT NULL,
  `organism` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`target_chembl_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `target`
--

LOCK TABLES `target` WRITE;
/*!40000 ALTER TABLE `target` DISABLE KEYS */;
INSERT INTO `target` VALUES ('CHEMBL1782','Farnesyl pyrophosphate synthase','SINGLE PROTEIN','Homo sapiens'),('CHEMBL1784','Glucagon-like peptide 1 receptor','SINGLE PROTEIN','Homo sapiens'),('CHEMBL1808','Angiotensin-converting enzyme','SINGLE PROTEIN','Homo sapiens'),('CHEMBL1839','Thyroid peroxidase','SINGLE PROTEIN','Homo sapiens'),('CHEMBL1981','Insulin receptor','SINGLE PROTEIN','Homo sapiens'),('CHEMBL2111462','Thyroid hormone receptor','PROTEIN COMPLEX','Homo sapiens'),('CHEMBL2363065','Mitochondrial complex I (NADH dehydrogenase)','PROTEIN COMPLEX','Homo sapiens'),('CHEMBL3391681','Glycerol-3-phosphate dehydrogenase, mitochondrial','SINGLE PROTEIN','Homo sapiens'),('CHEMBL402','3-hydroxy-3-methylglutaryl-coenzyme A reductase','SINGLE PROTEIN','Homo sapiens');
/*!40000 ALTER TABLE `target` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `treatment`
--

DROP TABLE IF EXISTS `treatment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `treatment` (
  `treatment_id` int NOT NULL,
  `patient_id` int DEFAULT NULL,
  `medication` varchar(255) DEFAULT NULL,
  `dosage` varchar(255) DEFAULT NULL,
  `diet_plan` text,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`treatment_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `treatment_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `treatment`
--

LOCK TABLES `treatment` WRITE;
/*!40000 ALTER TABLE `treatment` DISABLE KEYS */;
INSERT INTO `treatment` VALUES (1,1,'Metformin','850 mg 2x/day','Low-carb diet, 1800 kcal','2026-09-03',NULL),(2,2,'Levothyroxine','50 mcg/day',NULL,'2026-09-08',NULL),(3,3,NULL,NULL,'Mediterranean diet, 2000 kcal, 30 min walk daily','2026-09-10','2027-03-10'),(4,10,'Metformin','850 mg twice daily','Low-carb diet, 1800 kcal','2026-10-30',NULL),(5,11,'Metformin','1000 mg twice daily','Low glycaemic index diet, 1700 kcal','2026-08-14',NULL),(6,12,'Metformin','850 mg twice daily','Carbohydrate counting, 2000 kcal','2026-06-17',NULL),(7,15,'Atorvastatin','20 mg once daily','DASH diet, < 5 g salt/day','2026-07-29',NULL),(8,16,'Insulin glargine','14 units at night','Low glycaemic index diet, 1700 kcal','2026-07-04',NULL),(9,17,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-06-14',NULL),(10,18,'Enalapril','10 mg once daily','Mediterranean diet, low saturated fat','2026-08-30',NULL),(11,19,'Metformin','500 mg once daily','Low-carb diet, 1800 kcal','2026-07-17',NULL),(12,20,'Metformin','500 mg once daily','Low glycaemic index diet, 1700 kcal','2026-08-27',NULL),(13,21,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-07-25',NULL),(14,22,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-07-28',NULL),(15,23,NULL,NULL,'Low glycaemic index diet, 1700 kcal','2026-09-02',NULL),(16,25,NULL,NULL,'Low glycaemic index diet, 1700 kcal','2026-08-21',NULL),(17,26,'Insulin glargine','14 units at night','Carbohydrate counting, 2000 kcal','2026-06-26',NULL),(18,27,'Insulin glargine','14 units at night','Low-carb diet, 1800 kcal','2026-08-11',NULL),(19,28,'Metformin','1000 mg twice daily','Carbohydrate counting, 2000 kcal','2026-08-01',NULL),(20,29,'Insulin glargine','14 units at night','Carbohydrate counting, 2000 kcal','2026-07-12',NULL),(21,30,'Metformin','1000 mg twice daily','Carbohydrate counting, 2000 kcal','2026-09-03',NULL),(22,31,NULL,NULL,'Low-carb diet, 1800 kcal','2026-10-27',NULL),(23,32,'Metformin','850 mg twice daily','Low glycaemic index diet, 1700 kcal','2026-07-26',NULL),(24,33,NULL,NULL,'Carbohydrate counting, 2000 kcal','2026-10-19',NULL),(25,35,'Metformin','1000 mg twice daily','Low-carb diet, 1800 kcal','2026-08-19',NULL),(26,36,'Semaglutide','0.5 mg once weekly','Calorie deficit -500 kcal/day, strength training 2x/week','2026-10-19',NULL),(27,37,NULL,NULL,'Mediterranean diet, low saturated fat','2026-10-27',NULL),(28,38,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-07-18',NULL),(29,39,'Levothyroxine','75 mcg once daily','Mediterranean diet, low saturated fat','2026-06-28',NULL),(30,40,'Metformin','500 mg once daily','Carbohydrate counting, 2000 kcal','2026-06-27',NULL),(31,41,NULL,NULL,'Calorie deficit -500 kcal/day, strength training 2x/week','2026-07-31',NULL),(32,42,NULL,NULL,'Calorie deficit -500 kcal/day, strength training 2x/week','2026-07-11',NULL),(33,43,'Metformin','500 mg once daily','Low glycaemic index diet, 1700 kcal','2026-06-16',NULL),(34,44,'Insulin glargine','18 units at night','Carbohydrate counting, 2000 kcal','2026-08-13',NULL),(35,45,'Metformin','500 mg once daily','Low glycaemic index diet, 1700 kcal','2026-08-03',NULL),(36,46,'Insulin glargine','22 units at night','Low-carb diet, 1800 kcal','2026-07-24',NULL),(37,47,'Metformin','850 mg twice daily','Low-carb diet, 1800 kcal','2026-09-03',NULL),(38,48,'Atorvastatin','20 mg once daily','Low-salt Mediterranean diet, 1800 kcal','2026-10-19',NULL),(39,49,'Metformin','1000 mg twice daily','Carbohydrate counting, 2000 kcal','2026-06-30',NULL),(40,50,'Atorvastatin','20 mg once daily','Low-salt Mediterranean diet, 1800 kcal','2026-10-20',NULL),(41,51,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-11-04',NULL),(42,52,'Metformin','850 mg twice daily','Low-carb diet, 1800 kcal','2026-10-14',NULL),(43,53,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-07-05',NULL),(44,54,NULL,NULL,'Low-salt Mediterranean diet, 1800 kcal','2026-10-15',NULL),(45,56,'Insulin glargine','18 units at night','Carbohydrate counting, 2000 kcal','2026-09-09',NULL),(46,58,'Insulin detemir','10 units at night','Low-carb diet, 1800 kcal','2026-10-30',NULL),(47,59,'Metformin','850 mg twice daily','Low-carb diet, 1800 kcal','2026-07-10',NULL),(48,60,NULL,NULL,'Low glycaemic index diet, 1700 kcal','2026-08-13',NULL),(49,61,'Metformin','850 mg once daily','DASH diet, < 5 g salt/day','2026-10-08',NULL),(50,62,'Metformin','850 mg once daily','Mediterranean diet, low saturated fat','2026-07-01',NULL),(51,63,'Metformin','1000 mg twice daily','Low-carb diet, 1800 kcal','2026-06-12',NULL),(52,64,'Enalapril','10 mg once daily','DASH diet, < 5 g salt/day','2026-08-22',NULL),(53,65,'Semaglutide','0.5 mg once weekly','Mediterranean diet, 1500 kcal, 30 min walk daily','2026-10-25',NULL),(54,66,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-06-30',NULL),(55,67,'Levothyroxine','75 mcg once daily','Low-salt Mediterranean diet, 1800 kcal','2026-10-09',NULL),(56,68,NULL,NULL,'Mediterranean diet, low saturated fat','2026-11-05',NULL),(57,69,'Metformin','850 mg once daily','Low-salt Mediterranean diet, 1800 kcal','2026-06-10',NULL),(58,70,'Enalapril','20 mg once daily','Mediterranean diet, low saturated fat','2026-09-16',NULL),(59,71,'Levothyroxine','75 mcg once daily','Mediterranean diet, low saturated fat','2026-09-02',NULL),(60,72,'Insulin glargine','18 units at night','Carbohydrate counting, 2000 kcal','2026-07-19',NULL),(61,73,NULL,NULL,'Low-salt Mediterranean diet, 1800 kcal','2026-11-10',NULL),(62,74,NULL,NULL,'Carbohydrate counting, 2000 kcal','2026-06-14',NULL),(63,75,'Levothyroxine','50 mcg once daily','DASH diet, < 5 g salt/day','2026-09-16',NULL),(64,76,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-07-06',NULL),(65,77,'Metformin','500 mg once daily','Carbohydrate counting, 2000 kcal','2026-07-22',NULL),(66,78,'Insulin glargine','14 units at night','Carbohydrate counting, 2000 kcal','2026-10-06',NULL),(67,79,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-08-13',NULL),(68,81,NULL,NULL,'Calorie deficit -500 kcal/day, strength training 2x/week','2026-10-31',NULL),(69,82,'Atorvastatin','40 mg once daily','Low-salt Mediterranean diet, 1800 kcal','2026-10-18',NULL),(70,84,'Semaglutide','2.4 mg once weekly','Mediterranean diet, 1500 kcal, 30 min walk daily','2026-09-20',NULL),(71,85,'Metformin','1000 mg twice daily','Carbohydrate counting, 2000 kcal','2026-06-25',NULL),(72,86,'Metformin','500 mg once daily','Low-carb diet, 1800 kcal','2026-07-08',NULL),(73,87,'Metformin','1000 mg twice daily','Low glycaemic index diet, 1700 kcal','2026-06-18',NULL),(74,88,NULL,NULL,'Calorie deficit -500 kcal/day, strength training 2x/week','2026-06-11',NULL),(75,90,'Levothyroxine','50 mcg once daily','DASH diet, < 5 g salt/day','2026-10-22',NULL),(76,91,'Insulin glargine','18 units at night','Low-carb diet, 1800 kcal','2026-10-10',NULL),(77,93,'Metformin','500 mg once daily','Low-carb diet, 1800 kcal','2026-07-27',NULL),(78,94,'Enalapril','20 mg once daily','DASH diet, < 5 g salt/day','2026-06-18',NULL),(79,95,'Metformin','850 mg once daily','Mediterranean diet, low saturated fat','2026-10-01',NULL),(80,96,'Metformin','1000 mg twice daily','Low-carb diet, 1800 kcal','2026-09-04',NULL),(81,97,'Metformin','500 mg once daily','Low glycaemic index diet, 1700 kcal','2026-10-23',NULL),(82,99,'Enalapril','20 mg once daily','DASH diet, < 5 g salt/day','2026-09-30',NULL),(83,100,NULL,NULL,'Mediterranean diet, low saturated fat','2026-08-17',NULL),(84,101,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-07-26',NULL),(85,102,'Metformin','500 mg twice daily','DASH diet, < 5 g salt/day','2026-10-09',NULL),(86,103,NULL,NULL,'Carbohydrate counting, 2000 kcal','2026-09-26',NULL),(87,104,NULL,NULL,'Calorie deficit -500 kcal/day, strength training 2x/week','2026-08-28',NULL),(88,105,NULL,NULL,'Low-carb diet, 1800 kcal','2026-11-09',NULL),(89,106,NULL,NULL,'Mediterranean diet, 1500 kcal, 30 min walk daily','2026-07-25',NULL),(90,107,'Metformin','500 mg twice daily','DASH diet, < 5 g salt/day','2026-09-25',NULL),(91,108,'Atorvastatin','40 mg once daily','DASH diet, < 5 g salt/day','2026-06-28',NULL),(92,109,'Insulin glargine','14 units at night','Low glycaemic index diet, 1700 kcal','2026-07-16',NULL),(93,110,NULL,NULL,'Low-salt Mediterranean diet, 1800 kcal','2026-10-08',NULL),(94,111,NULL,NULL,'DASH diet, < 5 g salt/day','2026-07-07',NULL),(95,113,'Metformin','500 mg once daily','Low-carb diet, 1800 kcal','2026-08-22',NULL),(96,114,'Metformin','1000 mg twice daily','Low-carb diet, 1800 kcal','2026-07-09',NULL),(97,115,'Semaglutide','2.4 mg once weekly','Mediterranean diet, 1500 kcal, 30 min walk daily','2026-07-28',NULL),(98,116,'Insulin glargine','14 units at night','Low-carb diet, 1800 kcal','2026-08-19',NULL),(99,117,NULL,NULL,'Low-carb diet, 1800 kcal','2026-08-08',NULL),(100,118,'Insulin glargine','14 units at night','Carbohydrate counting, 2000 kcal','2026-10-09',NULL),(101,119,NULL,NULL,'Mediterranean diet, low saturated fat','2026-07-21',NULL);
/*!40000 ALTER TABLE `treatment` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 16:56:55
