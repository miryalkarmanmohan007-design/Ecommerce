-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: dummy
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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_userpassword` varbinary(255) NOT NULL,
  `admin_useraddress` tinytext NOT NULL,
  `admin_profile_image` varchar(20) DEFAULT NULL,
  `admin_phone_no` varchar(12) DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary 'D\"ò∞\„\È\Ò∫˚\»[vf©\Ó','mohan','miryalkarmanmohan007@gmail.com',_binary '$2b$12$65I8NaL7GBran69Bwy0OKu3J2z.bOrqms/yNs9W4BQ5ytST77IyCW','ABC Colony vijayawada',NULL,NULL,NULL,NULL,'active'),(_binary 'M\…OÅ\„ \Ò∫˚\»[vf©\Ó','mohan','manmohan007@gmail.com',_binary '$2b$12$mARJgvHSa939rDBzsRnX6.BaIhW5xipvRzvOYvNXI3DAqCnIUpOna','ABC Colony vijayawada',NULL,NULL,'Y5oW8w','2026-11-18 13:20:01','inactive'),(_binary '±7!∂\‰Æ\Ò∫˚\»[vf©\Ó','Manmohan','shaikalimurtuza123@gmail.com',_binary '$2b$12$OG0ZfOedG1733RNnwx5Gl.eB1jcIVkRYXjJNB27q/Kvw86juU9hTC','kothagudem',NULL,NULL,'A6vT9u','2026-11-20 13:22:50','inactive');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) NOT NULL,
  `item_description` longtext,
  `item_about` longtext,
  `item_price` decimal(20,4) NOT NULL,
  `item_stock` int unsigned DEFAULT '1',
  `item_imagename` varchar(20) NOT NULL,
  `item_category` enum('home_appliences','fashion','toys','Electronis','sports') DEFAULT NULL,
  `added_by` binary(16) NOT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_imagename` (`item_imagename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary 'Prv\Á\œ\Ò∫˚\»[vf©\Ó','bat','it is a product which is used to play cricket','ss bat',20000.0000,10,'A4zF5z.jpg','sports',_binary 'D\"ò∞\„\È\Ò∫˚\»[vf©\Ó'),(_binary 'YÇé<\Á\Œ\Ò∫˚\»[vf©\Ó','stove','three burner stove','helps in cooking the food',5000.0000,5,'U2bD7g.jpg','home_appliences',_binary 'D\"ò∞\„\È\Ò∫˚\»[vf©\Ó'),(_binary 'gãÆÑ\Á\Ò∫˚\»[vf©\Ó','car','four vehicle','rollsroyce',200.0000,5,'H7kC7n.jpeg','toys',_binary 'D\"ò∞\„\È\Ò∫˚\»[vf©\Ó'),(_binary 'ó\\\\Á\Œ\Ò∫˚\»[vf©\Ó','t-shirt','clothes','brand new  t-shirt',1000.0000,5,'L2sM1b.jpg','fashion',_binary 'D\"ò∞\„\È\Ò∫˚\»[vf©\Ó');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_details_id` int NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `itemname` longtext,
  `itemprice` decimal(10,2) DEFAULT NULL,
  `itemquantity` int DEFAULT NULL,
  `total` decimal(10,0) DEFAULT NULL,
  `itemcategory` enum('home_appliences','fashion','toys','Electronics','sports') DEFAULT NULL,
  `itemimage` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_details_id`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,_binary 'Prv\Á\œ\Ò∫˚\»[vf©\Ó','bat',20000.00,1,20000,'sports','A4zF5z.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(255) DEFAULT NULL,
  `razorpay_paymentid` varchar(255) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `delivery` int DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `sub_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(10) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_U6I50kH32dtkjo','pay_U6I8nhF7RkST53',21040.0000,40,1000.00,_binary 'd\œ\‘~\È_\Ò∫˚\»[vf©\Ó',20000.0000,'paid','2026-11-30 12:12:29');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `useraddress` varchar(70) NOT NULL,
  `userphone` varchar(20) DEFAULT NULL,
  `userpassword` varbinary(255) NOT NULL,
  `usergender` enum('Male','Female','others') DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('inactive','active') DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `userphone` (`userphone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 'd\œ\‘~\È_\Ò∫˚\»[vf©\Ó','Manmohan','miryalkarmanmohan007@gmail.com','kothagudem','9666234448',_binary '$2b$12$janLkdRvEgErIWxwH0ojwO8ig51Uz3n2xoYEzlC/6DKBbBD0eO.By','Male',NULL,NULL,'active');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 13:15:13
