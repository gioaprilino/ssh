/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.6.24-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: db_ecommerce
-- ------------------------------------------------------
-- Server version	10.6.24-MariaDB-ubu2204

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
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (11,3,1,1,'2026-01-14 03:16:18');
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` double NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,1,4800000),(2,2,1,1,4800000),(3,3,2,1,200000),(4,4,1,1,4800000),(5,5,2,1,200000),(6,6,2,1,200000),(7,7,2,2,200000),(8,7,1,1,4800000),(9,8,1,1,4800000),(10,8,19,1,10000);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `order_id` varchar(50) NOT NULL,
  `total_amount` double NOT NULL,
  `status` enum('pending','paid','expired','failed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'ORDER-1768324168-1-a9f8ea',4800000,'pending','2026-01-13 17:09:29'),(2,2,'ORDER-1768329189-2-9837f6',4800000,'pending','2026-01-13 18:33:10'),(3,2,'ORDER-1768329898-2-eb93f4',200000,'pending','2026-01-13 18:44:59'),(4,2,'ORDER-1768330436-2-021a9d',4800000,'pending','2026-01-13 18:53:57'),(5,2,'ORDER-1768330453-2-e41f43',200000,'pending','2026-01-13 18:54:13'),(6,2,'ORDER-1768332861-2-eaa06f',200000,'pending','2026-01-13 19:34:22'),(7,2,'ORDER-1768357601-2-48d5b7',5200000,'pending','2026-01-14 02:26:42'),(8,3,'ORDER-1768358839-3-e7bca4',4810000,'pending','2026-01-14 02:47:20');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `xendit_invoice_id` varchar(100) NOT NULL,
  `invoice_url` varchar(255) NOT NULL,
  `status` varchar(50) DEFAULT 'PENDING',
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'69667c48e21c8433f094ce1b','https://checkout-staging.xendit.co/web/69667c48e21c8433f094ce1b','PENDING',NULL,'2026-01-13 17:09:29'),(2,2,'69668fe5e21c8433f094f86b','https://checkout-staging.xendit.co/web/69668fe5e21c8433f094f86b','PENDING',NULL,'2026-01-13 18:33:10'),(3,3,'696692abe21c8433f094fd5b','https://checkout-staging.xendit.co/web/696692abe21c8433f094fd5b','PENDING',NULL,'2026-01-13 18:44:59'),(4,4,'696694c5e21c8433f095013e','https://checkout-staging.xendit.co/web/696694c5e21c8433f095013e','PENDING',NULL,'2026-01-13 18:53:57'),(5,5,'696694d5e21c8433f095016b','https://checkout-staging.xendit.co/web/696694d5e21c8433f095016b','PENDING',NULL,'2026-01-13 18:54:13'),(6,6,'69669e3de21c8433f0951350','https://checkout-staging.xendit.co/web/69669e3de21c8433f0951350','PENDING',NULL,'2026-01-13 19:34:22'),(7,7,'6966fee1e21c8433f095e0ea','https://checkout-staging.xendit.co/web/6966fee1e21c8433f095e0ea','PENDING',NULL,'2026-01-14 02:26:42'),(8,8,'696703b75f8a003a73c38cda','https://checkout-staging.xendit.co/web/696703b75f8a003a73c38cda','PENDING',NULL,'2026-01-14 02:47:20');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_items`
--

DROP TABLE IF EXISTS `product_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(40) NOT NULL,
  `price` double NOT NULL,
  `promo` double NOT NULL,
  `description` varchar(150) NOT NULL,
  `images` varchar(255) NOT NULL,
  `stock` int(11) NOT NULL,
  `vendors` varchar(30) NOT NULL,
  `category` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_items`
--

