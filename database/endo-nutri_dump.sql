CREATE DATABASE  IF NOT EXISTS `endo_nutri` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `endo_nutri`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: endo_nutri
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
INSERT INTO `appointment` VALUES (1,1,'Endocrinologist','2026-09-01','First visit. HbA1c ordered.'),(2,1,'Nutritionist','2026-09-15','Diet plan explained'),(3,2,'Endocrinologist','2026-09-05','Tiredness, weight gain'),(4,3,'Nutritionist','2026-09-10','BMI 35.6, start weight-loss plan'),(5,6,'Endocrinologist','2026-09-18','Control visit'),(6,7,'Nutritionist','2026-09-20','Weight-loss goal: -10 kg in 6 months');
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
INSERT INTO `endocrinologist` VALUES (1,'Laura García','Diabetes','l.garcia@lapaz-hosp.es',1),(2,'Miguel Torres','Thyroid','m.torres@sancarlos-hosp.es',2),(3,'Elena Sánchez','Obesity','e.sanchez@husal-hosp.es',3);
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
INSERT INTO `hospital` VALUES (1,'Hospital Universitario La Paz','Madrid','+34 910 000 001'),(2,'Hospital Clínico San Carlos','Madrid','+34 910 000 002'),(3,'Hospital Universitario de Salamanca','Salamanca','+34 923 000 003');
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
INSERT INTO `medical_test` VALUES (1,1,'HbA1c','8.1 %','2026-09-03','Diabetes range'),(2,2,'TSH','7.2 mIU/L','2026-09-05','High'),(3,3,'Fasting glucose','118 mg/dL','2026-09-10','Impaired fasting glucose'),(4,4,'HbA1c','6.9 %','2026-09-12','Diabetes range'),(5,5,'TSH','0.1 mIU/L','2026-09-15','Low'),(6,6,'HbA1c','7.4 %','2026-09-18','Diabetes range'),(7,7,'Fasting glucose','96 mg/dL','2026-09-20','Normal'),(8,8,'TSH','5.1 mIU/L','2026-09-22','High'),(9,9,'HbA1c','6 %','2026-09-25','Prediabetes range');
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
INSERT INTO `medication` VALUES (1,'Levothyroxine',5819,'CHEMBL1624','XUIIKFGFIJCVMT-LBPRGKRZSA-N','C15H11I4NO4',776.87),(2,'Metformin',4091,'CHEMBL1431','XZWYZXLIPXDOLR-UHFFFAOYSA-N','C4H11N5',129.16),(3,'Methimazole',1349907,'CHEMBL1515','PMRYVIKBURPHAH-UHFFFAOYSA-N','C4H6N2S',114.17);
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
INSERT INTO `medication_target` VALUES (1,'CHEMBL2111462','AGONIST','Thyroid hormone receptor agonist'),(2,'CHEMBL2363065','INHIBITOR','Mitochondrial complex I (NADH dehydrogenase) inhibitor'),(2,'CHEMBL3391681','INHIBITOR','Mitochondrial glycerol-3-phosphate dehydrogenase inhibitor'),(3,'CHEMBL1839','INHIBITOR','Thyroid peroxidase inhibitor');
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
INSERT INTO `nutritionist` VALUES (1,'Ana Ruiz','ana.ruiz@lapaz-hosp.es',1),(2,'Pablo Martin','p.martin@sancarlos-hosp.es',2),(3,'Lucía Gómez',NULL,3);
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
INSERT INTO `patient` VALUES (1,'Carlos Pérez',58,'Male',92,178,'Type 2 Diabetes',1,1),(2,'María López',36,'Female',70,165,'Hypothyroidism',2,2),(3,'Javier Fernandez',50,'Male',105,172,'Obesity',3,3),(4,'Sofía Moreno',43,'Female',68,162,'Type 2 Diabetes',1,1),(5,'Andrés Romero',25,'Male',NULL,180,'Hyperthyroidism',2,2),(6,'Carmen Ortega',71,'Female',80,158,'Type 2 Diabetes',1,1),(7,'David Jiménez',31,'Male',113,185,'Obesity',3,3),(8,'Isabel Castro',47,'Female',61,170,'Hypothyroidism',2,2),(9,'Raúl Díaz',38,'Male',88,180,'Prediabetes',1,1);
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
INSERT INTO `prescription` VALUES (1,1,1,'Metformin','850 mg twice daily','2026-09-03',2),(2,2,2,'Levothyroxine','50 mcg once daily','2026-09-08',1),(3,4,1,'Metformin','500 mg once daily','2026-09-12',2),(4,5,2,'Methimazole','10 mg once daily','2026-09-16',3);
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
INSERT INTO `target` VALUES ('CHEMBL1839','Thyroid peroxidase','SINGLE PROTEIN','Homo sapiens'),('CHEMBL2111462','Thyroid hormone receptor','PROTEIN COMPLEX','Homo sapiens'),('CHEMBL2363065','Mitochondrial complex I (NADH dehydrogenase)','PROTEIN COMPLEX','Homo sapiens'),('CHEMBL3391681','Glycerol-3-phosphate dehydrogenase, mitochondrial','SINGLE PROTEIN','Homo sapiens');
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
INSERT INTO `treatment` VALUES (1,1,'Metformin','850 mg 2x/day','Low-carb diet, 1800 kcal','2026-09-03',NULL),(2,2,'Levothyroxine','50 mcg/day',NULL,'2026-09-08',NULL),(3,3,NULL,NULL,'Mediterranean diet, 2000 kcal, 30 min walk daily','2026-09-10','2027-03-10');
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

-- Dump completed on 2026-12-06 17:29:45
