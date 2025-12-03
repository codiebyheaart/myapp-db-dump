/*
SQLyog Community v13.2.1 (64 bit)
MySQL - 8.0.44 : Database - nft
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`nft` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `nft`;

/*Table structure for table `memberships` */

DROP TABLE IF EXISTS `memberships`;

CREATE TABLE `memberships` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tier_name` varchar(50) DEFAULT NULL,
  `benefits` text,
  `cost_tokens` bigint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `memberships` */

insert  into `memberships`(`id`,`tier_name`,`benefits`,`cost_tokens`) values 
(1,'Voyager','Curious observer',0),
(2,'Aether','Initiated member',100),
(3,'Nova','Rising influencer',500),
(4,'Luminar','Recognized elite',1000),
(5,'Valiant','Power user with prestige',2000),
(6,'Echelon','Legacy + governance',5000);

/*Table structure for table `nfts` */

DROP TABLE IF EXISTS `nfts`;

CREATE TABLE `nfts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint DEFAULT NULL,
  `nft_name` varchar(255) DEFAULT NULL,
  `nft_metadata` text,
  `nft_value` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `nfts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `nfts` */

insert  into `nfts`(`id`,`user_id`,`nft_name`,`nft_metadata`,`nft_value`,`created_at`) values 
(1,1,'Nova Membership NFT','{\"tier\":\"Nova\"}',500.00,'2025-12-03 11:33:09'),
(2,2,'Luminar Membership NFT','{\"tier\":\"Luminar\"}',2000.00,'2025-12-03 11:33:09');

/*Table structure for table `partners` */

DROP TABLE IF EXISTS `partners`;

CREATE TABLE `partners` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` text,
  `offer_details` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `partners` */

insert  into `partners`(`id`,`name`,`category`,`description`,`offer_details`) values 
(1,'Cafe Infinity','Restaurant','Trendy cafe with NFT perks','Exclusive VIP lounge for NFT holders'),
(2,'Galaxy Store','Retail','Merch store for NFT members','10% discount for Nova tier and above');

/*Table structure for table `rewards` */

DROP TABLE IF EXISTS `rewards`;

CREATE TABLE `rewards` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `cost_tokens` bigint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `rewards` */

insert  into `rewards`(`id`,`title`,`description`,`cost_tokens`) values 
(1,'Free Coffee Voucher','Redeemable at partner cafes',50),
(2,'VIP Event Access','Special NFT launch event',200);

/*Table structure for table `token_transactions` */

DROP TABLE IF EXISTS `token_transactions`;

CREATE TABLE `token_transactions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint DEFAULT NULL,
  `type` enum('earn','spend') DEFAULT NULL,
  `amount` bigint DEFAULT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `token_transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `token_transactions` */

insert  into `token_transactions`(`id`,`user_id`,`type`,`amount`,`description`,`created_at`) values 
(1,1,'earn',500,'Reward for attending event','2025-12-03 11:34:37'),
(2,1,'spend',50,'Redeemed Free Coffee Voucher','2025-12-03 11:34:37'),
(3,2,'earn',1000,'Partner store purchase','2025-12-03 11:34:37'),
(4,2,'spend',200,'VIP Event Access','2025-12-03 11:34:37');

/*Table structure for table `tokens` */

DROP TABLE IF EXISTS `tokens`;

CREATE TABLE `tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint DEFAULT NULL,
  `token_balance` bigint DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `tokens` */

insert  into `tokens`(`id`,`user_id`,`token_balance`) values 
(1,1,1500),
(2,2,3500);

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `bio` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `date_of_birth` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `facebook_link` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `instagram_link` varchar(255) DEFAULT NULL,
  `linkedin_link` varchar(255) DEFAULT NULL,
  `mobile_number` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `profile_picture_url` varchar(255) DEFAULT NULL,
  `twitter_link` varchar(255) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `website_link` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `user` */

/*Table structure for table `users` */

DROP TABLE IF EXISTS `users`;

CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `mobile_number` varchar(20) DEFAULT NULL,
  `profile_picture_url` varchar(500) DEFAULT NULL,
  `bio` text,
  `facebook_link` varchar(255) DEFAULT NULL,
  `twitter_link` varchar(255) DEFAULT NULL,
  `linkedin_link` varchar(255) DEFAULT NULL,
  `instagram_link` varchar(255) DEFAULT NULL,
  `website_link` varchar(255) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `users` */

insert  into `users`(`id`,`username`,`email`,`password_hash`,`full_name`,`mobile_number`,`profile_picture_url`,`bio`,`facebook_link`,`twitter_link`,`linkedin_link`,`instagram_link`,`website_link`,`date_of_birth`,`gender`,`created_at`,`updated_at`,`password`) values 
(1,'john_doe','john@example.com','1234','John Doe','+91-90','https://example.com/john.jpg','Tech enthusiast and NFT collector.','https://facebook.com/john','https://twitter.com/john','https://linkedin.com/in/john','https://instagram.com/john','https://johndoe.dev','1990-05-12','Male','2025-12-03 11:32:40','2025-12-03 11:38:51',NULL),
(2,'jane_smith','jane@example.com','12345','Jane Smith','+91-980','https://example.com/jane.jpg','Artist and blockchain developer.','https://facebook.com/jane','https://twitter.com/jane','https://linkedin.com/in/jane','https://instagram.com/jane','https://janesmith.dev','1992-08-25','Female','2025-12-03 11:32:40','2025-12-03 11:39:02',NULL);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