LOCK TABLES `product_items` WRITE;
/*!40000 ALTER TABLE `product_items` DISABLE KEYS */;
INSERT INTO `product_items` VALUES (1,'POCO X7 Pro 5G',5000000,4800000,'Prosesor : Dimensity 8400-Ultra\r\nPenyimpanan & RAM : 12 GB+512 GB\r\nLPDDR5X + UFS 4.0\r\nLayar : 2712 x 1220 (Resolusi 1,5 K)\r\n','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAYgUs1vYlMEhQZ1lKRO1se_n8JeGivMjkqg&s',5,'Xiaomi Indonesia','Elektronik'),(2,'Smart TV 32 Inch Android TV LED Android ',649000,200000,'Ukuran layar: 32/43\r\nResolution : 4K\r\nDisplay Scale : 16:9\r\nBacklight : DLED direct Type\r\nContrast Ratio : 3000:1\r\nResponse Time : 1ms\r\nSmart TV: Buil','https://down-id.img.susercontent.com/file/id-11134207-7rbk7-m9o3kmxut0j121.webp',15,'Ruby Tech Center','Elektronik'),(3,'YONG MA | MAGIC COM SMC 0013',800000,800000,'SMC 0013 Rice Cooker Manual dengan kapasitas 2 liter dengan design elegan. YONG MA SMC 0013 memiliki keunggulan inner pot lebih tebal.','https://down-id.img.susercontent.com/file/id-11134207-7r98t-lx9ggut5ogm638.webp',100,'YONG MA Official Shop','Elektronik'),(4,'KUCUU Catokan Rambut catokan curly catok',122000,20000,'Tegangan: 220V\r\nPenggunaan: basah dan kering\r\nSuhu: 170-230 °C\r\nDaya: 30W\r\nKabel listrik: 180CM\r\nTingkat pemanasan: dalam 10 detik\r\nFitur: Perawatan r','https://down-id.img.susercontent.com/file/id-11134207-7ra0u-mcuv0p1o9gyg23.webp',200,'Kucuu Official Store','Elektronik'),(5,'AE 3 IN 1 Vacuum Cleaner Portable Mobil ',200000,40000,'Kekuatan produk: 60W\r\nDaya hisap: 25000PA\r\nTegangan: 7.4V\r\nBaterai: 8000mAh\r\nCatu daya: kabel pengisi daya USB\r\nWaktu pengisian daya: 1-2 jam\r\nBerat b','https://down-id.img.susercontent.com/file/id-11134207-8224q-mhbbkr19gvf31a.webp',90,'AE Homelife Official Store','Elektronik'),(6,'Kipas Angin Tornado Besi 12 inch 3in1 2i',90000,5000,'Baling\" Besi ukuran 18 in (45cm)\r\nBisa dipasang di dinding\r\nBisa di Meja\r\nBisa Berdiri (khusus 3in1) \r\nKetinggian bisa diatur (Khusus 3in1) (Tinggi ti','https://down-id.img.susercontent.com/file/id-11134207-8224x-mhblannkcc25ab.webp',1000,'Greywhite.Living','Elektronik'),(7,'AUZY Cetak Kartun Boy | Kaos Cowok Distr',60000,5000,'Kaos berkualitas tinggi\r\n- 100% Cotton Combed 20s\r\n- Unisex ( Untuk Cowok & Cewek)\r\n- Oversize Fit \r\nWarna tidak mudah pudar\r\nTidak mudah pudar atau k','https://down-id.img.susercontent.com/file/id-11134207-81ztf-me6uli9u721164.webp',300,'Auzy Official Store','Baju Pria'),(8,'Proud Eagle Pria Lengan Panjang',88000,8000,'Lengan Panjang: Memadukan kenyamanan dan gaya.\r\nSaku Bergaya: Memadukan kepraktisan dan estetika.\r\nNyaman untuk Dipakai Sehari-hari\r\n\r\n','https://down-id.img.susercontent.com/file/id-11134207-8224x-mhk442hl13b717@resize_w450_nl.webp',702,'Proud Eagle Official Store','Baju Pria'),(9,'AUZY DEEP Gaya Punk kaos pria wanita T-s',59000,4500,'Kaos berkualitas tinggi\r\n100% Cotton Combed 20s\r\nUnisex ( Untuk Cowok & Cewek)\r\nOversize Fit \r\nWarna tidak mudah pudar\r\nTidak mudah pudar atau kusut\r\n','https://down-id.img.susercontent.com/file/id-11134207-7ra0s-mb7k4nqo5elg0f.webp',350,'Auzy Official Store','Baju Pria'),(10,'BAJU GOBLIN PRIA TERBARU / BAJU PRIA TRE',36000,6000,'Baju pria GOBLIN  terbaru lengan panjang\r\nBahan Matt Babyterry\r\nMotif sablon premium good quality','https://down-id.img.susercontent.com/file/sg-11134201-22120-udvnop6q85kvf7@resize_w900_nl.webp',999,'Fshionku.id','Baju Pria'),(11,'AUZY Gaya jalanan trendi Cahaya dan baya',50000,5000,'Kaos berkualitas tinggi\r\n100% Cotton Combed 20s\r\nUnisex ( Untuk Cowok & Cewek)\r\nOversize Fit \r\nWarna tidak mudah pudar\r\nTidak mudah pudar atau kusut\r\n','https://down-id.img.susercontent.com/file/id-11134207-8224q-mfuwdodxwjkc67.webp',1000,'Auzy Official Store','Baju Pria'),(12,'AUZY Gaya retro The Beatles kaos pria wa',70000,7000,'Kaos berkualitas tinggi\r\n100% Cotton Combed 20s\r\nUnisex ( Untuk Cowok & Cewek)\r\nOversize Fit \r\nWarna tidak mudah pudar\r\nTidak mudah pudar atau kusut\r\n','https://down-id.img.susercontent.com/file/id-11134207-8224w-mfusmnrr3yfg46.webp',709,'Auzy Official Store','Baju Pria'),(13,'YURUMA  Atasan Korea Kemeja Blouse Kordu',117000,10000,'Jenis lengan: konvensional\r\nPanjang lengan: lengan panjang\r\nKetebalan: konvensional\r\nPanjang: Reguler\r\nJenis versi pakaian: longgar','https://down-id.img.susercontent.com/file/3038ba518f27d64391f2e35bbe5d174d@resize_w900_nl.webp',501,'Yuruma Official Shop','Baju Wanita'),(14,'Susana ID KOREAN BLOUSE TOP RUFFLE T051',105000,5000,'Size M\r\nLingkar Dada : 102\r\nLebar Bahu : 36\r\nPanjang Lengan : 60\r\nPanjang Baju : 65\r\n\r\nSize L \r\nLingkar Dada : 106\r\nLebar Bahu : 36\r\nPanjang Lengan : ','https://down-id.img.susercontent.com/file/sg-11134201-7rbk0-lkqlzpw1dfn538.webp',5000,'Susana ID Official Store','Baju Wanita'),(15,'ORECCA - Ghea Top Tangan Pendek',125000,15000,'regular:\r\nLD 92cm\r\nPanjang 59\r\n\r\nJumbo:\r\nLD 110cm\r\nPanjang 65cm\r\n\r\nbahan semi wool','https://down-id.img.susercontent.com/file/id-11134207-82250-mi5g8eg2c5c6bf.webp',1231,'Orecca Official Store','Baju Wanita'),(16,'RIOD AOER Kemeja lengan panjang bergaris',73000,3000,'Dukungan Cod, Dukungan Kartu Kredit.\r\nPengiriman Jakarta, Anda Akan Menrima Pesanan dan Dalam 1-3 Hari\r\nMendukung Pertukaran Tujuh Hari\r\n\r\nika anda ti','https://down-id.img.susercontent.com/file/id-11134207-7ra0p-mdo1h1jkutzsa1.webp',333,'RIOD AOER Official Store','Baju Wanita'),(17,'2TOYOUNG Kemeja tabir surya kotak-kotak ',94000,2000,'Dukungan Cod, Dukungan Kartu Kredit.\r\nPengiriman Jakarta, Anda Akan Menrima Pesanan dan Dalam 1-3 Hari\r\nMendukung Pertukaran Tujuh Hari\r\n\r\nika anda ti','https://down-id.img.susercontent.com/file/id-11134207-7ra0m-mcd83u58qxxha4.webp',756,'2TOYOUNG Official Store','Baju Wanita'),(18,'MALOVA Adelin Kemeja Batwing Wanita Leng',110000,5000,'Material : Premium Linen\r\nBahan 100% katun yang halus dan bertekstur lembut\r\nSiluet boxy santai and relaxed\r\nMenampilkan kerah yang sedikit lebih besa','https://down-id.img.susercontent.com/file/id-11134207-7r98x-lw3zo6smjgr1f0.webp',65,'Malova Official Shop','Baju Wanita'),(19,'Aerostreet 37-44 Brooklyn Natural Hitam ',190000,10000,'Bahan : Kanvas - Mesh - Kulit sintetis\r\n\r\nUkuran 37 Panjang telapak kaki 23.9 cm\r\nUkuran 38 Panjang telapak kaki 24.6 cm\r\nUkuran 39 Panjang telapak ka','https://down-id.img.susercontent.com/file/id-11134207-7ras8-m4y1brlseszk0b.webp',399,'AEROSTREET Official Shop','Sepatu Pria'),(20,'Leedoo Sepatu Pria Formal Sneakers Origi',130000,3000,'Fitur : Sol Berbahan Karet Jadi Terasa Empuk & Nyaman Ketika Digunakan.\r\n\r\nCocok Digunakan Untuk : Sekolah, Kuliah, Kerja, Traveling.\r\n\r\nReady Warna :','https://down-id.img.susercontent.com/file/id-11134207-7rbk1-m9k0qipk5beqec.webp',10000,'Leedoo Official Shop','Sepatu Pria'),(21,'Aeiso - Sepatu Sporty Casual Hitam Pria ',350000,20000,'Size Char insol :\r\n38 - 24cm\r\n39 - 24,5cm\r\n40 - 25cm\r\n41 - 25,5cm\r\n42 - 26cm\r\n43 - 26,5cm\r\n44 - 27cm\r\n45 - 27,5cm\r\n46 - 28cm','https://down-id.img.susercontent.com/file/id-11134207-82251-mh1pmz8sucr11d.webp',4000,'Aeiso Official Store','Sepatu Pria'),(22,'Khamzo Sepatu Pria Sport Sneakers Sepatu',108000,4000,'Sepatu Khamzo D06\r\nReady Size 39.40.41.42.43\r\nUpper Webbing Tebal dan Kuat \r\nInsole Karet Sponge Lentur & Nyaman ','https://down-id.img.susercontent.com/file/sg-11134201-23010-ki63j3o7igmvd8.webp',650,'Khamzo Official Shop','Sepatu Pria'),(23,'Hertz - Sepatu Sneakers Pria Terbaru H 3',149999,4999,'Warna : Hitam\r\nKode :H 3083\r\nMaterial : Suede\r\nSol : TPR\r\nSize : 39-43\r\nPanjang Outsole : 39 = 27cm, 40 = 27.5cm, 41 = 28cm, 42 = 28.5cm, 43 = 29cm\r\n(','https://down-id.img.susercontent.com/file/sg-11134201-22120-m2tya623l4kv74.webp',73,'Hertz Official Store','Sepatu Pria'),(24,'Aerostreet 37-44 Brooklyn Putih Putih Ab',190000,15000,'Bahan : Kanvas - Mesh - Kulit sintetis\r\n\r\nPanduan ukuran :\r\nUkuran 37 Panjang telapak kaki 23.9 cm\r\nUkuran 38 Panjang telapak kaki 24.6 cm\r\nUkuran 39 ','https://down-id.img.susercontent.com/file/id-11134207-7r98y-llym42t5v4iz0a.webp',1672,'AEROSTREET Official Shop','Sepatu Pria'),(25,'Minowear Liliana Shoes - Sepatu Wanita M',164000,6400,'Detail Produk Sepatu\r\nNama Produk : Liliana Shoes\r\nType Material : Kulit Sintetis PU \r\nTinggi Hak Sepatu : -+ 4cm\r\n\r\nPedoman Ukuran (Dalam Insole - Pa','https://down-id.img.susercontent.com/file/id-11134207-7r98v-lnqytsqwfs063f.webp',2025,'Minowear Official Shop','Sepatu Wanita'),(26,'COROLLA Bohemia Sepatu Wanita Hak Tinggi',123000,2300,'Bahan atas: PU&Mesh fabric\r\nKemasan: Kotak sepatu cantik + tas serut non-woven (jika Anda membutuhkan tas hadiah, Anda dapat membelinya secara terpisa','https://down-id.img.susercontent.com/file/id-11134207-7ra0h-mdoi88rfaxjs37.webp',1995,'Corolla Official Store','Sepatu Wanita'),(27,'Sepatu DNY Sneakers Wanita Sepatu Peremp',108000,8000,'Nama Produk : SP-375\r\n\r\nMaterial : PU Leather Berkualitas atau Sintesis Berkualitas\r\nMaterial Sol : Karet anti Slip\r\nKonsep  Produk : Stylish - Ringan','https://down-id.img.susercontent.com/file/id-11134207-8224v-mi106nshspa870.webp',789,'Sepatu DNY Official Store','Sepatu Wanita'),(28,'YOYOCOOL Twinkle Shoes Star / Sepatu Cas',99800,800,'Nama Produk : Twinkle Shoes\r\nMaterial Sole: Karet Non Slip\r\n\r\nBerikut info untuk Chart size :\r\n\r\nSize 35 : 22 cm\r\nSize 36 : 22,5 cm\r\nSize 37 : 23 cm\r\n','https://down-id.img.susercontent.com/file/id-11134207-81ztc-mei5a8h6d5oi30.webp',4563,'Yoyo Cool Fashion','Sepatu Wanita'),(29,'JustLook Yuki Sepatu Sneakers Wanita Sne',126000,6000,'Deskripsi Produk :\r\nKode Sepatu : Yuki Sneakers\r\nBahan : PU Leather Combi Mesh\r\n\r\nTinggi Sole : 2CM\r\n\r\nPanduan Size (Silahkan diukur dulu panjang kaki','https://down-id.img.susercontent.com/file/6eb76002d35320af7a568e797782af13.webp',1212,'JustLook Official Shop','Sepatu Wanita'),(30,'JustLook Nana Sepatu Sneakers Wanita Sne',107000,3500,'Deskripsi Produk :\r\nKode Sepatu : Nana Sneakers\r\nBahan : Sintetis\r\nTinggi Sole : 3CM\r\n\r\nPanduan Size (Silahkan diukur dulu panjang kaki dan ujung ke u','https://down-id.img.susercontent.com/file/id-11134207-7r98v-lt2pz8u8by4d13.webp',654,'JustLook Official Shop','Sepatu Wanita');
/*!40000 ALTER TABLE `product_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'john','john@example.com','$2y$10$et439oCxA5b68eKuPvMfseXAOIDKIj9hHD9pE6xT9ugfZWZQstcRi','2026-01-13 17:06:20'),(2,'gioaprilino','gioaprilino96@gmail.com','$2y$10$4etxraHnjaTidrUIU11LjeiwzHFBwPojEhi6cuCVj.xpZfPmQN9hy','2026-01-13 18:32:52'),(3,'bukrika','bukrika@gmail.com','$2y$10$uzR79MjwQNxDdB11Gjry1.UUIWkNdVkjwsZXyP/KPQ6BOJmIy5TBS','2026-01-14 02:46:11');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-14  4:32:10
