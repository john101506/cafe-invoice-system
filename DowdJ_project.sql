CREATE DATABASE  IF NOT EXISTS `cafe_invoice_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `cafe_invoice_db`;
-- MySQL dump 10.13  Distrib 8.0.45, for macos15 (arm64)
--
-- Host: localhost    Database: cafe_invoice_db
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '05e466c6-f7f9-11f0-bd62-10cfe2fd4c86:1-16738';

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_email` varchar(100) NOT NULL,
  `employee_name` varchar(100) NOT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`employee_email`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES ('davise@veryrealcafe.com','Emily Davis',4),('dawsone@veryrealcafe.com','Eli Dawson',4),('johnsonj@veryrealcafe.com','Mike Johnson',3),('palmad@veryrealcafe.com','Don Palma',3),('parkl@veryrealcafe.com','Lisa Park',4),('riverac@veryrealcafe.com','Carlos Rivera',4),('rodriguezc@veryrealcafe.com','Claudia Rodriguez',2),('saekir@veryrealcafe.com','Rosie (Kazuko) Saeki',1),('wilsont@veryrealcafe.com','Tom Wilson',4);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gl_account`
--

DROP TABLE IF EXISTS `gl_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gl_account` (
  `account_number` varchar(50) NOT NULL,
  `vendor_id` int NOT NULL,
  `budget_amount` decimal(10,2) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`account_number`),
  KEY `vendor_id` (`vendor_id`),
  CONSTRAINT `gl_account_ibfk_1` FOREIGN KEY (`vendor_id`) REFERENCES `vendor` (`vendor_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gl_account`
--

LOCK TABLES `gl_account` WRITE;
/*!40000 ALTER TABLE `gl_account` DISABLE KEYS */;
INSERT INTO `gl_account` VALUES ('GL-1001',1,5000.00,1),('GL-1002',2,5000.00,1),('GL-1003',3,5000.00,1),('GL-1004',4,5000.00,1),('GL-1005',5,5000.00,1),('GL-1006',6,5000.00,1),('GL-1007',7,5000.00,1),('GL-1008',8,5000.00,1);
/*!40000 ALTER TABLE `gl_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice`
--

DROP TABLE IF EXISTS `invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice` (
  `invoice_id` varchar(50) NOT NULL,
  `vendor_id` int NOT NULL,
  `employee_email` varchar(100) NOT NULL,
  `invoice_date` date NOT NULL,
  `status_id` int NOT NULL,
  `invoice_total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`invoice_id`),
  KEY `vendor_id` (`vendor_id`),
  KEY `employee_email` (`employee_email`),
  KEY `status_id` (`status_id`),
  CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`vendor_id`) REFERENCES `vendor` (`vendor_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `invoice_ibfk_2` FOREIGN KEY (`employee_email`) REFERENCES `employee` (`employee_email`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `invoice_ibfk_3` FOREIGN KEY (`status_id`) REFERENCES `invoice_status` (`status_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice`
--

LOCK TABLES `invoice` WRITE;
/*!40000 ALTER TABLE `invoice` DISABLE KEYS */;
INSERT INTO `invoice` VALUES ('INV-2026-001',1,'johnsonj@veryrealcafe.com','2026-01-05',4,1060.00),('INV-2026-002',2,'palmad@veryrealcafe.com','2026-01-10',4,272.00),('INV-2026-003',3,'johnsonj@veryrealcafe.com','2026-01-15',4,1575.00),('INV-2026-004',4,'rodriguezc@veryrealcafe.com','2026-02-01',5,2465.00),('INV-2026-005',5,'rodriguezc@veryrealcafe.com','2026-02-10',5,583.00),('INV-2026-006',6,'saekir@veryrealcafe.com','2026-02-14',5,1900.00),('INV-2026-007',7,'palmad@veryrealcafe.com','2026-02-20',5,538.00),('INV-2026-008',8,'johnsonj@veryrealcafe.com','2026-03-01',5,406.25),('INV-2026-009',1,'rodriguezc@veryrealcafe.com','2026-03-05',5,586.00),('INV-2026-010',2,'palmad@veryrealcafe.com','2026-03-10',5,252.00);
/*!40000 ALTER TABLE `invoice` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `auto_mark_overdue` BEFORE UPDATE ON `invoice` FOR EACH ROW BEGIN
	IF NEW.status_id != 4 AND DATEDIFF(CURDATE(), NEW.invoice_date) > 30
		THEN SET NEW.status_id = 5;
	END IF;
    
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_paid_invoice_deletion` BEFORE DELETE ON `invoice` FOR EACH ROW BEGIN
	DECLARE total_payments_v DECIMAL(10,2);
    
    SELECT COALESCE(SUM(payment_amount), 0) INTO total_payments_v FROM payment
		WHERE invoice_id = OLD.invoice_id;
        
	IF total_payments_v > 0 
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete invoice with existing payments';
	END IF;
    
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `invoice_line_items`
--

DROP TABLE IF EXISTS `invoice_line_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_line_items` (
  `line_item_id` int NOT NULL,
  `invoice_id` varchar(50) NOT NULL,
  `line_item_description` varchar(255) NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`line_item_id`,`invoice_id`),
  KEY `invoice_id` (`invoice_id`),
  CONSTRAINT `invoice_line_items_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_line_items`
--

LOCK TABLES `invoice_line_items` WRITE;
/*!40000 ALTER TABLE `invoice_line_items` DISABLE KEYS */;
INSERT INTO `invoice_line_items` VALUES (1,'INV-2026-001','vanilla syrup',20,12.00,240.00),(1,'INV-2026-009','vanilla syrup',18,12.00,216.00),(2,'INV-2026-001','maple syrup',2,50.00,100.00),(3,'INV-2026-001','lavender syrup',15,12.00,180.00),(3,'INV-2026-009','lavender syrup',10,12.00,120.00),(4,'INV-2026-001','honey',2,50.00,100.00),(4,'INV-2026-009','honey',1,50.00,50.00),(5,'INV-2026-001','chocolate syrup',10,20.00,200.00),(5,'INV-2026-009','chocolate syrup',10,20.00,200.00),(6,'INV-2026-001','simple syrup',20,12.00,240.00),(7,'INV-2026-002','Whole Milk',45,5.00,225.00),(7,'INV-2026-010','Whole Milk',42,5.00,210.00),(8,'INV-2026-002','Lowfat Milk',4,5.00,20.00),(8,'INV-2026-010','Lowfat Milk',3,5.00,15.00),(9,'INV-2026-002','Half & Half',9,3.00,27.00),(9,'INV-2026-010','Half & Half',9,3.00,27.00),(10,'INV-2026-003','Oat Milk Case',20,45.00,900.00),(11,'INV-2026-003','Almond Milk Case',15,45.00,675.00),(12,'INV-2026-004','12oz Hot Cups',2,175.00,350.00),(13,'INV-2026-004','8oz Hot Cups',2,85.00,170.00),(14,'INV-2026-004','16oz Iced Cups',3,175.00,525.00),(15,'INV-2026-004','20oz Iced Cups',2,180.00,360.00),(16,'INV-2026-004','12oz Iced Cups',2,155.00,310.00),(17,'INV-2026-004','Iced Lids',3,60.00,180.00),(18,'INV-2026-004','12oz Hot Lids',2,90.00,180.00),(19,'INV-2026-004','8oz Hot Lids',1,90.00,90.00),(20,'INV-2026-004','Kleenline Multifold Towels',2,65.00,130.00),(21,'INV-2026-004','Molded Fiber 4-Cup Carry Tray Case',1,120.00,120.00),(22,'INV-2026-004','Pastry Bags Case',1,50.00,50.00),(23,'INV-2026-005','Eco-San Case',1,100.00,100.00),(24,'INV-2026-005','Scout Detergent',2,171.00,342.00),(25,'INV-2026-005','Orange Force Cleaner',2,35.00,70.00),(26,'INV-2026-005','Neutral Floor Cleaner',2,28.00,56.00),(27,'INV-2026-005','Glass Cleaner',1,15.00,15.00),(28,'INV-2026-006','Grouphead Replacement',2,850.00,1700.00),(29,'INV-2026-006','Grouphead Gasket Kit',2,100.00,200.00),(30,'INV-2026-007','Matcha Ceremonial Grade',2,77.00,154.00),(31,'INV-2026-007','Earl Grey 5lb',1,128.00,128.00),(32,'INV-2026-007','Chai 5lb',1,128.00,128.00),(33,'INV-2026-007','Hibiscus',1,128.00,128.00),(34,'INV-2026-008','Plain Croissants',12,5.00,60.00),(35,'INV-2026-008','Chocolate Croissants',10,5.00,50.00),(36,'INV-2026-008','Ham and Cheese Croissants',12,6.00,72.00),(37,'INV-2026-008','Apple Turnover',10,4.50,45.00),(38,'INV-2026-008','Spinach and Mushroom Quiche',7,7.50,52.50),(39,'INV-2026-008','Chocolate Chip Cookies',10,4.50,45.00),(40,'INV-2026-008','Ginger Cardamom Cookie',10,4.50,45.00),(41,'INV-2026-008','Blueberry Muffin',7,5.25,36.75);
/*!40000 ALTER TABLE `invoice_line_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_status`
--

DROP TABLE IF EXISTS `invoice_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_status` (
  `status_id` int NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_status`
--

LOCK TABLES `invoice_status` WRITE;
/*!40000 ALTER TABLE `invoice_status` DISABLE KEYS */;
INSERT INTO `invoice_status` VALUES (1,'Received'),(2,'Pending'),(3,'Approved'),(4,'Paid'),(5,'Overdue');
/*!40000 ALTER TABLE `invoice_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL,
  `invoice_id` varchar(50) NOT NULL,
  `employee_email` varchar(100) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_amount` decimal(10,2) NOT NULL,
  `confirmation_number` varchar(100) NOT NULL,
  `notes` text,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `confirmation_number` (`confirmation_number`),
  KEY `invoice_id` (`invoice_id`),
  KEY `employee_email` (`employee_email`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `payment_ibfk_2` FOREIGN KEY (`employee_email`) REFERENCES `employee` (`employee_email`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,'INV-2026-001','saekir@veryrealcafe.com','2026-01-12',1060.00,'CONF-001','Paid in full'),(2,'INV-2026-002','saekir@veryrealcafe.com','2026-01-17',272.00,'CONF-002','Paid in full'),(3,'INV-2026-003','rodriguezc@veryrealcafe.com','2026-01-22',1575.00,'CONF-003','Paid in full'),(4,'INV-2026-004','saekir@veryrealcafe.com','2026-02-05',1200.00,'CONF-004','Partial Payment, remainder pending'),(5,'INV-2026-005','rodriguezc@veryrealcafe.com','2026-02-15',300.00,'CONF-005','Partial Payment, remainder pending');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `auto_mark_paid` AFTER INSERT ON `payment` FOR EACH ROW BEGIN
	DECLARE invoice_total_v DECIMAL(10,2);
    DECLARE total_paid_v DECIMAL(10,2);
    
    SELECT invoice_total INTO invoice_total_v FROM invoice
		WHERE invoice_id = NEW.invoice_id;
        
	SELECT COALESCE(SUM(payment_amount), 0) INTO total_paid_v FROM payment
		WHERE invoice_id = NEW.invoice_id;
        
	IF total_paid_v >= invoice_total_v 
		THEN UPDATE invoice
        SET status_id = 4
        WHERE invoice_id = NEW.invoice_id;
	END IF;
    
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `role_id` int NOT NULL,
  `role_name` varchar(50) NOT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Owner'),(2,'Manager'),(3,'Shift Lead'),(4,'Barista');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor`
--

DROP TABLE IF EXISTS `vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor` (
  `vendor_id` int NOT NULL,
  `vendor_name` varchar(100) NOT NULL,
  `vendor_email` varchar(100) NOT NULL,
  `vendor_address` varchar(100) NOT NULL,
  `city` varchar(50) NOT NULL,
  `state` varchar(50) NOT NULL,
  PRIMARY KEY (`vendor_id`),
  UNIQUE KEY `vendor_email` (`vendor_email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor`
--

LOCK TABLES `vendor` WRITE;
/*!40000 ALTER TABLE `vendor` DISABLE KEYS */;
INSERT INTO `vendor` VALUES (1,'Baldor Specialty Foods','orders@baldor.com','130 Eastern Ave','Chelsea','MA'),(2,'Highland Hill Farms','orders@highlandfarm.com','187 Highland Street','Berlin','MA'),(3,'Shirazi Distributing','orders@shirazi.com','138 Newmarket Square','Boston','MA'),(4,'Brady Plus','orders@bradyplus.com','50 North Street','Canton','MA'),(5,'ECOLAB','orders@ecolab.com','146 Campanelli Parkway','Stoughton','MA'),(6,'Espresso Parts','orders@espressoparts.com','4315 Lacey Blvd SE','Lacey','WA'),(7,'MEM Tea','orders@memtea.com','196 Elm Street','Cambridge','MA'),(8,'A&J King Bakery','orders@ajking.com','48 Central Street','Salem','MA');
/*!40000 ALTER TABLE `vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'cafe_invoice_db'
--
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `mark_overdue_invoices` */;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `mark_overdue_invoices` ON SCHEDULE EVERY 1 DAY STARTS '2026-04-12 23:37:59' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
	UPDATE invoice
    SET status_id = 5
    WHERE status_id != 4
    AND status_id != 5
    AND DATEDIFF(CURDATE(), invoice_date) > 30;
    
END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
/*!50106 DROP EVENT IF EXISTS `reset_gl_budgets` */;;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `reset_gl_budgets` ON SCHEDULE EVERY 1 MONTH STARTS '2026-05-01 00:00:00' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
	UPDATE gl_account
    SET budget_amount = 5000.00
    WHERE is_active = TRUE;
    
END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
/*!50106 DROP EVENT IF EXISTS `send_payment_reminder` */;;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `send_payment_reminder` ON SCHEDULE EVERY 1 WEEK STARTS '2026-04-12 23:37:59' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
	UPDATE invoice
    SET status_id = 2
    WHERE status_id = 3
    AND DATEDIFF(CURDATE(), invoice_date) > 7;
    
END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;

--
-- Dumping routines for database 'cafe_invoice_db'
--
/*!50003 DROP FUNCTION IF EXISTS `get_gl_account_balance` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_gl_account_balance`(
	account_number_p VARCHAR(50)
) RETURNS decimal(10,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
	DECLARE budget_amount_v DECIMAL(10,2);
    DECLARE total_spend_v DECIMAL(10,2);
    DECLARE balance_v DECIMAL(10,2);
    
    IF NOT EXISTS (SELECT 1 FROM gl_account WHERE account_number = account_number_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'GL account not found';
	END IF;
    
    SELECT budget_amount INTO budget_amount_v FROM gl_account
		WHERE account_number = account_number_p;
        
	SELECT COALESCE(SUM(invoice_total), 0) INTO total_spend_v FROM invoice
		JOIN gl_account USING (vendor_id)
        WHERE account_number = account_number_p;
        
	SET balance_v = budget_amount_v - total_spend_v;
    
    RETURN balance_v;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `get_invoice_balance` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_invoice_balance`(
	invoice_id_p VARCHAR(50)
) RETURNS decimal(10,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
	DECLARE invoice_total_v DECIMAL(10,2);
    DECLARE total_paid_v DECIMAL(10,2);
    DECLARE balance_v DECIMAL(10,2);
    
    IF NOT EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice not found';
	END IF;
    
    SELECT invoice_total INTO invoice_total_v FROM invoice 
		WHERE invoice_id = invoice_id_P;
        
	SELECT COALESCE(SUM(payment_amount), 0) INTO total_paid_v FROM payment 
		WHERE invoice_id = invoice_id_p;
        
	SET balance_v = invoice_total_v - total_paid_v;
    
	RETURN balance_v;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `get_monthly_spend` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_monthly_spend`(
	month_p INT,
    year_p INT
) RETURNS decimal(10,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
	DECLARE total_spend_v DECIMAL(10,2);
    
    IF month_p < 1 OR month_p > 12
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid month, must be between 1 and 12';
	END IF;
    
    IF year_p < 2000 OR year_p > 2100 
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid year';
	END IF;
    
    SELECT COALESCE(SUM(invoice_total), 0) INTO total_spend_v FROM invoice
		WHERE MONTH(invoice_date) = month_p AND YEAR(invoice_date) = year_p;
        
	RETURN total_spend_v;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `get_vendor_total_spend` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_vendor_total_spend`(
	vendor_id_p INT
) RETURNS decimal(10,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
		DECLARE total_spend_v DECIMAL(10,2);
        
        IF NOT EXISTS (SELECT 1 FROM vendor WHERE vendor_id = vendor_id_p) 
			THEN SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'Vendor not found';
		END IF;
        
        SELECT COALESCE(SUM(invoice_total), 0) INTO total_spend_v FROM invoice
			WHERE vendor_id = vendor_id_p;
            
		RETURN total_spend_v;
        
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `is_invoice_overdue` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `is_invoice_overdue`(
	invoice_id_p VARCHAR(50)
) RETURNS varchar(10) CHARSET utf8mb4
    READS SQL DATA
    DETERMINISTIC
BEGIN
	DECLARE invoice_date_v DATE;
    DECLARE status_id_v INT;
    
    IF NOT EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice not found';
	END IF;
    
    SELECT invoice_date, status_id INTO invoice_date_v, status_id_v FROM invoice
		WHERE invoice_id = invoice_id_p;
        
	IF status_id_v = 4
		THEN RETURN 'NO';
	END IF;
    
    IF DATEDIFF(CURDATE(), invoice_date_v) > 30
		THEN RETURN 'YES';
	END IF;
    
    RETURN 'NO';
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `add_payment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `add_payment`(
	employee_email_p VARCHAR(100),
    invoice_id_p VARCHAR(50),
    payment_date_p DATE,
    payment_amount_p DECIMAL(10,2),
    payment_id_p INT,
    confirmation_number_p VARCHAR(100),
    notes_p TEXT
)
BEGIN
	DECLARE role_id_v INT;
   
   	IF NOT EXISTS (SELECT 1 FROM employee WHERE employee_email = employee_email_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee not found';
	END IF;
    
	SELECT role_id INTO role_id_v FROM employee
		WHERE employee_email = employee_email_p;
    
	IF role_id_v > 2 
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Permission denied: Manager or Owner requried';
	END IF;
    
	IF NOT EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice not found';
	END IF;   
    
    IF EXISTS (SELECT 1 FROM payment WHERE confirmation_number = confirmation_number_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Confirmation number already exists';
	END IF;
    
    INSERT INTO payment (payment_id, invoice_id, employee_email, payment_date, payment_amount, confirmation_number, notes)
		VALUES (payment_id_p, invoice_id_p, employee_email_p, payment_date_p, payment_amount_p, confirmation_number_p, notes_p);
	
    SELECT 'Payment successfully added' AS message;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `delete_invoice` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_invoice`(
	employee_email_p VARCHAR(100),
    invoice_id_p VARCHAR(50) 
)
BEGIN
	DECLARE role_id_v INT;
    
    IF NOT EXISTS (SELECT 1 FROM employee WHERE employee_email = employee_email_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee not found';
	END IF;
   
   SELECT role_id INTO role_id_v FROM employee
		WHERE employee_email = employee_email_p;
   
   IF role_id_v > 1
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Permission denied: Owner only';
   END IF;
   
   IF NOT EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice not found';
	END IF;
    
    DELETE FROM invoice WHERE invoice_id = invoice_id_p;
    
    SELECT 'Invoice successfully deleted' AS message;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `receive_invoice` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `receive_invoice`(
	employee_email_P VARCHAR(100),
    invoice_id_p VARCHAR(50),
    vendor_id_p INT,
    invoice_date_p DATE,
    invoice_total_p DECIMAL(10,2)
)
BEGIN
	DECLARE role_id_v INT;
    
    IF NOT EXISTS (SELECT 1 FROM employee WHERE employee_email = employee_email_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee not found';
	END IF;
    
    SELECT role_id INTO role_id_v FROM employee
		WHERE employee_email = employee_email_p;
        
	IF NOT EXISTS (SELECT 1 FROM vendor WHERE vendor_id = vendor_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Vendor not found';
	END IF;
    
    IF EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAl SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice already exists';
	END IF;
    
    INSERT INTO invoice (invoice_id, vendor_id, employee_email, invoice_date, status_id, invoice_total)
    VALUES (invoice_id_p, vendor_id_p, employee_email_p, invoice_date_p, 1, invoice_total_p);
    
    SELECT 'Invoice successfully received' AS message;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_invoice` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_invoice`(
	employee_email_p VARCHAR(100),
    invoice_id_p VARCHAR(50),
    vendor_id_p INT,
    invoice_date_p DATE,
    status_id_p INT,
    invoice_total_p DECIMAL(10,2)
)
BEGIN
	DECLARE role_id_v INT;
    
    IF NOT EXISTS (SELECT 1 FROM employee 
		WHERE employee_email = employee_email_p)
		THEN SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Employee not found';
	END IF;
    
    SELECT role_id INTO role_id_v FROM employee 
		WHERE employee_email = employee_email_p;
        
	IF role_id_v > 2
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Permission denied: Manager or above required';
	END IF;
    
	IF NOT EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice not found';
	END IF;
    
	IF NOT EXISTS (SELECT 1 FROM invoice_status WHERE status_id = status_id_p)
        THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Status not found';
    END IF;
    
    UPDATE invoice SET vendor_id = vendor_id_p,
		invoice_date = invoice_date_p,
        status_id = status_id_p,
        invoice_total = invoice_total_p
	WHERE invoice_id = invoice_id_p;
    
    SELECT 'Invoice successfully updated' AS message;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_invoice_status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_invoice_status`(
	employee_email_p VARCHAR(100),
    invoice_id_p VARCHAR(50),
    status_id_p INT
)
BEGIN
	DECLARE role_id_v INT;
    
	IF NOT EXISTS (SELECT 1 FROM employee WHERE employee_email = employee_email_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee not found';
	END IF;
    
    SELECT role_id INTO role_id_v FROM employee 
		WHERE employee_email = employee_email_p; 
        
	IF role_id_v > 2
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Permission denied: Manager or Owner required';
	END IF;
    
	IF NOT EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice not found';
	END IF;
    
	IF NOT EXISTS (SELECT 1 FROM invoice_status WHERE status_id = status_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Status not found';
	END IF;
    
    UPDATE invoice SET status_id = status_id_p
		WHERE invoice_id = invoice_id_p;
        
	SELECT 'Invoice updated successfully' AS message;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `view_invoice` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `view_invoice`(
	employee_email_p VARCHAR(100),
    invoice_id_p VARCHAR(50)
)
BEGIN
	DECLARE role_id_v INT;
    
    IF NOT EXISTS (SELECT 1 FROM employee WHERE employee_email = employee_email_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee not found';
	END IF;
    
    SELECT role_id INTO role_id_v FROM employee 
		WHERE employee_email = employee_email_p;
        
    -- Check authorization for this task    
	IF role_id_v > 3
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Permission denied: Shift lead or higher required';
	END IF;
    
    IF NOT EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice not found';
	END IF;
    
    SELECT invoice_id, invoice_date, vendor_name, employee_name AS received_by, status, invoice_total FROM invoice
		JOIN vendor USING (vendor_id)
        JOIN employee USING (employee_email)
        JOIN invoice_status USING (status_id)
        WHERE invoice_id = invoice_id_p;
        
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `view_payment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `view_payment`(
	employee_email_p VARCHAR(100),
    invoice_id_p VARCHAR(50)
)
BEGIN
	DECLARE role_id_v INT;
    
	IF NOT EXISTS (SELECT 1 FROM employee WHERE employee_email = employee_email_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee not found';
	END IF;
    
    SELECT role_id INTO role_id_v FROM employee
		WHERE employee_email = employee_email_p;
        
	IF role_id_v > 2 
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Permission denied: Manager or Owner requried';
	END IF;
    
    	IF NOT EXISTS (SELECT 1 FROM invoice WHERE invoice_id = invoice_id_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invoice not found';
	END IF;
    
    SELECT payment_id, i.invoice_id, vendor_name, payment_date, payment_amount,
		confirmation_number, notes, e.employee_name AS processed_by FROM payment p
        JOIN invoice i USING (invoice_id)
        JOIN vendor v USING (vendor_id)
        JOIN employee e ON p.employee_email = e.employee_email
        WHERE i.invoice_id = invoice_id_p;
        
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `view_vendor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `view_vendor`(
	employee_email_p VARCHAR(100),
    vendor_id_p INT
)
BEGIN
	DECLARE role_id_v INT;
    
    IF NOT EXISTS (SELECT 1 FROM employee WHERE employee_email = employee_email_p)
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee not found';
	END IF;
    
    SELECT role_id INTO role_id_v FROM employee
		WHERE employee_email = employee_email_p;
        
	IF role_id_v > 2
		THEN SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Permission denied: Manager or Owner required';
	END IF;
    
   IF NOT EXISTS (SELECT 1 FROM vendor WHERE vendor_id = vendor_id_p)
		THEN SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Vendor not found';
	END IF;
    
    SELECT vendor_id, vendor_name, vendor_email, vendor_address, city, state, 
		account_number, budget_amount, IF(is_active, 'TRUE', 'FALSE') AS is_active FROM vendor
        JOIN gl_account USING (vendor_id)
        WHERE vendor_id = vendor_id_p;
        
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-12 23:53:11
