-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: cinemax_db
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id` varchar(36) NOT NULL,
  `booking_id` varchar(20) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `theater_id` varchar(36) NOT NULL,
  `seats` json NOT NULL,
  `food_items` json DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `show_date` date DEFAULT NULL,
  `show_time` time DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `booking_id` (`booking_id`),
  KEY `user_id` (`user_id`),
  KEY `movie_id` (`movie_id`),
  KEY `theater_id` (`theater_id`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`theater_id`) REFERENCES `theaters` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES ('14043b48-2f2a-4836-94d6-441a0cfb1634','2D682E6D','admin_demo','movie4','theater1','[\"F18\"]',NULL,200.00,'card','2025-07-14 18:49:16','2025-07-17','17:00:00'),('4f8d8605-4aff-4110-8126-850d7a7a9d33','C3D63ABE','admin_demo','movie5','theater2','[\"D14\"]',NULL,200.00,'card','2025-07-15 07:00:46','2025-07-17','13:30:00'),('95c355d2-f655-46b9-a25a-08578f313c5c','F53687BB','884746c8-44fc-4166-be97-1f536e29e951','movie3','theater1','[\"A2\", \"A3\"]',NULL,300.00,'upi','2025-07-15 07:17:51','2025-07-15','13:30:00');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `food_items`
--

DROP TABLE IF EXISTS `food_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_items` (
  `id` varchar(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text,
  `available` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food_items`
--

LOCK TABLES `food_items` WRITE;
/*!40000 ALTER TABLE `food_items` DISABLE KEYS */;
INSERT INTO `food_items` VALUES ('food1','Popcorn Large','Snacks',8.50,'Freshly popped buttery popcorn',1,'2025-07-14 14:27:29'),('food2','Coca Cola','Beverages',4.50,'Ice cold soft drink',1,'2025-07-14 14:27:29'),('food3','Nachos with Cheese','Snacks',7.00,'Crispy nachos with melted cheese',1,'2025-07-14 14:27:29'),('food4','Hot Dog','Food',6.50,'All-beef hot dog with condiments',1,'2025-07-14 14:27:29'),('food5','Candy Mix','Snacks',5.00,'Assorted movie theater candy',1,'2025-07-14 14:27:29');
/*!40000 ALTER TABLE `food_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movies`
--

DROP TABLE IF EXISTS `movies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movies` (
  `id` varchar(36) NOT NULL,
  `title` varchar(200) NOT NULL,
  `genre` varchar(50) NOT NULL,
  `duration` int NOT NULL,
  `rating` varchar(10) NOT NULL,
  `description` text,
  `release_date` date NOT NULL,
  `poster_url` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movies`
--

LOCK TABLES `movies` WRITE;
/*!40000 ALTER TABLE `movies` DISABLE KEYS */;
INSERT INTO `movies` VALUES ('movie1','The Dark Knight','Action',152,'PG-13','A superhero thriller featuring Batman','2008-07-18','https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_.jpg','2025-07-14 14:27:12'),('movie2','Inception','Sci-Fi',148,'PG-13','A mind-bending thriller about dreams within dreams','2010-07-16','https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_.jpg','2025-07-14 14:27:12'),('movie3','Avengers: Endgame','Action',181,'PG-13','The epic conclusion to the Infinity Saga','2019-04-26','https://m.media-amazon.com/images/M/MV5BMTc5MDE2ODcwNV5BMl5BanBnXkFtZTgwMzI2NzQ2NzM@._V1_.jpg','2025-07-14 14:27:12'),('movie4','Parasite','Thriller',132,'R','A dark comedy thriller about class struggle','2019-10-11','https://m.media-amazon.com/images/M/MV5BYWZjMjk3ZTItODQ2ZC00NTY5LWE0ZDYtZTI3MjcwN2Q5NTVkXkEyXkFqcGdeQXVyODk4OTc3MTY@._V1_.jpg','2025-07-14 14:27:12'),('movie5','Spider-Man: No Way Home','Action',148,'PG-13','Spider-Man faces villains from across the multiverse','2021-12-17','https://m.media-amazon.com/images/M/MV5BZWMyYzFjYTYtNTRjYi00OGExLWE2YzgtOGRmYjAxZTU3NzBiXkEyXkFqcGdeQXVyMzQ0MzA0NTM@._V1_.jpg','2025-07-14 14:27:12');
/*!40000 ALTER TABLE `movies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `theaters`
--

DROP TABLE IF EXISTS `theaters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `theaters` (
  `id` varchar(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `location` varchar(200) NOT NULL,
  `facilities` json DEFAULT NULL,
  `total_seats` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `theaters`
--

LOCK TABLES `theaters` WRITE;
/*!40000 ALTER TABLE `theaters` DISABLE KEYS */;
INSERT INTO `theaters` VALUES ('adbdb7c9-ad97-479f-8179-14b57f930bf3','cajc','begur','[\"AC\", \"Parking\", \"Food Court\"]',100,'2025-07-15 07:04:05'),('theater1','Grand Cinema','Downtown Mall','[\"IMAX\", \"Dolby Atmos\", \"Recliner Seats\"]',100,'2025-07-14 14:27:03'),('theater2','Multiplex Central','City Center','[\"3D\", \"Premium Sound\", \"Air Conditioning\"]',150,'2025-07-14 14:27:03'),('theater3','Royal Theater','Uptown Plaza','[\"IMAX\", \"VIP Lounge\", \"Parking\"]',120,'2025-07-14 14:27:03');
/*!40000 ALTER TABLE `theaters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` varchar(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_admin` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('143525ab-60c9-11f0-8a2d-107d1a150fec','Demo User','user@demo.com','+2222222222','5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8',0,'2025-07-14 15:41:58'),('5a065e06-257f-4d47-b0b2-da8742ee6f99','mohak','mohak','96742','5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8',0,'2025-07-15 07:12:17'),('884746c8-44fc-4166-be97-1f536e29e951','joe','joe','123456789','5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8',0,'2025-07-15 07:13:56'),('admin_demo','Demo Admin','admin@demo.com','+1111111111','5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8',1,'2025-07-14 15:41:58'),('admin1','Admin User','admin@cinemax.com','+1234567890','SHA256_HASH_OF_admin123',1,'2025-07-14 14:27:40'),('e4905e46-0807-4371-9caa-ecb55c162d2b','Neil','mystontop7@gmail.com','8792351382','5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8',0,'2025-07-14 15:33:13');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'cinemax_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-15 12:03:15
