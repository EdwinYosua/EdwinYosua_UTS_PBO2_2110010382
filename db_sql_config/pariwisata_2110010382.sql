-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               10.4.32-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.21.0.7344
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for pariwisata_2110010382
CREATE DATABASE IF NOT EXISTS `pariwisata_2110010382` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `pariwisata_2110010382`;

-- Dumping structure for table pariwisata_2110010382.admin
CREATE TABLE IF NOT EXISTS `admin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `password` varchar(32) DEFAULT NULL,
  `level` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.admin: ~0 rows (approximately)

-- Dumping structure for table pariwisata_2110010382.berita
CREATE TABLE IF NOT EXISTS `berita` (
  `id_berita` int(5) NOT NULL AUTO_INCREMENT,
  `judul` varchar(100) DEFAULT NULL,
  `isi_berita` text DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `gambar` varchar(100) DEFAULT NULL,
  `view` int(10) DEFAULT NULL,
  `username` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_berita`),
  KEY `username` (`username`),
  CONSTRAINT `berita_ibfk_1` FOREIGN KEY (`username`) REFERENCES `admin` (`username`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.berita: ~0 rows (approximately)

-- Dumping structure for table pariwisata_2110010382.fasilitas
CREATE TABLE IF NOT EXISTS `fasilitas` (
  `id_fasilitas` int(4) NOT NULL AUTO_INCREMENT,
  `id_wisata` int(4) DEFAULT NULL,
  `nm_fasilitas` varchar(100) DEFAULT NULL,
  `gambar` varchar(100) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  PRIMARY KEY (`id_fasilitas`),
  KEY `id_wisata` (`id_wisata`),
  CONSTRAINT `fasilitas_ibfk_1` FOREIGN KEY (`id_wisata`) REFERENCES `objek_wisata` (`id_wisata`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.fasilitas: ~0 rows (approximately)

-- Dumping structure for table pariwisata_2110010382.favorite
CREATE TABLE IF NOT EXISTS `favorite` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_user` int(11) DEFAULT NULL,
  `wisata_id` int(11) DEFAULT NULL,
  `isFav` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `wisata_id` (`wisata_id`),
  CONSTRAINT `favorite_ibfk_1` FOREIGN KEY (`wisata_id`) REFERENCES `objek_wisata` (`id_wisata`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.favorite: ~0 rows (approximately)

-- Dumping structure for table pariwisata_2110010382.jenis_wisata
CREATE TABLE IF NOT EXISTS `jenis_wisata` (
  `id_jenis` int(3) NOT NULL AUTO_INCREMENT,
  `jenis_wisata` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_jenis`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.jenis_wisata: ~0 rows (approximately)

-- Dumping structure for table pariwisata_2110010382.objek_wisata
CREATE TABLE IF NOT EXISTS `objek_wisata` (
  `id_wisata` int(4) NOT NULL AUTO_INCREMENT,
  `nm_wisata` varchar(50) DEFAULT NULL,
  `alamat` varchar(100) DEFAULT NULL,
  `no_wa` varchar(14) DEFAULT NULL,
  `latitude_loc` varchar(100) DEFAULT NULL,
  `longitude_loc` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `harga_tiket` int(11) DEFAULT NULL,
  `jam_buka` time DEFAULT NULL,
  `jam_tutup` time DEFAULT NULL,
  `foto` varchar(100) DEFAULT NULL,
  `link_video` varchar(100) DEFAULT NULL,
  `rating` varchar(4) DEFAULT NULL,
  `ket` varchar(10) DEFAULT NULL,
  `id_jenis` int(3) DEFAULT NULL,
  PRIMARY KEY (`id_wisata`),
  KEY `id_jenis` (`id_jenis`),
  CONSTRAINT `objek_wisata_ibfk_1` FOREIGN KEY (`id_jenis`) REFERENCES `jenis_wisata` (`id_jenis`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.objek_wisata: ~0 rows (approximately)

-- Dumping structure for table pariwisata_2110010382.rating
CREATE TABLE IF NOT EXISTS `rating` (
  `id_rating` int(7) NOT NULL AUTO_INCREMENT,
  `id_wisata` int(5) DEFAULT NULL,
  `vote` int(11) DEFAULT NULL,
  `id_user` varchar(100) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  PRIMARY KEY (`id_rating`),
  KEY `id_wisata` (`id_wisata`),
  CONSTRAINT `rating_ibfk_1` FOREIGN KEY (`id_wisata`) REFERENCES `objek_wisata` (`id_wisata`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.rating: ~0 rows (approximately)

-- Dumping structure for table pariwisata_2110010382.umkm
CREATE TABLE IF NOT EXISTS `umkm` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama_product` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `harga` varchar(255) DEFAULT NULL,
  `nohp` varchar(15) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.umkm: ~0 rows (approximately)

-- Dumping structure for table pariwisata_2110010382.view_berita
CREATE TABLE IF NOT EXISTS `view_berita` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_user` int(11) DEFAULT NULL,
  `id_berita` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_berita` (`id_berita`),
  CONSTRAINT `view_berita_ibfk_1` FOREIGN KEY (`id_berita`) REFERENCES `berita` (`id_berita`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table pariwisata_2110010382.view_berita: ~0 rows (approximately)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
