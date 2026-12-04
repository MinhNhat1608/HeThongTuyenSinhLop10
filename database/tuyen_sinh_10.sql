-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: tuyen_sinh_10
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB
CREATE DATABASE IF NOT EXISTS `tuyen_sinh_10` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tuyen_sinh_10`;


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
-- Table structure for table `bai_thi`
--

DROP TABLE IF EXISTS `bai_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bai_thi` (
  `maBaiThi` varchar(20) NOT NULL,
  `maPhanBo` varchar(20) NOT NULL,
  `maMon` varchar(20) NOT NULL,
  `maTuiBaiThi` varchar(20) NOT NULL,
  `maPhach` varchar(30) DEFAULT NULL,
  `trangThai` varchar(30) NOT NULL,
  PRIMARY KEY (`maBaiThi`),
  KEY `fk_bt_pb` (`maPhanBo`),
  KEY `fk_bt_mon` (`maMon`),
  KEY `fk_bt_tbt` (`maTuiBaiThi`),
  CONSTRAINT `fk_bt_mon` FOREIGN KEY (`maMon`) REFERENCES `mon_thi` (`maMon`),
  CONSTRAINT `fk_bt_pb` FOREIGN KEY (`maPhanBo`) REFERENCES `phan_bo_thi_sinh` (`maPhanBo`),
  CONSTRAINT `fk_bt_tbt` FOREIGN KEY (`maTuiBaiThi`) REFERENCES `tui_bai_thi` (`maTuiBaiThi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bai_thi`
--

LOCK TABLES `bai_thi` WRITE;
/*!40000 ALTER TABLE `bai_thi` DISABLE KEYS */;
INSERT INTO `bai_thi` VALUES ('BT01','PB01','MON_TOAN','TUI_TOAN','PH01','Đã chấm'),('BT02','PB01','MON_VAN','TUI_VAN','PH02','Đã chấm'),('BT03','PB01','MON_ANH','TUI_ANH','PH03','Đã chấm'),('BT04','PB02','MON_TOAN','TUI_TOAN','PH04','Đã chấm'),('BT05','PB02','MON_VAN','TUI_VAN','PH05','Đã chấm'),('BT06','PB02','MON_ANH','TUI_ANH','PH06','Đã chấm'),('BT07','PB03','MON_TOAN','TUI_TOAN','PH07','Đã chấm'),('BT08','PB03','MON_VAN','TUI_VAN','PH08','Đã chấm'),('BT09','PB03','MON_ANH','TUI_ANH','PH09','Đã chấm'),('BT10','PB04','MON_TOAN','TUI_TOAN','PH10','Đã chấm'),('BT11','PB04','MON_VAN','TUI_VAN','PH11','Đã chấm'),('BT12','PB04','MON_ANH','TUI_ANH','PH12','Đã chấm'),('BT13','PB05','MON_TOAN','TUI_TOAN','PH13','Đã chấm'),('BT14','PB05','MON_VAN','TUI_VAN','PH14','Đã chấm'),('BT15','PB05','MON_ANH','TUI_ANH','PH15','Đã chấm'),('BT16','PB06','MON_TOAN','TUI_TOAN','PH16','Đã chấm'),('BT17','PB06','MON_VAN','TUI_VAN','PH17','Đã chấm'),('BT18','PB06','MON_ANH','TUI_ANH','PH18','Đã chấm'),('BT26_01_A','PB26_01','MON_ANH','T26_ANH','P26A001','Đã chấm xong'),('BT26_01_T','PB26_01','MON_TOAN','T26_TOAN','P26T001','Đã chấm xong'),('BT26_01_V','PB26_01','MON_VAN','T26_VAN','P26V001','Đã chấm xong'),('BT26_02_A','PB26_02','MON_ANH','T26_ANH','P26A002','Đã chấm xong'),('BT26_02_T','PB26_02','MON_TOAN','T26_TOAN','P26T002','Đã chấm xong'),('BT26_02_V','PB26_02','MON_VAN','T26_VAN','P26V002','Đã chấm xong'),('BT26_03_A','PB26_03','MON_ANH','T26_ANH','P26A003','Đã chấm xong'),('BT26_03_T','PB26_03','MON_TOAN','T26_TOAN','P26T003','Đã chấm xong'),('BT26_03_V','PB26_03','MON_VAN','T26_VAN','P26V003','Đã chấm xong'),('BT26_04_A','PB26_04','MON_ANH','T26_ANH','P26A004','Đã chấm xong'),('BT26_04_T','PB26_04','MON_TOAN','T26_TOAN','P26T004','Đã chấm xong'),('BT26_04_V','PB26_04','MON_VAN','T26_VAN','P26V004','Đã chấm xong'),('BT26_05_A','PB26_05','MON_ANH','T26_ANH','P26A005','Đã chấm xong'),('BT26_05_T','PB26_05','MON_TOAN','T26_TOAN','P26T005','Đã chấm xong'),('BT26_05_V','PB26_05','MON_VAN','T26_VAN','P26V005','Đã chấm xong'),('BT26_06_A','PB26_06','MON_ANH','T26_ANH','P26A006','Đã chấm xong'),('BT26_06_T','PB26_06','MON_TOAN','T26_TOAN','P26T006','Đã chấm xong'),('BT26_06_V','PB26_06','MON_VAN','T26_VAN','P26V006','Đã chấm xong'),('BT26_07_A','PB26_07','MON_ANH','T26_ANH','P26A007','Đã chấm xong'),('BT26_07_T','PB26_07','MON_TOAN','T26_TOAN','P26T007','Đã chấm xong'),('BT26_07_V','PB26_07','MON_VAN','T26_VAN','P26V007','Đã chấm xong'),('BT26_08_A','PB26_08','MON_ANH','T26_ANH','P26A008','Đã chấm xong'),('BT26_08_T','PB26_08','MON_TOAN','T26_TOAN','P26T008','Đã chấm xong'),('BT26_08_V','PB26_08','MON_VAN','T26_VAN','P26V008','Đã chấm xong'),('BT26_09_A','PB26_09','MON_ANH','T26_ANH','P26A009','Đã chấm xong'),('BT26_09_T','PB26_09','MON_TOAN','T26_TOAN','P26T009','Đã chấm xong'),('BT26_09_V','PB26_09','MON_VAN','T26_VAN','P26V009','Đã chấm xong'),('BT26_10_A','PB26_10','MON_ANH','T26_ANH','P26A010','Đã chấm xong'),('BT26_10_T','PB26_10','MON_TOAN','T26_TOAN','P26T010','Đã chấm xong'),('BT26_10_V','PB26_10','MON_VAN','T26_VAN','P26V010','Đã chấm xong'),('BT26_11_A','PB26_11','MON_ANH','T26_ANH','P26A011','Đã chấm xong'),('BT26_11_T','PB26_11','MON_TOAN','T26_TOAN','P26T011','Đã chấm xong'),('BT26_11_V','PB26_11','MON_VAN','T26_VAN','P26V011','Đã chấm xong'),('BT26_12_A','PB26_12','MON_ANH','T26_ANH','P26A012','Đã chấm xong'),('BT26_12_T','PB26_12','MON_TOAN','T26_TOAN','P26T012','Đã chấm xong'),('BT26_12_V','PB26_12','MON_VAN','T26_VAN','P26V012','Đã chấm xong'),('BT26_13_A','PB26_13','MON_ANH','T26_ANH','P26A013','Đã chấm xong'),('BT26_13_T','PB26_13','MON_TOAN','T26_TOAN','P26T013','Đã chấm xong'),('BT26_13_V','PB26_13','MON_VAN','T26_VAN','P26V013','Đã chấm xong'),('BT26_14_A','PB26_14','MON_ANH','T26_ANH','P26A014','Đã chấm xong'),('BT26_14_T','PB26_14','MON_TOAN','T26_TOAN','P26T014','Đã chấm xong'),('BT26_14_V','PB26_14','MON_VAN','T26_VAN','P26V014','Đã chấm xong'),('BT26_15_A','PB26_15','MON_ANH','T26_ANH','P26A015','Đã chấm xong'),('BT26_15_T','PB26_15','MON_TOAN','T26_TOAN','P26T015','Đã chấm xong'),('BT26_15_V','PB26_15','MON_VAN','T26_VAN','P26V015','Đã chấm xong'),('BT26_16_A','PB26_16','MON_ANH','T26_ANH','P26A016','Đã chấm xong'),('BT26_16_T','PB26_16','MON_TOAN','T26_TOAN','P26T016','Đã chấm xong'),('BT26_16_V','PB26_16','MON_VAN','T26_VAN','P26V016','Đã chấm xong'),('BT26_17_A','PB26_17','MON_ANH','T26_ANH','P26A017','Đã chấm xong'),('BT26_17_T','PB26_17','MON_TOAN','T26_TOAN','P26T017','Đã chấm xong'),('BT26_17_V','PB26_17','MON_VAN','T26_VAN','P26V017','Đã chấm xong'),('BT26_18_A','PB26_18','MON_ANH','T26_ANH','P26A018','Đã chấm xong'),('BT26_18_T','PB26_18','MON_TOAN','T26_TOAN','P26T018','Đã chấm xong'),('BT26_18_V','PB26_18','MON_VAN','T26_VAN','P26V018','Đã chấm xong'),('BT26_19_A','PB26_19','MON_ANH','T26_ANH','P26A019','Đã chấm xong'),('BT26_19_T','PB26_19','MON_TOAN','T26_TOAN','P26T019','Đã chấm xong'),('BT26_19_V','PB26_19','MON_VAN','T26_VAN','P26V019','Đã chấm xong'),('BT26_20_A','PB26_20','MON_ANH','T26_ANH','P26A020','Đã chấm xong'),('BT26_20_T','PB26_20','MON_TOAN','T26_TOAN','P26T020','Đã chấm xong'),('BT26_20_V','PB26_20','MON_VAN','T26_VAN','P26V020','Đã chấm xong'),('BT26_21_A','PB26_21','MON_ANH','T26_ANH','P26A021','Đã chấm xong'),('BT26_21_T','PB26_21','MON_TOAN','T26_TOAN','P26T021','Đã chấm xong'),('BT26_21_V','PB26_21','MON_VAN','T26_VAN','P26V021','Đã chấm xong'),('BT26_22_A','PB26_22','MON_ANH','T26_ANH','P26A022','Đã chấm xong'),('BT26_22_T','PB26_22','MON_TOAN','T26_TOAN','P26T022','Đã chấm xong'),('BT26_22_V','PB26_22','MON_VAN','T26_VAN','P26V022','Đã chấm xong'),('BT26_23_A','PB26_23','MON_ANH','T26_ANH','P26A023','Đã chấm xong'),('BT26_23_T','PB26_23','MON_TOAN','T26_TOAN','P26T023','Đã chấm xong'),('BT26_23_V','PB26_23','MON_VAN','T26_VAN','P26V023','Đã chấm xong'),('BT26_24_A','PB26_24','MON_ANH','T26_ANH','P26A024','Đã chấm xong'),('BT26_24_T','PB26_24','MON_TOAN','T26_TOAN','P26T024','Đã chấm xong'),('BT26_24_V','PB26_24','MON_VAN','T26_VAN','P26V024','Đã chấm xong'),('BT26_25_A','PB26_25','MON_ANH','T26_ANH','P26A025','Đã chấm xong'),('BT26_25_T','PB26_25','MON_TOAN','T26_TOAN','P26T025','Đã chấm xong'),('BT26_25_V','PB26_25','MON_VAN','T26_VAN','P26V025','Đã chấm xong'),('BT26_26_A','PB26_26','MON_ANH','T26_ANH','P26A026','Đã chấm xong'),('BT26_26_T','PB26_26','MON_TOAN','T26_TOAN','P26T026','Đã chấm xong'),('BT26_26_V','PB26_26','MON_VAN','T26_VAN','P26V026','Đã chấm xong'),('BT26_27_A','PB26_27','MON_ANH','T26_ANH','P26A027','Đã chấm xong'),('BT26_27_T','PB26_27','MON_TOAN','T26_TOAN','P26T027','Đã chấm xong'),('BT26_27_V','PB26_27','MON_VAN','T26_VAN','P26V027','Đã chấm xong'),('BT26_28_A','PB26_28','MON_ANH','T26_ANH','P26A028','Đã chấm xong'),('BT26_28_T','PB26_28','MON_TOAN','T26_TOAN','P26T028','Đã chấm xong'),('BT26_28_V','PB26_28','MON_VAN','T26_VAN','P26V028','Đã chấm xong'),('BT26_29_A','PB26_29','MON_ANH','T26_ANH','P26A029','Đã chấm xong'),('BT26_29_T','PB26_29','MON_TOAN','T26_TOAN','P26T029','Đã chấm xong'),('BT26_29_V','PB26_29','MON_VAN','T26_VAN','P26V029','Đã chấm xong'),('BT26_30_A','PB26_30','MON_ANH','T26_ANH','P26A030','Đã chấm xong'),('BT26_30_T','PB26_30','MON_TOAN','T26_TOAN','P26T030','Đã chấm xong'),('BT26_30_V','PB26_30','MON_VAN','T26_VAN','P26V030','Đã chấm xong'),('BT26_31_A','PB26_31','MON_ANH','T26_ANH','P26A031','Đã chấm xong'),('BT26_31_T','PB26_31','MON_TOAN','T26_TOAN','P26T031','Đã chấm xong'),('BT26_31_V','PB26_31','MON_VAN','T26_VAN','P26V031','Đã chấm xong'),('BT26_32_A','PB26_32','MON_ANH','T26_ANH','P26A032','Đã chấm xong'),('BT26_32_T','PB26_32','MON_TOAN','T26_TOAN','P26T032','Đã chấm xong'),('BT26_32_V','PB26_32','MON_VAN','T26_VAN','P26V032','Đã chấm xong'),('BT26_33_A','PB26_33','MON_ANH','T26_ANH','P26A033','Đã chấm xong'),('BT26_33_T','PB26_33','MON_TOAN','T26_TOAN','P26T033','Đã chấm xong'),('BT26_33_V','PB26_33','MON_VAN','T26_VAN','P26V033','Đã chấm xong'),('BT26_34_A','PB26_34','MON_ANH','T26_ANH','P26A034','Đã chấm xong'),('BT26_34_T','PB26_34','MON_TOAN','T26_TOAN','P26T034','Đã chấm xong'),('BT26_34_V','PB26_34','MON_VAN','T26_VAN','P26V034','Đã chấm xong'),('BT26_35_A','PB26_35','MON_ANH','T26_ANH','P26A035','Đã chấm xong'),('BT26_35_T','PB26_35','MON_TOAN','T26_TOAN','P26T035','Đã chấm xong'),('BT26_35_V','PB26_35','MON_VAN','T26_VAN','P26V035','Đã chấm xong'),('BT26_36_A','PB26_36','MON_ANH','T26_ANH','P26A036','Đã chấm xong'),('BT26_36_T','PB26_36','MON_TOAN','T26_TOAN','P26T036','Đã chấm xong'),('BT26_36_V','PB26_36','MON_VAN','T26_VAN','P26V036','Đã chấm xong');
/*!40000 ALTER TABLE `bai_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bao_cao_thong_ke`
--

DROP TABLE IF EXISTS `bao_cao_thong_ke`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bao_cao_thong_ke` (
  `maBaoCao` varchar(20) NOT NULL,
  `loaiBaoCao` varchar(100) NOT NULL,
  `tieuChiLoc` text DEFAULT NULL,
  `thoiGianTao` datetime NOT NULL DEFAULT current_timestamp(),
  `maNguoiTao` varchar(20) NOT NULL,
  `tenTep` varchar(255) DEFAULT NULL,
  `duongDanTep` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`maBaoCao`),
  KEY `fk_bctk_nd` (`maNguoiTao`),
  CONSTRAINT `fk_bctk_nd` FOREIGN KEY (`maNguoiTao`) REFERENCES `nguoi_dung` (`maNguoiDung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bao_cao_thong_ke`
--

LOCK TABLES `bao_cao_thong_ke` WRITE;
/*!40000 ALTER TABLE `bao_cao_thong_ke` DISABLE KEYS */;
/*!40000 ALTER TABLE `bao_cao_thong_ke` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ca_thi`
--

DROP TABLE IF EXISTS `ca_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ca_thi` (
  `maCaThi` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `maMon` varchar(20) DEFAULT NULL,
  `tenCa` varchar(100) NOT NULL,
  `thoiGianBatDau` datetime NOT NULL,
  `thoiGianKetThuc` datetime NOT NULL,
  PRIMARY KEY (`maCaThi`),
  UNIQUE KEY `uq_ca_exam` (`maCaThi`,`maKyThi`),
  KEY `fk_ct_kt` (`maKyThi`),
  KEY `fk_ct_mon` (`maMon`),
  CONSTRAINT `fk_ct_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`),
  CONSTRAINT `fk_ct_mon` FOREIGN KEY (`maMon`) REFERENCES `mon_thi` (`maMon`),
  CONSTRAINT `chk_ct_thoigian` CHECK (`thoiGianKetThuc` > `thoiGianBatDau`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ca_thi`
--

LOCK TABLES `ca_thi` WRITE;
/*!40000 ALTER TABLE `ca_thi` DISABLE KEYS */;
INSERT INTO `ca_thi` VALUES ('CA01','KT2026','MON_VAN','Ca 1 - Ngữ văn (Sáng 06/06/2026)','2026-06-06 08:00:00','2026-06-06 10:00:00'),('CA02','KT2026','MON_ANH','Ca 2 - Tiếng Anh (Chiều 06/06/2026)','2026-06-06 14:00:00','2026-06-06 15:30:00'),('CA03','KT2026','MON_TOAN','Ca 3 - Toán (Sáng 07/06/2026)','2026-06-07 08:00:00','2026-06-07 10:00:00'),('CA04','KT2027','MON_VAN','Ca 1 - Ngữ văn (Sáng 05/06/2027)','2027-06-05 08:00:00','2027-06-05 10:00:00'),('CA05','KT2027','MON_ANH','Ca 2 - Tiếng Anh (Chiều 05/06/2027)','2027-06-05 14:00:00','2027-06-05 15:30:00'),('CA06','KT2027','MON_TOAN','Ca 3 - Toán (Sáng 06/06/2027)','2027-06-06 08:00:00','2027-06-06 10:00:00'),('CA26_ANH','KT2026','MON_ANH','Tiếng Anh KT2026','2026-06-06 14:00:00','2026-06-06 15:30:00'),('CA26_TOAN','KT2026','MON_TOAN','Toán KT2026','2026-06-07 08:00:00','2026-06-07 10:00:00'),('CA26_VAN','KT2026','MON_VAN','Ngữ văn KT2026','2026-06-06 08:00:00','2026-06-06 10:00:00');
/*!40000 ALTER TABLE `ca_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `can_bo_cham_thi`
--

DROP TABLE IF EXISTS `can_bo_cham_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `can_bo_cham_thi` (
  `maCBCT` varchar(20) NOT NULL,
  `hoTen` varchar(100) NOT NULL,
  `donVi` varchar(150) NOT NULL,
  `maMon` varchar(20) NOT NULL,
  `vaiTro` varchar(50) NOT NULL DEFAULT '',
  `trinhDo` varchar(50) NOT NULL DEFAULT '',
  `trangThai` varchar(30) NOT NULL DEFAULT 'Khả dụng',
  PRIMARY KEY (`maCBCT`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `can_bo_cham_thi`
--

LOCK TABLES `can_bo_cham_thi` WRITE;
/*!40000 ALTER TABLE `can_bo_cham_thi` DISABLE KEYS */;
INSERT INTO `can_bo_cham_thi` VALUES ('CB001','Nguyễn Văn An','THPT Phú Nhuận','MON_TOAN','Giám khảo','Thạc sĩ','Khả dụng'),('CB002','Trần Thị Bình','THPT Gia Định','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB003','Lê Văn Cường','THPT Phú Nhuận','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB004','Phạm Thị Dung','THPT Gia Định','MON_TOAN','Giám khảo','Thạc sĩ','Khả dụng'),('CB005','Võ Văn Em','THPT Phú Nhuận','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB006','Đỗ Thị Giang','THPT Gia Định','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB007','Nguyễn Văn Hùng','THPT Phú Nhuận','MON_TOAN','Giám khảo','Thạc sĩ','Khả dụng'),('CB008','Trần Thị Iris','THPT Gia Định','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB009','Lê Văn Khoa','THPT Phú Nhuận','MON_VAN','Giám khảo','Cử nhân','Khả dụng'),('CB010','Phạm Thị Liên','THPT Gia Định','MON_VAN','Giám khảo','Thạc sĩ','Khả dụng'),('CB011','Võ Văn Mạnh','THPT Phú Nhuận','MON_VAN','Giám khảo','Cử nhân','Khả dụng'),('CB012','Đỗ Thị Nga','THPT Gia Định','MON_VAN','Giám khảo','Cử nhân','Khả dụng'),('CB013','Nguyễn Văn Oanh','THPT Phú Nhuận','MON_VAN','Giám khảo','Thạc sĩ','Khả dụng'),('CB014','Trần Thị Phúc','THPT Gia Định','MON_VAN','Giám khảo','Cử nhân','Khả dụng'),('CB015','Lê Văn Quân','THPT Phú Nhuận','MON_ANH','Giám khảo','Cử nhân','Khả dụng'),('CB016','Phạm Thị Sen','THPT Gia Định','MON_ANH','Giám khảo','Thạc sĩ','Khả dụng'),('CB017','Võ Văn Tâm','THPT Phú Nhuận','MON_ANH','Giám khảo','Cử nhân','Khả dụng'),('CB018','Đỗ Thị Uyên','THPT Gia Định','MON_ANH','Giám khảo','Cử nhân','Khả dụng');
/*!40000 ALTER TABLE `can_bo_cham_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `can_bo_cham_thi_ky_thi`
--

DROP TABLE IF EXISTS `can_bo_cham_thi_ky_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `can_bo_cham_thi_ky_thi` (
  `maCBCT` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Khả dụng',
  PRIMARY KEY (`maCBCT`,`maKyThi`),
  KEY `idx_cbctkt_kythi` (`maKyThi`),
  CONSTRAINT `fk_cbctkt_cb` FOREIGN KEY (`maCBCT`) REFERENCES `can_bo_cham_thi` (`maCBCT`) ON DELETE CASCADE,
  CONSTRAINT `fk_cbctkt_kythi` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `can_bo_cham_thi_ky_thi`
--

LOCK TABLES `can_bo_cham_thi_ky_thi` WRITE;
/*!40000 ALTER TABLE `can_bo_cham_thi_ky_thi` DISABLE KEYS */;
INSERT INTO `can_bo_cham_thi_ky_thi` VALUES ('CB001','KT2026','Khả dụng'),('CB002','KT2026','Khả dụng'),('CB003','KT2026','Khả dụng'),('CB004','KT2026','Khả dụng'),('CB005','KT2026','Khả dụng'),('CB006','KT2026','Khả dụng'),('CB007','KT2026','Khả dụng'),('CB008','KT2026','Khả dụng'),('CB009','KT2026','Khả dụng'),('CB010','KT2026','Khả dụng'),('CB011','KT2026','Khả dụng'),('CB012','KT2026','Khả dụng'),('CB013','KT2026','Khả dụng'),('CB014','KT2026','Khả dụng'),('CB015','KT2026','Khả dụng'),('CB016','KT2026','Khả dụng'),('CB017','KT2026','Khả dụng'),('CB018','KT2026','Khả dụng');
/*!40000 ALTER TABLE `can_bo_cham_thi_ky_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chi_tiet_ds_trung_tuyen`
--

DROP TABLE IF EXISTS `chi_tiet_ds_trung_tuyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chi_tiet_ds_trung_tuyen` (
  `maDanhSach` varchar(20) NOT NULL,
  `maKetQua` varchar(20) NOT NULL,
  PRIMARY KEY (`maDanhSach`,`maKetQua`),
  KEY `fk_ctds_kq` (`maKetQua`),
  CONSTRAINT `fk_ctds_ds` FOREIGN KEY (`maDanhSach`) REFERENCES `danh_sach_trung_tuyen` (`maDanhSach`),
  CONSTRAINT `fk_ctds_kq` FOREIGN KEY (`maKetQua`) REFERENCES `ket_qua_xet_tuyen` (`maKetQua`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_ds_trung_tuyen`
--

LOCK TABLES `chi_tiet_ds_trung_tuyen` WRITE;
/*!40000 ALTER TABLE `chi_tiet_ds_trung_tuyen` DISABLE KEYS */;
INSERT INTO `chi_tiet_ds_trung_tuyen` VALUES ('DS26_01','KQ26_01'),('DS26_01','KQ26_02'),('DS26_01','KQ26_03'),('DS26_01','KQ26_04'),('DS26_01','KQ26_05'),('DS26_01','KQ26_07'),('DS26_01','KQ26_08'),('DS26_01','KQ26_09'),('DS26_01','KQ26_10'),('DS26_01','KQ26_11'),('DS26_01','KQ26_12'),('DS26_01','KQ26_13'),('DS26_01','KQ26_14'),('DS26_01','KQ26_15'),('DS26_01','KQ26_16'),('DS26_01','KQ26_17'),('DS26_01','KQ26_18'),('DS26_01','KQ26_19'),('DS26_01','KQ26_20'),('DS26_01','KQ26_21'),('DS26_01','KQ26_22'),('DS26_01','KQ26_23'),('DS26_01','KQ26_24'),('DS26_01','KQ26_25'),('DS26_01','KQ26_26'),('DS26_01','KQ26_27'),('DS26_01','KQ26_28'),('DS26_01','KQ26_29'),('DS26_01','KQ26_30'),('DS26_01','KQ26_31');
/*!40000 ALTER TABLE `chi_tiet_ds_trung_tuyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chi_tieu_tuyen_sinh`
--

DROP TABLE IF EXISTS `chi_tieu_tuyen_sinh`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chi_tieu_tuyen_sinh` (
  `maChiTieu` varchar(20) NOT NULL,
  `maTruongTHPT` varchar(20) NOT NULL,
  `maKeHoach` varchar(20) NOT NULL,
  `maHeXetTuyen` varchar(20) NOT NULL,
  `soLuongChiTieu` int(11) NOT NULL,
  `trangThaiPheDuyet` varchar(30) NOT NULL DEFAULT 'Dự kiến',
  PRIMARY KEY (`maChiTieu`),
  UNIQUE KEY `uq_ctts_truong_kehoach_he` (`maTruongTHPT`,`maKeHoach`,`maHeXetTuyen`),
  KEY `fk_ctts_thpt` (`maTruongTHPT`),
  KEY `fk_ctts_kh` (`maKeHoach`),
  KEY `fk_ctts_he` (`maHeXetTuyen`),
  CONSTRAINT `fk_ctts_he` FOREIGN KEY (`maHeXetTuyen`) REFERENCES `he_xet_tuyen` (`maHeXetTuyen`),
  CONSTRAINT `fk_ctts_kh` FOREIGN KEY (`maKeHoach`) REFERENCES `ke_hoach_tuyen_sinh` (`maKeHoach`),
  CONSTRAINT `fk_ctts_thpt` FOREIGN KEY (`maTruongTHPT`) REFERENCES `truong_thpt` (`maTruongTHPT`),
  CONSTRAINT `chk_ctts_sl` CHECK (`soLuongChiTieu` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tieu_tuyen_sinh`
--

LOCK TABLES `chi_tieu_tuyen_sinh` WRITE;
/*!40000 ALTER TABLE `chi_tieu_tuyen_sinh` DISABLE KEYS */;
INSERT INTO `chi_tieu_tuyen_sinh` VALUES ('CT01','THPT01','KH2026','HE_THUONG',260,'Đã phê duyệt'),('CT02','THPT02','KH2026','HE_THUONG',312,'Đã phê duyệt'),('CT03','THPT03','KH2026','HE_THUONG',370,'Đã phê duyệt'),('CT26_03061e7bfc6adc','HCM79_027','KH2026','HE_THUONG',442,'Đã phê duyệt'),('CT26_09ef6cd928780a','HCM79_067','KH2026','HE_THUONG',423,'Đã phê duyệt'),('CT26_0a028c39089be8','HCM79_026','KH2026','HE_THUONG',324,'Đã phê duyệt'),('CT26_0c0d3da8baebe5','HCM79_050','KH2026','HE_THUONG',452,'Đã phê duyệt'),('CT26_0d2b41b9de9983','HCM79_X_TRUNG_PHU','KH2026','HE_THUONG',434,'Đã phê duyệt'),('CT26_0dc4aa2e25c9cc','HCM79_239','KH2026','HE_THUONG',383,'Đã phê duyệt'),('CT26_0f37f28797945d','HCM79_061','KH2026','HE_THUONG',365,'Đã phê duyệt'),('CT26_0fc082b0090bab','HCM79_010','KH2026','HE_THUONG',465,'Đã phê duyệt'),('CT26_108c5c3655cd1a','HCM79_220','KH2026','HE_THUONG',456,'Đã phê duyệt'),('CT26_16566b4ac9cf7e','HCM79_X_NGUYEN_THI_M','KH2026','HE_THUONG',485,'Đã phê duyệt'),('CT26_17461885e0e1b3','HCM79_024','KH2026','HE_THUONG',419,'Đã phê duyệt'),('CT26_1bde33c3c5d16c','HCM79_X_BINH_CHANH','KH2026','HE_THUONG',340,'Đã phê duyệt'),('CT26_1d7be367734053','HCM79_X_NGUYEN_TRAI_','KH2026','HE_THUONG',412,'Đã phê duyệt'),('CT26_1e925c8c299f74','HCM79_191','KH2026','HE_THUONG',486,'Đã phê duyệt'),('CT26_1f9f5b3258465f','HCM79_X_NGO_QUYEN_BR','KH2026','HE_THUONG',408,'Đã phê duyệt'),('CT26_21947460a673b2','HCM79_709','KH2026','HE_THUONG',482,'Đã phê duyệt'),('CT26_259c2f6bacd387','HCM79_X_THANH_AN','KH2026','HE_THUONG',417,'Đã phê duyệt'),('CT26_25b40373b9bd68','HCM79_048','KH2026','HE_THUONG',371,'Đã phê duyệt'),('CT26_273b0b8bda3aCH','HCM79_405','KH2026','HE_CHUYEN',425,'Đã phê duyệt'),('CT26_28960f8dddd928','HCM79_017','KH2026','HE_THUONG',385,'Đã phê duyệt'),('CT26_2ba294a33b3207','HCM79_181','KH2026','HE_THUONG',348,'Đã phê duyệt'),('CT26_2d3433b9654c01','HCM79_X_PHAM_VAN_SAN','KH2026','HE_THUONG',418,'Đã phê duyệt'),('CT26_2d6924c8f51100','HCM79_044','KH2026','HE_THUONG',449,'Đã phê duyệt'),('CT26_2fb4570144fcb3','HCM79_039','KH2026','HE_THUONG',313,'Đã phê duyệt'),('CT26_2fb4570144fcIH','HCM79_039','KH2026','HE_TICHHOP',29,'Đã phê duyệt'),('CT26_30971cb4686d91','HCM79_X_LONG_THOI','KH2026','HE_THUONG',375,'Đã phê duyệt'),('CT26_309b3d38d9fd69','HCM79_434','KH2026','HE_THUONG',303,'Đã phê duyệt'),('CT26_313de91c7c6f60','HCM79_020','KH2026','HE_THUONG',409,'Đã phê duyệt'),('CT26_3416c40c08364e','HCM79_225','KH2026','HE_THUONG',319,'Đã phê duyệt'),('CT26_36058eb5df9092','HCM79_233','KH2026','HE_THUONG',342,'Đã phê duyệt'),('CT26_36fbb30c60be7b','HCM79_023','KH2026','HE_THUONG',207,'Đã phê duyệt'),('CT26_36fbb30c60beIH','HCM79_023','KH2026','HE_TICHHOP',97,'Đã phê duyệt'),('CT26_3e4bb5008ff77d','HCM79_760','KH2026','HE_THUONG',490,'Đã phê duyệt'),('CT26_40083fc78f7c41','HCM79_041','KH2026','HE_THUONG',392,'Đã phê duyệt'),('CT26_403751aa2f5809','HCM79_X_NGUYEN_HUU_T','KH2026','HE_THUONG',347,'Đã phê duyệt'),('CT26_4235fa3a1e414e','HCM79_166','KH2026','HE_THUONG',404,'Đã phê duyệt'),('CT26_454fcd3336e853','HCM79_205','KH2026','HE_THUONG',410,'Đã phê duyệt'),('CT26_46319c8f8f2966','HCM79_179','KH2026','HE_THUONG',369,'Đã phê duyệt'),('CT26_46ec1a881fd529','HCM79_X_NGUYEN_KHUYE','KH2026','HE_THUONG',440,'Đã phê duyệt'),('CT26_48e719609d6ac5','HCM79_X_CAN_THANH','KH2026','HE_THUONG',431,'Đã phê duyệt'),('CT26_48e94c3c6de870','HCM79_238','KH2026','HE_THUONG',467,'Đã phê duyệt'),('CT26_4b0797c2d45eda','HCM79_062','KH2026','HE_THUONG',462,'Đã phê duyệt'),('CT26_4b74f358cf56dd','HCM79_223','KH2026','HE_THUONG',351,'Đã phê duyệt'),('CT26_519f2b33caaf67','HCM79_237','KH2026','HE_THUONG',410,'Đã phê duyệt'),('CT26_527c45c8d9f176','HCM79_018','KH2026','HE_THUONG',460,'Đã phê duyệt'),('CT26_5546a9edd0b596','HCM79_419','KH2026','HE_THUONG',349,'Đã phê duyệt'),('CT26_5752b72868bed0','HCM79_228','KH2026','HE_THUONG',495,'Đã phê duyệt'),('CT26_5acaae1fb31064','HCM79_X_BA_DIEM','KH2026','HE_THUONG',433,'Đã phê duyệt'),('CT26_5cd98ea55b8ab3','HCM79_X_PHONG_PHU','KH2026','HE_THUONG',372,'Đã phê duyệt'),('CT26_5db37ff8266e56','HCM79_705','KH2026','HE_THUONG',469,'Đã phê duyệt'),('CT26_601c9e7a578d6f','HCM79_060','KH2026','HE_THUONG',441,'Đã phê duyệt'),('CT26_64f164f544dfe8','HCM79_X_NGUYEN_DINH_','KH2026','HE_THUONG',327,'Đã phê duyệt'),('CT26_6709b5f747fb84','HCM79_033','KH2026','HE_THUONG',425,'Đã phê duyệt'),('CT26_6ba97fa280d1db','HCM79_049','KH2026','HE_THUONG',401,'Đã phê duyệt'),('CT26_6bbf390a20da72','HCM79_075','KH2026','HE_THUONG',455,'Đã phê duyệt'),('CT26_6f0c618f4c9cd9','HCM79_012','KH2026','HE_THUONG',373,'Đã phê duyệt'),('CT26_7160a1de6dfd16','HCM79_415','KH2026','HE_THUONG',341,'Đã phê duyệt'),('CT26_72a523ecd4555a','HCM79_X_AN_NHON_TAY','KH2026','HE_THUONG',451,'Đã phê duyệt'),('CT26_7533f5620fbdef','HCM79_436','KH2026','HE_THUONG',474,'Đã phê duyệt'),('CT26_75855412c48d69','HCM79_X_NGUYEN_DU_BR','KH2026','HE_THUONG',481,'Đã phê duyệt'),('CT26_75e11bfec37e9b','HCM79_037','KH2026','HE_THUONG',480,'Đã phê duyệt'),('CT26_77f4234ce9f8be','HCM79_732','KH2026','HE_THUONG',382,'Đã phê duyệt'),('CT26_7aecd860560d84','HCM79_401','KH2026','HE_THUONG',407,'Đã phê duyệt'),('CT26_7cf63c213d01e5','HCM79_416','KH2026','HE_THUONG',326,'Đã phê duyệt'),('CT26_7e825ffb229f6c','HCM79_438','KH2026','HE_THUONG',330,'Đã phê duyệt'),('CT26_805164ffb26a5b','HCM79_193','KH2026','HE_THUONG',492,'Đã phê duyệt'),('CT26_82a5c2e4dd4d81','HCM79_014','KH2026','HE_THUONG',484,'Đã phê duyệt'),('CT26_83e38b5ec33974','HCM79_006','KH2026','HE_THUONG',492,'Đã phê duyệt'),('CT26_85314672182c17','HCM79_045','KH2026','HE_THUONG',479,'Đã phê duyệt'),('CT26_85314672182cIH','HCM79_045','KH2026','HE_TICHHOP',21,'Đã phê duyệt'),('CT26_8553118294d2e2','HCM79_440','KH2026','HE_THUONG',349,'Đã phê duyệt'),('CT26_861b3a153d8630','HCM79_734','KH2026','HE_THUONG',309,'Đã phê duyệt'),('CT26_8729d8ac86ff76','HCM79_X_AN_NGHIA','KH2026','HE_THUONG',401,'Đã phê duyệt'),('CT26_8bcb9280bbc96a','HCM79_X_NGUYEN_BINH_','KH2026','HE_THUONG',493,'Đã phê duyệt'),('CT26_8e9a9239a0900a','HCM79_441','KH2026','HE_THUONG',470,'Đã phê duyệt'),('CT26_8ea83ed4992b7d','HCM79_731','KH2026','HE_THUONG',316,'Đã phê duyệt'),('CT26_8f419db3307a74','HCM79_073','KH2026','HE_THUONG',452,'Đã phê duyệt'),('CT26_917764d682bb99','HCM79_730','KH2026','HE_THUONG',487,'Đã phê duyệt'),('CT26_91cf8a252672a3','HCM79_051','KH2026','HE_THUONG',350,'Đã phê duyệt'),('CT26_94bab8e917c815','HCM79_710','KH2026','HE_THUONG',415,'Đã phê duyệt'),('CT26_952b391501536e','HCM79_072','KH2026','HE_THUONG',487,'Đã phê duyệt'),('CT26_9669badb6f6b4b','HCM79_X_TAN_TUC','KH2026','HE_THUONG',407,'Đã phê duyệt'),('CT26_96a44faa5884bf','HCM79_X_HO_THI_BI','KH2026','HE_THUONG',322,'Đã phê duyệt'),('CT26_96afaf5a14ff7d','HCM79_236','KH2026','HE_THUONG',484,'Đã phê duyệt'),('CT26_979ecf2f8fba67','HCM79_177','KH2026','HE_THUONG',448,'Đã phê duyệt'),('CT26_98b70831c460CH','HCM79_002','KH2026','HE_CHUYEN',448,'Đã phê duyệt'),('CT26_995484b55249c2','HCM79_414','KH2026','HE_THUONG',387,'Đã phê duyệt'),('CT26_9a3b283d570305','HCM79_056','KH2026','HE_THUONG',410,'Đã phê duyệt'),('CT26_9a43811c662875','HCM79_X_QUANG_TRUNG','KH2026','HE_THUONG',339,'Đã phê duyệt'),('CT26_9b44c314f460CH','HCM79_001','KH2026','HE_CHUYEN',449,'Đã phê duyệt'),('CT26_9d45e80266d062','HCM79_047','KH2026','HE_THUONG',451,'Đã phê duyệt'),('CT26_9d4cea3bfcd89d','HCM79_025','KH2026','HE_THUONG',447,'Đã phê duyệt'),('CT26_9d4cea3bfcd8IH','HCM79_025','KH2026','HE_TICHHOP',32,'Đã phê duyệt'),('CT26_9d7db0610367fd','HCM79_X_DUONG_VAN_DU','KH2026','HE_THUONG',432,'Đã phê duyệt'),('CT26_9e9c9ffb002abd','HCM79_X_NGUYEN_AN_NI','KH2026','HE_THUONG',345,'Đã phê duyệt'),('CT26_9f6b001dd924bb','HCM79_016','KH2026','HE_THUONG',385,'Đã phê duyệt'),('CT26_9faf8033454766','HCM79_740','KH2026','HE_THUONG',318,'Đã phê duyệt'),('CT26_a17bba30d83dc1','HCM79_063','KH2026','HE_THUONG',400,'Đã phê duyệt'),('CT26_a1ea2fa0b812da','HCM79_702','KH2026','HE_THUONG',470,'Đã phê duyệt'),('CT26_a5ffa28c0be3a7','HCM79_009','KH2026','HE_THUONG',457,'Đã phê duyệt'),('CT26_ac24797c89d9f0','HCM79_068','KH2026','HE_THUONG',338,'Đã phê duyệt'),('CT26_adad38ec2e4a56','HCM79_035','KH2026','HE_THUONG',347,'Đã phê duyệt'),('CT26_adc265463d3ac8','HCM79_X_TRAN_VAN_ON','KH2026','HE_THUONG',467,'Đã phê duyệt'),('CT26_aea9d939bc707a','HCM79_230','KH2026','HE_THUONG',371,'Đã phê duyệt'),('CT26_b37d94221519c0','HCM79_X_TRINH_HOAI_D','KH2026','HE_THUONG',390,'Đã phê duyệt'),('CT26_b4679d5c3f6a95','HCM79_707','KH2026','HE_THUONG',430,'Đã phê duyệt'),('CT26_b52fac11bead7f','HCM79_X_NGUYEN_HUU_C','KH2026','HE_THUONG',336,'Đã phê duyệt'),('CT26_b6e21a91246035','HCM79_052','KH2026','HE_THUONG',321,'Đã phê duyệt'),('CT26_b71141eec20dd7','HCM79_733','KH2026','HE_THUONG',481,'Đã phê duyệt'),('CT26_b7c8ea53cecf5d','HCM79_074','KH2026','HE_THUONG',413,'Đã phê duyệt'),('CT26_b97edce42f51a2','HCM79_402','KH2026','HE_THUONG',369,'Đã phê duyệt'),('CT26_ba062decb64fCH','HCM79_701','KH2026','HE_CHUYEN',443,'Đã phê duyệt'),('CT26_baf5a5bcd6bcc9','HCM79_030','KH2026','HE_THUONG',340,'Đã phê duyệt'),('CT26_bbdb19afe5376f','HCM79_043','KH2026','HE_THUONG',338,'Đã phê duyệt'),('CT26_c6f4efd2886055','HCM79_059','KH2026','HE_THUONG',495,'Đã phê duyệt'),('CT26_c8151424d4dc12','HCM79_703','KH2026','HE_THUONG',389,'Đã phê duyệt'),('CT26_cb6c997b8b6452','HCM79_X_BINH_AN','KH2026','HE_THUONG',343,'Đã phê duyệt'),('CT26_cbfb29d9dd879d','HCM79_040','KH2026','HE_THUONG',345,'Đã phê duyệt'),('CT26_d054a1205680bf','HCM79_439','KH2026','HE_THUONG',328,'Đã phê duyệt'),('CT26_d2d81dc9d9dfIH','THPT02','KH2026','HE_TICHHOP',38,'Đã phê duyệt'),('CT26_d3bac4f3f42ef9','HCM79_X_PHUOC_KIEN','KH2026','HE_THUONG',489,'Đã phê duyệt'),('CT26_d4e578eb199fe2','HCM79_055','KH2026','HE_THUONG',375,'Đã phê duyệt'),('CT26_d511e98b0d0d16','HCM79_X_TAN_THONG_HO','KH2026','HE_THUONG',371,'Đã phê duyệt'),('CT26_d7342940f9724e','HCM79_036','KH2026','HE_THUONG',386,'Đã phê duyệt'),('CT26_d77cd911bb9bIH','THPT01','KH2026','HE_TICHHOP',40,'Đã phê duyệt'),('CT26_d93933fc89c6eb','HCM79_X_TRUNG_LAP','KH2026','HE_THUONG',432,'Đã phê duyệt'),('CT26_d9747e839af8IH','THPT03','KH2026','HE_TICHHOP',30,'Đã phê duyệt'),('CT26_db1cee2651bf75','HCM79_034','KH2026','HE_THUONG',437,'Đã phê duyệt'),('CT26_db5930d6ca795f','HCM79_745','KH2026','HE_THUONG',362,'Đã phê duyệt'),('CT26_dcb8b89129b07c','HCM79_076','KH2026','HE_THUONG',348,'Đã phê duyệt'),('CT26_dd085ca631ae62','HCM79_008','KH2026','HE_THUONG',367,'Đã phê duyệt'),('CT26_dd085ca631aeIH','HCM79_008','KH2026','HE_TICHHOP',41,'Đã phê duyệt'),('CT26_ded65c797c8d75','HCM79_X_CU_CHI','KH2026','HE_THUONG',350,'Đã phê duyệt'),('CT26_e238d712605af0','HCM79_735','KH2026','HE_THUONG',406,'Đã phê duyệt'),('CT26_e2e084ac44e38a','HCM79_064','KH2026','HE_THUONG',445,'Đã phê duyệt'),('CT26_e655062cc3d490','HCM79_249','KH2026','HE_THUONG',418,'Đã phê duyệt'),('CT26_e8bf9f11620ab7','HCM79_X_LE_MINH_XUAN','KH2026','HE_THUONG',407,'Đã phê duyệt'),('CT26_eb6a26f127c731','HCM79_X_DA_PHUOC','KH2026','HE_THUONG',467,'Đã phê duyệt'),('CT26_ecf5737853a7fe','HCM79_070','KH2026','HE_THUONG',441,'Đã phê duyệt'),('CT26_ef4ebbc82cf1b1','HCM79_065','KH2026','HE_THUONG',436,'Đã phê duyệt'),('CT26_f0767ab3418af2','HCM79_187','KH2026','HE_THUONG',422,'Đã phê duyệt'),('CT26_f11cde733537d0','HCM79_004','KH2026','HE_THUONG',359,'Đã phê duyệt'),('CT26_f1a6e67ad1e54c','HCM79_X_NGUYEN_VAN_C','KH2026','HE_THUONG',356,'Đã phê duyệt'),('CT26_f3e2f887630712','HCM79_054','KH2026','HE_THUONG',323,'Đã phê duyệt'),('CT26_f6a7185536c394','HCM79_164','KH2026','HE_THUONG',351,'Đã phê duyệt'),('CT26_f6c1deb2bc8c41','HCM79_407','KH2026','HE_THUONG',497,'Đã phê duyệt'),('CT26_f8a4b65a851375','HCM79_015','KH2026','HE_THUONG',395,'Đã phê duyệt'),('CT26_f960166d9ae15e','HCM79_X_TRAN_PHU_BR','KH2026','HE_THUONG',471,'Đã phê duyệt'),('CT26_f9cb508d0bdaa4','HCM79_X_DI_AN','KH2026','HE_THUONG',475,'Đã phê duyệt'),('CT26_f9fcdd1b25a58a','HCM79_013','KH2026','HE_THUONG',398,'Đã phê duyệt'),('CT26_fe0117149df7a3','HCM79_021','KH2026','HE_THUONG',399,'Đã phê duyệt'),('CT26_fe424badf0dce3','HCM79_082','KH2026','HE_THUONG',408,'Đã phê duyệt'),('CT26_ff16c011747b50','HCM79_215','KH2026','HE_THUONG',417,'Đã phê duyệt'),('CT26_FIX_01e78d6b59','HCM79_226','KH2026','HE_THUONG',449,'Đã phê duyệt'),('CT26_FIX_3a11e1770b','HCM79_227','KH2026','HE_THUONG',450,'Đã phê duyệt'),('CT26_FIX_42ba6ac189','HCM79_235','KH2026','HE_THUONG',470,'Đã phê duyệt'),('CT26_FIX_7327fb5eef','HCM79_X_LE_QUY_DON_B','KH2026','HE_THUONG',358,'Đã phê duyệt'),('CT26_FIX_9c27aabd99','HCM79_X_HOA_HOI','KH2026','HE_THUONG',439,'Đã phê duyệt'),('CT26_FIX_f70eef9cb0','HCM79_172','KH2026','HE_THUONG',363,'Đã phê duyệt'),('CT27_01e78d6b592a','HCM79_226','KH2027','HE_THUONG',449,'Đã phê duyệt'),('CT27_03061e7bfc6a','HCM79_027','KH2027','HE_THUONG',442,'Đã phê duyệt'),('CT27_09ef6cd92878','HCM79_067','KH2027','HE_THUONG',423,'Đã phê duyệt'),('CT27_0a028c39089b','HCM79_026','KH2027','HE_THUONG',324,'Đã phê duyệt'),('CT27_0c0d3da8baeb','HCM79_050','KH2027','HE_THUONG',452,'Đã phê duyệt'),('CT27_0d2b41b9de99','HCM79_X_TRUNG_PHU','KH2027','HE_THUONG',434,'Đã phê duyệt'),('CT27_0dc4aa2e25c9','HCM79_239','KH2027','HE_THUONG',383,'Đã phê duyệt'),('CT27_0f37f2879794','HCM79_061','KH2027','HE_THUONG',365,'Đã phê duyệt'),('CT27_0fc082b0090b','HCM79_010','KH2027','HE_THUONG',465,'Đã phê duyệt'),('CT27_108c5c3655cd','HCM79_220','KH2027','HE_THUONG',456,'Đã phê duyệt'),('CT27_16566b4ac9cf','HCM79_X_NGUYEN_THI_M','KH2027','HE_THUONG',485,'Đã phê duyệt'),('CT27_17461885e0e1','HCM79_024','KH2027','HE_THUONG',419,'Đã phê duyệt'),('CT27_1bde33c3c5d1','HCM79_X_BINH_CHANH','KH2027','HE_THUONG',340,'Đã phê duyệt'),('CT27_1d7be3677340','HCM79_X_NGUYEN_TRAI_','KH2027','HE_THUONG',412,'Đã phê duyệt'),('CT27_1e925c8c299f','HCM79_191','KH2027','HE_THUONG',486,'Đã phê duyệt'),('CT27_1f9f5b325846','HCM79_X_NGO_QUYEN_BR','KH2027','HE_THUONG',408,'Đã phê duyệt'),('CT27_21947460a673','HCM79_709','KH2027','HE_THUONG',482,'Đã phê duyệt'),('CT27_259c2f6bacd3','HCM79_X_THANH_AN','KH2027','HE_THUONG',417,'Đã phê duyệt'),('CT27_25b40373b9bd','HCM79_048','KH2027','HE_THUONG',371,'Đã phê duyệt'),('CT27_273b0b8bda3a','HCM79_405','KH2027','HE_THUONG',425,'Đã phê duyệt'),('CT27_28960f8dddd9','HCM79_017','KH2027','HE_THUONG',385,'Đã phê duyệt'),('CT27_2ba294a33b32','HCM79_181','KH2027','HE_THUONG',348,'Đã phê duyệt'),('CT27_2d3433b9654c','HCM79_X_PHAM_VAN_SAN','KH2027','HE_THUONG',418,'Đã phê duyệt'),('CT27_2d6924c8f511','HCM79_044','KH2027','HE_THUONG',449,'Đã phê duyệt'),('CT27_2fb4570144fc','HCM79_039','KH2027','HE_THUONG',342,'Đã phê duyệt'),('CT27_30971cb4686d','HCM79_X_LONG_THOI','KH2027','HE_THUONG',375,'Đã phê duyệt'),('CT27_309b3d38d9fd','HCM79_434','KH2027','HE_THUONG',303,'Đã phê duyệt'),('CT27_313de91c7c6f','HCM79_020','KH2027','HE_THUONG',409,'Đã phê duyệt'),('CT27_3416c40c0836','HCM79_225','KH2027','HE_THUONG',319,'Đã phê duyệt'),('CT27_36058eb5df90','HCM79_233','KH2027','HE_THUONG',342,'Đã phê duyệt'),('CT27_36fbb30c60be','HCM79_023','KH2027','HE_THUONG',304,'Đã phê duyệt'),('CT27_3e4bb5008ff7','HCM79_760','KH2027','HE_THUONG',490,'Đã phê duyệt'),('CT27_40083fc78f7c','HCM79_041','KH2027','HE_THUONG',392,'Đã phê duyệt'),('CT27_403751aa2f58','HCM79_X_NGUYEN_HUU_T','KH2027','HE_THUONG',347,'Đã phê duyệt'),('CT27_4235fa3a1e41','HCM79_166','KH2027','HE_THUONG',404,'Đã phê duyệt'),('CT27_42ba6ac1890c','HCM79_235','KH2027','HE_THUONG',470,'Đã phê duyệt'),('CT27_454fcd3336e8','HCM79_205','KH2027','HE_THUONG',410,'Đã phê duyệt'),('CT27_46319c8f8f29','HCM79_179','KH2027','HE_THUONG',369,'Đã phê duyệt'),('CT27_46ec1a881fd5','HCM79_X_NGUYEN_KHUYE','KH2027','HE_THUONG',440,'Đã phê duyệt'),('CT27_48e719609d6a','HCM79_X_CAN_THANH','KH2027','HE_THUONG',431,'Đã phê duyệt'),('CT27_48e94c3c6de8','HCM79_238','KH2027','HE_THUONG',467,'Đã phê duyệt'),('CT27_4b0797c2d45e','HCM79_062','KH2027','HE_THUONG',462,'Đã phê duyệt'),('CT27_4b74f358cf56','HCM79_223','KH2027','HE_THUONG',351,'Đã phê duyệt'),('CT27_519f2b33caaf','HCM79_237','KH2027','HE_THUONG',410,'Đã phê duyệt'),('CT27_527c45c8d9f1','HCM79_018','KH2027','HE_THUONG',460,'Đã phê duyệt'),('CT27_5546a9edd0b5','HCM79_419','KH2027','HE_THUONG',349,'Đã phê duyệt'),('CT27_5752b72868be','HCM79_228','KH2027','HE_THUONG',495,'Đã phê duyệt'),('CT27_5acaae1fb310','HCM79_X_BA_DIEM','KH2027','HE_THUONG',433,'Đã phê duyệt'),('CT27_5cd98ea55b8a','HCM79_X_PHONG_PHU','KH2027','HE_THUONG',372,'Đã phê duyệt'),('CT27_5db37ff8266e','HCM79_705','KH2027','HE_THUONG',469,'Đã phê duyệt'),('CT27_601c9e7a578d','HCM79_060','KH2027','HE_THUONG',441,'Đã phê duyệt'),('CT27_64f164f544df','HCM79_X_NGUYEN_DINH_','KH2027','HE_THUONG',327,'Đã phê duyệt'),('CT27_6709b5f747fb','HCM79_033','KH2027','HE_THUONG',425,'Đã phê duyệt'),('CT27_6ba97fa280d1','HCM79_049','KH2027','HE_THUONG',401,'Đã phê duyệt'),('CT27_6bbf390a20da','HCM79_075','KH2027','HE_THUONG',455,'Đã phê duyệt'),('CT27_6f0c618f4c9c','HCM79_012','KH2027','HE_THUONG',373,'Đã phê duyệt'),('CT27_7160a1de6dfd','HCM79_415','KH2027','HE_THUONG',341,'Đã phê duyệt'),('CT27_72a523ecd455','HCM79_X_AN_NHON_TAY','KH2027','HE_THUONG',451,'Đã phê duyệt'),('CT27_7327fb5eefee','HCM79_X_LE_QUY_DON_B','KH2027','HE_THUONG',358,'Đã phê duyệt'),('CT27_7533f5620fbd','HCM79_436','KH2027','HE_THUONG',474,'Đã phê duyệt'),('CT27_75855412c48d','HCM79_X_NGUYEN_DU_BR','KH2027','HE_THUONG',481,'Đã phê duyệt'),('CT27_75e11bfec37e','HCM79_037','KH2027','HE_THUONG',480,'Đã phê duyệt'),('CT27_77f4234ce9f8','HCM79_732','KH2027','HE_THUONG',382,'Đã phê duyệt'),('CT27_7aecd860560d','HCM79_401','KH2027','HE_THUONG',407,'Đã phê duyệt'),('CT27_7cf63c213d01','HCM79_416','KH2027','HE_THUONG',326,'Đã phê duyệt'),('CT27_7e825ffb229f','HCM79_438','KH2027','HE_THUONG',330,'Đã phê duyệt'),('CT27_805164ffb26a','HCM79_193','KH2027','HE_THUONG',492,'Đã phê duyệt'),('CT27_82a5c2e4dd4d','HCM79_014','KH2027','HE_THUONG',484,'Đã phê duyệt'),('CT27_83e38b5ec339','HCM79_006','KH2027','HE_THUONG',492,'Đã phê duyệt'),('CT27_85314672182c','HCM79_045','KH2027','HE_THUONG',500,'Đã phê duyệt'),('CT27_8553118294d2','HCM79_440','KH2027','HE_THUONG',349,'Đã phê duyệt'),('CT27_861b3a153d86','HCM79_734','KH2027','HE_THUONG',309,'Đã phê duyệt'),('CT27_8729d8ac86ff','HCM79_X_AN_NGHIA','KH2027','HE_THUONG',401,'Đã phê duyệt'),('CT27_8bcb9280bbc9','HCM79_X_NGUYEN_BINH_','KH2027','HE_THUONG',493,'Đã phê duyệt'),('CT27_8e9a9239a090','HCM79_441','KH2027','HE_THUONG',470,'Đã phê duyệt'),('CT27_8ea83ed4992b','HCM79_731','KH2027','HE_THUONG',316,'Đã phê duyệt'),('CT27_8f419db3307a','HCM79_073','KH2027','HE_THUONG',452,'Đã phê duyệt'),('CT27_917764d682bb','HCM79_730','KH2027','HE_THUONG',487,'Đã phê duyệt'),('CT27_91cf8a252672','HCM79_051','KH2027','HE_THUONG',350,'Đã phê duyệt'),('CT27_94bab8e917c8','HCM79_710','KH2027','HE_THUONG',415,'Đã phê duyệt'),('CT27_952b39150153','HCM79_072','KH2027','HE_THUONG',487,'Đã phê duyệt'),('CT27_9669badb6f6b','HCM79_X_TAN_TUC','KH2027','HE_THUONG',407,'Đã phê duyệt'),('CT27_96a44faa5884','HCM79_X_HO_THI_BI','KH2027','HE_THUONG',322,'Đã phê duyệt'),('CT27_96afaf5a14ff','HCM79_236','KH2027','HE_THUONG',484,'Đã phê duyệt'),('CT27_979ecf2f8fba','HCM79_177','KH2027','HE_THUONG',448,'Đã phê duyệt'),('CT27_98b70831c460','HCM79_002','KH2027','HE_THUONG',448,'Đã phê duyệt'),('CT27_995484b55249','HCM79_414','KH2027','HE_THUONG',387,'Đã phê duyệt'),('CT27_9a3b283d5703','HCM79_056','KH2027','HE_THUONG',410,'Đã phê duyệt'),('CT27_9a43811c6628','HCM79_X_QUANG_TRUNG','KH2027','HE_THUONG',339,'Đã phê duyệt'),('CT27_9b44c314f460','HCM79_001','KH2027','HE_THUONG',449,'Đã phê duyệt'),('CT27_9c27aabd9991','HCM79_X_HOA_HOI','KH2027','HE_THUONG',439,'Đã phê duyệt'),('CT27_9d45e80266d0','HCM79_047','KH2027','HE_THUONG',451,'Đã phê duyệt'),('CT27_9d4cea3bfcd8','HCM79_025','KH2027','HE_THUONG',479,'Đã phê duyệt'),('CT27_9d7db0610367','HCM79_X_DUONG_VAN_DU','KH2027','HE_THUONG',432,'Đã phê duyệt'),('CT27_9e9c9ffb002a','HCM79_X_NGUYEN_AN_NI','KH2027','HE_THUONG',345,'Đã phê duyệt'),('CT27_9f6b001dd924','HCM79_016','KH2027','HE_THUONG',385,'Đã phê duyệt'),('CT27_9faf80334547','HCM79_740','KH2027','HE_THUONG',318,'Đã phê duyệt'),('CT27_a17bba30d83d','HCM79_063','KH2027','HE_THUONG',400,'Đã phê duyệt'),('CT27_a1ea2fa0b812','HCM79_702','KH2027','HE_THUONG',470,'Đã phê duyệt'),('CT27_a5ffa28c0be3','HCM79_009','KH2027','HE_THUONG',457,'Đã phê duyệt'),('CT27_ac24797c89d9','HCM79_068','KH2027','HE_THUONG',338,'Đã phê duyệt'),('CT27_adad38ec2e4a','HCM79_035','KH2027','HE_THUONG',347,'Đã phê duyệt'),('CT27_adc265463d3a','HCM79_X_TRAN_VAN_ON','KH2027','HE_THUONG',467,'Đã phê duyệt'),('CT27_aea9d939bc70','HCM79_230','KH2027','HE_THUONG',371,'Đã phê duyệt'),('CT27_b37d94221519','HCM79_X_TRINH_HOAI_D','KH2027','HE_THUONG',390,'Đã phê duyệt'),('CT27_b4679d5c3f6a','HCM79_707','KH2027','HE_THUONG',430,'Đã phê duyệt'),('CT27_b52fac11bead','HCM79_X_NGUYEN_HUU_C','KH2027','HE_THUONG',336,'Đã phê duyệt'),('CT27_b6e21a912460','HCM79_052','KH2027','HE_THUONG',321,'Đã phê duyệt'),('CT27_b71141eec20d','HCM79_733','KH2027','HE_THUONG',481,'Đã phê duyệt'),('CT27_b7c8ea53cecf','HCM79_074','KH2027','HE_THUONG',413,'Đã phê duyệt'),('CT27_b97edce42f51','HCM79_402','KH2027','HE_THUONG',369,'Đã phê duyệt'),('CT27_ba062decb64f','HCM79_701','KH2027','HE_THUONG',443,'Đã phê duyệt'),('CT27_baf5a5bcd6bc','HCM79_030','KH2027','HE_THUONG',340,'Đã phê duyệt'),('CT27_bbdb19afe537','HCM79_043','KH2027','HE_THUONG',338,'Đã phê duyệt'),('CT27_c6f4efd28860','HCM79_059','KH2027','HE_THUONG',495,'Đã phê duyệt'),('CT27_c8151424d4dc','HCM79_703','KH2027','HE_THUONG',389,'Đã phê duyệt'),('CT27_cb6c997b8b64','HCM79_X_BINH_AN','KH2027','HE_THUONG',343,'Đã phê duyệt'),('CT27_cbfb29d9dd87','HCM79_040','KH2027','HE_THUONG',345,'Đã phê duyệt'),('CT27_d054a1205680','HCM79_439','KH2027','HE_THUONG',328,'Đã phê duyệt'),('CT27_d3bac4f3f42e','HCM79_X_PHUOC_KIEN','KH2027','HE_THUONG',489,'Đã phê duyệt'),('CT27_d4e578eb199f','HCM79_055','KH2027','HE_THUONG',375,'Đã phê duyệt'),('CT27_d511e98b0d0d','HCM79_X_TAN_THONG_HO','KH2027','HE_THUONG',371,'Đã phê duyệt'),('CT27_d7342940f972','HCM79_036','KH2027','HE_THUONG',386,'Đã phê duyệt'),('CT27_d93933fc89c6','HCM79_X_TRUNG_LAP','KH2027','HE_THUONG',432,'Đã phê duyệt'),('CT27_db1cee2651bf','HCM79_034','KH2027','HE_THUONG',437,'Đã phê duyệt'),('CT27_db5930d6ca79','HCM79_745','KH2027','HE_THUONG',362,'Đã phê duyệt'),('CT27_dcb8b89129b0','HCM79_076','KH2027','HE_THUONG',348,'Đã phê duyệt'),('CT27_dd085ca631ae','HCM79_008','KH2027','HE_THUONG',408,'Đã phê duyệt'),('CT27_ded65c797c8d','HCM79_X_CU_CHI','KH2027','HE_THUONG',350,'Đã phê duyệt'),('CT27_e238d712605a','HCM79_735','KH2027','HE_THUONG',406,'Đã phê duyệt'),('CT27_e2e084ac44e3','HCM79_064','KH2027','HE_THUONG',445,'Đã phê duyệt'),('CT27_e655062cc3d4','HCM79_249','KH2027','HE_THUONG',418,'Đã phê duyệt'),('CT27_e8bf9f11620a','HCM79_X_LE_MINH_XUAN','KH2027','HE_THUONG',407,'Đã phê duyệt'),('CT27_eb6a26f127c7','HCM79_X_DA_PHUOC','KH2027','HE_THUONG',467,'Đã phê duyệt'),('CT27_ecf5737853a7','HCM79_070','KH2027','HE_THUONG',441,'Đã phê duyệt'),('CT27_ef4ebbc82cf1','HCM79_065','KH2027','HE_THUONG',436,'Đã phê duyệt'),('CT27_f0767ab3418a','HCM79_187','KH2027','HE_THUONG',422,'Đã phê duyệt'),('CT27_f11cde733537','HCM79_004','KH2027','HE_THUONG',359,'Đã phê duyệt'),('CT27_f1a6e67ad1e5','HCM79_X_NGUYEN_VAN_C','KH2027','HE_THUONG',356,'Đã phê duyệt'),('CT27_f3e2f8876307','HCM79_054','KH2027','HE_THUONG',323,'Đã phê duyệt'),('CT27_f6a7185536c3','HCM79_164','KH2027','HE_THUONG',351,'Đã phê duyệt'),('CT27_f6c1deb2bc8c','HCM79_407','KH2027','HE_THUONG',497,'Đã phê duyệt'),('CT27_f70eef9cb00a','HCM79_172','KH2027','HE_THUONG',363,'Đã phê duyệt'),('CT27_f8a4b65a8513','HCM79_015','KH2027','HE_THUONG',395,'Đã phê duyệt'),('CT27_f960166d9ae1','HCM79_X_TRAN_PHU_BR','KH2027','HE_THUONG',471,'Đã phê duyệt'),('CT27_f9cb508d0bda','HCM79_X_DI_AN','KH2027','HE_THUONG',475,'Đã phê duyệt'),('CT27_f9fcdd1b25a5','HCM79_013','KH2027','HE_THUONG',398,'Đã phê duyệt'),('CT27_fe0117149df7','HCM79_021','KH2027','HE_THUONG',399,'Đã phê duyệt'),('CT27_fe424badf0dc','HCM79_082','KH2027','HE_THUONG',408,'Đã phê duyệt'),('CT27_ff16c011747b','HCM79_215','KH2027','HE_THUONG',417,'Đã phê duyệt');
/*!40000 ALTER TABLE `chi_tieu_tuyen_sinh` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `danh_sach_trung_tuyen`
--

DROP TABLE IF EXISTS `danh_sach_trung_tuyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `danh_sach_trung_tuyen` (
  `maDanhSach` varchar(20) NOT NULL,
  `maTruongTHPT` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `trangThaiTiepNhan` varchar(30) NOT NULL DEFAULT 'Chưa tiếp nhận',
  `nguoiTiepNhan` varchar(20) DEFAULT NULL,
  `thoiGianTiepNhan` datetime DEFAULT NULL,
  PRIMARY KEY (`maDanhSach`),
  UNIQUE KEY `uq_dstt_truong_ky` (`maTruongTHPT`,`maKyThi`),
  KEY `fk_dstt_kt` (`maKyThi`),
  KEY `fk_dstt_nd` (`nguoiTiepNhan`),
  CONSTRAINT `fk_dstt_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`),
  CONSTRAINT `fk_dstt_nd` FOREIGN KEY (`nguoiTiepNhan`) REFERENCES `nguoi_dung` (`maNguoiDung`),
  CONSTRAINT `fk_dstt_thpt` FOREIGN KEY (`maTruongTHPT`) REFERENCES `truong_thpt` (`maTruongTHPT`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `danh_sach_trung_tuyen`
--

LOCK TABLES `danh_sach_trung_tuyen` WRITE;
/*!40000 ALTER TABLE `danh_sach_trung_tuyen` DISABLE KEYS */;
INSERT INTO `danh_sach_trung_tuyen` VALUES ('DS26_01','THPT01','KT2026','Đã tiếp nhận','ND_THPT01','2026-06-25 09:00:00');
/*!40000 ALTER TABLE `danh_sach_trung_tuyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dia_diem_ky_thi`
--

DROP TABLE IF EXISTS `dia_diem_ky_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dia_diem_ky_thi` (
  `maDiaDiem` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  PRIMARY KEY (`maDiaDiem`,`maKyThi`),
  KEY `idx_ddkt_kythi` (`maKyThi`),
  CONSTRAINT `fk_ddkt_dd` FOREIGN KEY (`maDiaDiem`) REFERENCES `dia_diem_thi` (`maDiaDiem`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ddkt_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dia_diem_ky_thi`
--

LOCK TABLES `dia_diem_ky_thi` WRITE;
/*!40000 ALTER TABLE `dia_diem_ky_thi` DISABLE KEYS */;
INSERT INTO `dia_diem_ky_thi` VALUES ('DD01','KT2026'),('DD02','KT2026'),('DD03','KT2026'),('DD26_NGO_SI_LIEN','KT2026');
/*!40000 ALTER TABLE `dia_diem_ky_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dia_diem_thi`
--

DROP TABLE IF EXISTS `dia_diem_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dia_diem_thi` (
  `maDiaDiem` varchar(20) NOT NULL,
  `tenDiaDiem` varchar(150) NOT NULL,
  `diaChi` varchar(255) NOT NULL,
  `soPhongThi` int(11) NOT NULL,
  `sucChua` int(11) NOT NULL,
  `ghiChu` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maDiaDiem`),
  CONSTRAINT `chk_ddt_phong` CHECK (`soPhongThi` >= 0),
  CONSTRAINT `chk_ddt_succhua` CHECK (`sucChua` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dia_diem_thi`
--

LOCK TABLES `dia_diem_thi` WRITE;
/*!40000 ALTER TABLE `dia_diem_thi` DISABLE KEYS */;
INSERT INTO `dia_diem_thi` VALUES ('DD01','Điểm thi THCS Ngô Sĩ Liên','Tân Bình, TP.HCM',10,240,NULL),('DD02','Điểm thi THPT Bùi Thị Xuân','73 Bùi Thị Xuân, Quận 1, TP.HCM',4,96,'Điểm thi khu vực trung tâm'),('DD03','Điểm thi THPT Marie Curie','159 Nam Kỳ Khởi Nghĩa, Quận 3, TP.HCM',3,72,'Điểm thi dự phòng'),('DD26_NGO_SI_LIEN','Điểm thi THCS Ngô Sĩ Liên','Tân Bình, TP. Hồ Chí Minh',1,24,'Điểm thi tuyển sinh vào lớp 10 năm học 2026–2027');
/*!40000 ALTER TABLE `dia_diem_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diem_phuc_khao`
--

DROP TABLE IF EXISTS `diem_phuc_khao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `diem_phuc_khao` (
  `maDiemPhucKhao` varchar(20) NOT NULL,
  `maDiemThi` varchar(20) NOT NULL,
  `diemBanDau` decimal(4,2) NOT NULL,
  `diemPhucKhao` decimal(4,2) NOT NULL,
  `trangThai` varchar(30) NOT NULL,
  `nguoiThucHien` varchar(20) NOT NULL,
  `thoiGianCapNhat` datetime NOT NULL,
  `bienBanGiaiTrinh` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maDiemPhucKhao`),
  UNIQUE KEY `maDiemThi` (`maDiemThi`),
  KEY `fk_dpk_nd` (`nguoiThucHien`),
  CONSTRAINT `fk_dpk_dt` FOREIGN KEY (`maDiemThi`) REFERENCES `diem_thi` (`maDiemThi`),
  CONSTRAINT `fk_dpk_nd` FOREIGN KEY (`nguoiThucHien`) REFERENCES `nguoi_dung` (`maNguoiDung`),
  CONSTRAINT `chk_dpk_bd` CHECK (`diemBanDau` between 0 and 10),
  CONSTRAINT `chk_dpk_pk` CHECK (`diemPhucKhao` between 0 and 10)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diem_phuc_khao`
--

LOCK TABLES `diem_phuc_khao` WRITE;
/*!40000 ALTER TABLE `diem_phuc_khao` DISABLE KEYS */;
/*!40000 ALTER TABLE `diem_phuc_khao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diem_thi`
--

DROP TABLE IF EXISTS `diem_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `diem_thi` (
  `maDiemThi` varchar(20) NOT NULL,
  `maBaiThi` varchar(20) NOT NULL,
  `diem` decimal(4,2) NOT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Chưa chốt',
  `nguoiCapNhat` varchar(20) NOT NULL,
  `thoiGianCapNhat` datetime NOT NULL,
  `thoiGianChot` datetime DEFAULT NULL,
  PRIMARY KEY (`maDiemThi`),
  UNIQUE KEY `maBaiThi` (`maBaiThi`),
  KEY `fk_dt_nd` (`nguoiCapNhat`),
  CONSTRAINT `fk_dt_bt` FOREIGN KEY (`maBaiThi`) REFERENCES `bai_thi` (`maBaiThi`),
  CONSTRAINT `fk_dt_nd` FOREIGN KEY (`nguoiCapNhat`) REFERENCES `nguoi_dung` (`maNguoiDung`),
  CONSTRAINT `chk_dt_diem` CHECK (`diem` between 0 and 10)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diem_thi`
--

LOCK TABLES `diem_thi` WRITE;
/*!40000 ALTER TABLE `diem_thi` DISABLE KEYS */;
INSERT INTO `diem_thi` VALUES ('DT01','BT01',9.25,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT02','BT02',8.50,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT03','BT03',9.50,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT04','BT04',8.75,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT05','BT05',8.25,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT06','BT06',8.50,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT07','BT07',8.00,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT08','BT08',7.75,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT09','BT09',8.00,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT10','BT10',7.50,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT11','BT11',7.50,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT12','BT12',7.25,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT13','BT13',7.00,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT14','BT14',6.75,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT15','BT15',7.25,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT16','BT16',5.00,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT17','BT17',5.25,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT18','BT18',4.75,'Đã chốt','ND_SO01','2026-12-04 21:17:01','2026-12-04 21:17:01'),('DT26_01_A','BT26_01_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_01_T','BT26_01_T',9.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_01_V','BT26_01_V',9.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_02_A','BT26_02_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_02_T','BT26_02_T',8.75,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_02_V','BT26_02_V',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_03_A','BT26_03_A',7.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_03_T','BT26_03_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_03_V','BT26_03_V',9.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_04_A','BT26_04_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_04_T','BT26_04_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_04_V','BT26_04_V',8.75,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_05_A','BT26_05_A',7.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_05_T','BT26_05_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_05_V','BT26_05_V',8.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_06_A','BT26_06_A',7.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_06_T','BT26_06_T',7.75,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_06_V','BT26_06_V',0.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_07_A','BT26_07_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_07_T','BT26_07_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_07_V','BT26_07_V',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_08_A','BT26_08_A',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_08_T','BT26_08_T',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_08_V','BT26_08_V',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_09_A','BT26_09_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_09_T','BT26_09_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_09_V','BT26_09_V',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_10_A','BT26_10_A',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_10_T','BT26_10_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_10_V','BT26_10_V',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_11_A','BT26_11_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_11_T','BT26_11_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_11_V','BT26_11_V',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_12_A','BT26_12_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_12_T','BT26_12_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_12_V','BT26_12_V',9.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_13_A','BT26_13_A',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_13_T','BT26_13_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_13_V','BT26_13_V',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_14_A','BT26_14_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_14_T','BT26_14_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_14_V','BT26_14_V',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_15_A','BT26_15_A',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_15_T','BT26_15_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_15_V','BT26_15_V',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_16_A','BT26_16_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_16_T','BT26_16_T',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_16_V','BT26_16_V',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_17_A','BT26_17_A',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_17_T','BT26_17_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_17_V','BT26_17_V',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_18_A','BT26_18_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_18_T','BT26_18_T',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_18_V','BT26_18_V',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_19_A','BT26_19_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_19_T','BT26_19_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_19_V','BT26_19_V',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_20_A','BT26_20_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_20_T','BT26_20_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_20_V','BT26_20_V',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_21_A','BT26_21_A',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_21_T','BT26_21_T',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_21_V','BT26_21_V',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_22_A','BT26_22_A',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_22_T','BT26_22_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_22_V','BT26_22_V',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_23_A','BT26_23_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_23_T','BT26_23_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_23_V','BT26_23_V',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_24_A','BT26_24_A',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_24_T','BT26_24_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_24_V','BT26_24_V',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_25_A','BT26_25_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_25_T','BT26_25_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_25_V','BT26_25_V',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_26_A','BT26_26_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_26_T','BT26_26_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_26_V','BT26_26_V',9.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_27_A','BT26_27_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_27_T','BT26_27_T',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_27_V','BT26_27_V',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_28_A','BT26_28_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_28_T','BT26_28_T',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_28_V','BT26_28_V',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_29_A','BT26_29_A',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_29_T','BT26_29_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_29_V','BT26_29_V',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_30_A','BT26_30_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_30_T','BT26_30_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_30_V','BT26_30_V',9.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_31_A','BT26_31_A',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_31_T','BT26_31_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_31_V','BT26_31_V',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_32_A','BT26_32_A',6.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_32_T','BT26_32_T',7.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_32_V','BT26_32_V',0.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_33_A','BT26_33_A',7.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_33_T','BT26_33_T',6.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_33_V','BT26_33_V',0.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_34_A','BT26_34_A',5.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_34_T','BT26_34_T',7.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_34_V','BT26_34_V',0.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_35_A','BT26_35_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_35_T','BT26_35_T',6.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_35_V','BT26_35_V',0.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_36_A','BT26_36_A',6.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_36_T','BT26_36_T',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_36_V','BT26_36_V',0.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00');
/*!40000 ALTER TABLE `diem_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doi_tuong_uu_tien`
--

DROP TABLE IF EXISTS `doi_tuong_uu_tien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `doi_tuong_uu_tien` (
  `maDoiTuong` varchar(20) NOT NULL,
  `tenDoiTuong` varchar(150) NOT NULL,
  `mucUuTien` decimal(4,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`maDoiTuong`),
  CONSTRAINT `chk_dtut_muc` CHECK (`mucUuTien` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doi_tuong_uu_tien`
--

LOCK TABLES `doi_tuong_uu_tien` WRITE;
/*!40000 ALTER TABLE `doi_tuong_uu_tien` DISABLE KEYS */;
INSERT INTO `doi_tuong_uu_tien` VALUES ('UT00','Không ưu tiên',0.00),('UT01','Con thương binh, bệnh binh',1.50),('UT02','Dân tộc thiểu số / Vùng khó khăn',1.00);
/*!40000 ALTER TABLE `doi_tuong_uu_tien` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `he_xet_tuyen`
--

DROP TABLE IF EXISTS `he_xet_tuyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `he_xet_tuyen` (
  `maHeXetTuyen` varchar(20) NOT NULL,
  `tenHeXetTuyen` varchar(100) NOT NULL,
  `moTa` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maHeXetTuyen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `he_xet_tuyen`
--

LOCK TABLES `he_xet_tuyen` WRITE;
/*!40000 ALTER TABLE `he_xet_tuyen` DISABLE KEYS */;
INSERT INTO `he_xet_tuyen` VALUES ('HE_CHUYEN','Hệ Chuyên','Xét tuyển lớp 10 chuyên (Toán + Văn + Anh + Môn chuyên x2 + Ưu tiên)'),('HE_THUONG','Hệ Thường','Xét tuyển lớp 10 công lập đại trà (Toán + Văn + Anh + Ưu tiên)'),('HE_TICHHOP','Hệ Tích Hợp','Xét tuyển lớp 10 chương trình tiếng Anh tích hợp');
/*!40000 ALTER TABLE `he_xet_tuyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ho_so_du_thi`
--

DROP TABLE IF EXISTS `ho_so_du_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ho_so_du_thi` (
  `maHoSo` varchar(20) NOT NULL,
  `maThiSinh` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `ngayLap` date NOT NULL DEFAULT curdate(),
  `trangThai` varchar(30) NOT NULL DEFAULT 'Chờ duyệt',
  `ngayDuyet` date DEFAULT NULL,
  `ghiChu` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maHoSo`),
  UNIQUE KEY `uq_hs_ts_kt` (`maThiSinh`,`maKyThi`),
  KEY `fk_hs_kt` (`maKyThi`),
  CONSTRAINT `fk_hs_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`),
  CONSTRAINT `fk_hs_ts` FOREIGN KEY (`maThiSinh`) REFERENCES `thi_sinh` (`maThiSinh`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ho_so_du_thi`
--

LOCK TABLES `ho_so_du_thi` WRITE;
/*!40000 ALTER TABLE `ho_so_du_thi` DISABLE KEYS */;
INSERT INTO `ho_so_du_thi` VALUES ('HS01','TS01','KT2026','2026-05-10','Đã duyệt','2026-05-12',NULL),('HS02','TS02','KT2026','2026-05-10','Đã duyệt','2026-05-12',NULL),('HS03','TS03','KT2026','2026-05-11','Đã duyệt','2026-05-12',NULL),('HS04','TS04','KT2026','2026-05-11','Đã duyệt','2026-05-12',NULL),('HS05','TS05','KT2026','2026-05-11','Đã duyệt','2026-05-12',NULL),('HS06','TS06','KT2026','2026-05-11','Đã duyệt','2026-05-12',NULL),('HS26_01','TS26_01','KT2026','2026-05-10','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_02','TS26_02','KT2026','2026-05-10','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_03','TS26_03','KT2026','2026-05-11','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_04','TS26_04','KT2026','2026-05-11','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_05','TS26_05','KT2026','2026-05-11','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_06','TS26_06','KT2026','2026-05-11','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_07','TS26_07','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_08','TS26_08','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_09','TS26_09','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_10','TS26_10','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_11','TS26_11','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_12','TS26_12','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_13','TS26_13','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_14','TS26_14','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_15','TS26_15','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_16','TS26_16','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_17','TS26_17','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_18','TS26_18','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_19','TS26_19','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_20','TS26_20','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_21','TS26_21','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_22','TS26_22','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_23','TS26_23','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_24','TS26_24','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_25','TS26_25','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_26','TS26_26','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_27','TS26_27','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_28','TS26_28','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_29','TS26_29','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_30','TS26_30','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_31','TS26_31','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_32','TS26_32','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_33','TS26_33','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_34','TS26_34','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_35','TS26_35','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS26_36','TS26_36','KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'),('HS270101','TS270101','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270102','TS270102','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270103','TS270103','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270104','TS270104','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270105','TS270105','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270106','TS270106','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270107','TS270107','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270108','TS270108','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270109','TS270109','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270110','TS270110','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270111','TS270111','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270112','TS270112','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270113','TS270113','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270114','TS270114','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270115','TS270115','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270116','TS270116','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270117','TS270117','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270118','TS270118','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270119','TS270119','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270120','TS270120','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270201','TS270201','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270202','TS270202','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270203','TS270203','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270204','TS270204','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270205','TS270205','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270206','TS270206','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270207','TS270207','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270208','TS270208','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270209','TS270209','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270210','TS270210','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270211','TS270211','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270212','TS270212','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270213','TS270213','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270214','TS270214','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270215','TS270215','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270216','TS270216','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270217','TS270217','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270218','TS270218','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270219','TS270219','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270220','TS270220','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270301','TS270301','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270302','TS270302','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270303','TS270303','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270304','TS270304','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270305','TS270305','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270306','TS270306','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270307','TS270307','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270308','TS270308','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270309','TS270309','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270310','TS270310','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270311','TS270311','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270312','TS270312','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270313','TS270313','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270314','TS270314','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270315','TS270315','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270316','TS270316','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270317','TS270317','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270318','TS270318','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270319','TS270319','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270320','TS270320','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270401','TS270401','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270402','TS270402','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270403','TS270403','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270404','TS270404','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270405','TS270405','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270406','TS270406','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270407','TS270407','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270408','TS270408','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270409','TS270409','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270410','TS270410','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270411','TS270411','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270412','TS270412','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270413','TS270413','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270414','TS270414','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270415','TS270415','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270416','TS270416','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270417','TS270417','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270418','TS270418','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270419','TS270419','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027'),('HS270420','TS270420','KT2027','2026-12-04','Đã duyệt','2026-12-04','Dữ liệu kiểm thử KT2027');
/*!40000 ALTER TABLE `ho_so_du_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ho_so_nhap_hoc`
--

DROP TABLE IF EXISTS `ho_so_nhap_hoc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ho_so_nhap_hoc` (
  `maHoSoNhapHoc` varchar(20) NOT NULL,
  `maKetQua` varchar(20) NOT NULL,
  `tinhTrangHoSo` varchar(30) NOT NULL,
  `ngayNop` date DEFAULT NULL,
  `ghiChu` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maHoSoNhapHoc`),
  UNIQUE KEY `maKetQua` (`maKetQua`),
  CONSTRAINT `fk_hsnh_kq` FOREIGN KEY (`maKetQua`) REFERENCES `ket_qua_xet_tuyen` (`maKetQua`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ho_so_nhap_hoc`
--

LOCK TABLES `ho_so_nhap_hoc` WRITE;
/*!40000 ALTER TABLE `ho_so_nhap_hoc` DISABLE KEYS */;
INSERT INTO `ho_so_nhap_hoc` VALUES ('NH26_01','KQ26_01','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_02','KQ26_02','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_03','KQ26_03','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_04','KQ26_04','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_05','KQ26_05','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_07','KQ26_07','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_08','KQ26_08','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_09','KQ26_09','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_10','KQ26_10','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_11','KQ26_11','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_12','KQ26_12','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_13','KQ26_13','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_14','KQ26_14','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_15','KQ26_15','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_16','KQ26_16','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_17','KQ26_17','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_18','KQ26_18','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_19','KQ26_19','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_20','KQ26_20','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_21','KQ26_21','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_22','KQ26_22','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_23','KQ26_23','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_24','KQ26_24','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_25','KQ26_25','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_26','KQ26_26','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_27','KQ26_27','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_28','KQ26_28','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_29','KQ26_29','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_30','KQ26_30','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),('NH26_31','KQ26_31','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử');
/*!40000 ALTER TABLE `ho_so_nhap_hoc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoi_dong_ra_de_thi`
--

DROP TABLE IF EXISTS `hoi_dong_ra_de_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hoi_dong_ra_de_thi` (
  `maHoiDong` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `tenHoiDong` varchar(150) NOT NULL,
  `maMon` varchar(20) NOT NULL,
  `thoiGianThanhLap` date NOT NULL,
  `ghiChu` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maHoiDong`),
  UNIQUE KEY `uq_hd_exam` (`maHoiDong`,`maKyThi`),
  KEY `fk_hdrd_kt` (`maKyThi`),
  KEY `fk_hdrd_mon` (`maMon`),
  CONSTRAINT `fk_hdrd_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`),
  CONSTRAINT `fk_hdrd_mon` FOREIGN KEY (`maMon`) REFERENCES `mon_thi` (`maMon`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoi_dong_ra_de_thi`
--

LOCK TABLES `hoi_dong_ra_de_thi` WRITE;
/*!40000 ALTER TABLE `hoi_dong_ra_de_thi` DISABLE KEYS */;
/*!40000 ALTER TABLE `hoi_dong_ra_de_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ke_hoach_tuyen_sinh`
--

DROP TABLE IF EXISTS `ke_hoach_tuyen_sinh`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ke_hoach_tuyen_sinh` (
  `maKeHoach` varchar(20) NOT NULL,
  `namTuyenSinh` int(11) NOT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Dự kiến',
  `trangThaiCongHoSo` varchar(30) NOT NULL DEFAULT 'Đang mở',
  `trangThaiCongNguyenVong` varchar(30) NOT NULL DEFAULT 'Đang mở',
  `hanChotNguyenVong` datetime DEFAULT NULL,
  PRIMARY KEY (`maKeHoach`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ke_hoach_tuyen_sinh`
--

LOCK TABLES `ke_hoach_tuyen_sinh` WRITE;
/*!40000 ALTER TABLE `ke_hoach_tuyen_sinh` DISABLE KEYS */;
INSERT INTO `ke_hoach_tuyen_sinh` VALUES ('KH2026',2026,'Đã ban hành','Đang mở','Đang mở','2027-06-30 23:59:59'),('KH2027',2027,'Dự kiến','Đang mở','Đang mở','2027-06-30 23:59:59');
/*!40000 ALTER TABLE `ke_hoach_tuyen_sinh` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ket_qua_hoc_tap`
--

DROP TABLE IF EXISTS `ket_qua_hoc_tap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ket_qua_hoc_tap` (
  `maKetQuaHocTap` varchar(20) NOT NULL,
  `maThiSinh` varchar(20) NOT NULL,
  `namHoc` varchar(9) NOT NULL,
  `diemHocTap` decimal(5,2) DEFAULT NULL,
  `xepLoai` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`maKetQuaHocTap`),
  KEY `fk_kqht_ts` (`maThiSinh`),
  CONSTRAINT `fk_kqht_ts` FOREIGN KEY (`maThiSinh`) REFERENCES `thi_sinh` (`maThiSinh`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ket_qua_hoc_tap`
--

LOCK TABLES `ket_qua_hoc_tap` WRITE;
/*!40000 ALTER TABLE `ket_qua_hoc_tap` DISABLE KEYS */;
INSERT INTO `ket_qua_hoc_tap` VALUES ('KQHT01','TS01','2025-2026',9.10,'Giỏi'),('KQHT02','TS02','2025-2026',8.85,'Giỏi'),('KQHT03','TS03','2025-2026',8.40,'Giỏi'),('KQHT04','TS04','2025-2026',7.90,'Khá'),('KQHT05','TS05','2025-2026',7.50,'Khá'),('KQHT06','TS06','2025-2026',6.80,'Khá');
/*!40000 ALTER TABLE `ket_qua_hoc_tap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ket_qua_xet_tuyen`
--

DROP TABLE IF EXISTS `ket_qua_xet_tuyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ket_qua_xet_tuyen` (
  `maKetQua` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `maTruongTrungTuyen` varchar(20) DEFAULT NULL,
  `maQuyTac` varchar(20) NOT NULL,
  `tongDiemXetTuyen` decimal(5,2) NOT NULL,
  `nguyenVongTrungTuyen` int(11) DEFAULT NULL,
  `ketQua` varchar(30) NOT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Dự kiến',
  `nguoiPheDuyet` varchar(20) DEFAULT NULL,
  `thoiGianPheDuyet` datetime DEFAULT NULL,
  PRIMARY KEY (`maKetQua`),
  UNIQUE KEY `maHoSo` (`maHoSo`),
  KEY `fk_kqxt_thpt` (`maTruongTrungTuyen`),
  KEY `fk_kqxt_qt` (`maQuyTac`),
  KEY `fk_kqxt_nd` (`nguoiPheDuyet`),
  CONSTRAINT `fk_kqxt_hs` FOREIGN KEY (`maHoSo`) REFERENCES `ho_so_du_thi` (`maHoSo`),
  CONSTRAINT `fk_kqxt_nd` FOREIGN KEY (`nguoiPheDuyet`) REFERENCES `nguoi_dung` (`maNguoiDung`),
  CONSTRAINT `fk_kqxt_qt` FOREIGN KEY (`maQuyTac`) REFERENCES `quy_tac_xet_tuyen` (`maQuyTac`),
  CONSTRAINT `fk_kqxt_thpt` FOREIGN KEY (`maTruongTrungTuyen`) REFERENCES `truong_thpt` (`maTruongTHPT`),
  CONSTRAINT `chk_kqxt_nv` CHECK (`nguyenVongTrungTuyen` between 1 and 3 or `nguyenVongTrungTuyen` is null)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ket_qua_xet_tuyen`
--

LOCK TABLES `ket_qua_xet_tuyen` WRITE;
/*!40000 ALTER TABLE `ket_qua_xet_tuyen` DISABLE KEYS */;
INSERT INTO `ket_qua_xet_tuyen` VALUES ('KQ26_01','HS26_01','THPT01','QT26_2026',26.75,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_02','HS26_02','THPT01','QT26_2026',24.75,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_03','HS26_03','THPT01','QT26_2026',24.75,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_04','HS26_04','THPT01','QT26_2026',24.75,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_05','HS26_05','THPT01','QT26_2026',23.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_06','HS26_06',NULL,'QT26_2026',15.00,NULL,'Không trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_07','HS26_07','THPT01','QT26_2026',25.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_08','HS26_08','THPT01','QT26_2026',25.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_09','HS26_09','THPT01','QT26_2026',25.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_10','HS26_10','THPT01','QT26_2026',24.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_11','HS26_11','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_12','HS26_12','THPT01','QT26_2026',25.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_13','HS26_13','THPT01','QT26_2026',25.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_14','HS26_14','THPT01','QT26_2026',25.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_15','HS26_15','THPT01','QT26_2026',24.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_16','HS26_16','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_17','HS26_17','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_18','HS26_18','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_19','HS26_19','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_20','HS26_20','THPT01','QT26_2026',24.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_21','HS26_21','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_22','HS26_22','THPT01','QT26_2026',25.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_23','HS26_23','THPT01','QT26_2026',24.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_24','HS26_24','THPT01','QT26_2026',25.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_25','HS26_25','THPT01','QT26_2026',24.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_26','HS26_26','THPT01','QT26_2026',26.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_27','HS26_27','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_28','HS26_28','THPT01','QT26_2026',24.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_29','HS26_29','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_30','HS26_30','THPT01','QT26_2026',25.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_31','HS26_31','THPT01','QT26_2026',24.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_32','HS26_32',NULL,'QT26_2026',13.00,NULL,'Không trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_33','HS26_33',NULL,'QT26_2026',13.50,NULL,'Không trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_34','HS26_34',NULL,'QT26_2026',12.50,NULL,'Không trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_35','HS26_35',NULL,'QT26_2026',13.50,NULL,'Không trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),('KQ26_36','HS26_36',NULL,'QT26_2026',14.00,NULL,'Không trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00');
/*!40000 ALTER TABLE `ket_qua_xet_tuyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ky_thi`
--

DROP TABLE IF EXISTS `ky_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ky_thi` (
  `maKyThi` varchar(20) NOT NULL,
  `tenKyThi` varchar(150) NOT NULL,
  `ngayBatDau` date NOT NULL,
  `ngayKetThuc` date NOT NULL,
  `trangThai` varchar(30) NOT NULL,
  PRIMARY KEY (`maKyThi`),
  CONSTRAINT `chk_kt_ngay` CHECK (`ngayKetThuc` >= `ngayBatDau`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ky_thi`
--

LOCK TABLES `ky_thi` WRITE;
/*!40000 ALTER TABLE `ky_thi` DISABLE KEYS */;
INSERT INTO `ky_thi` VALUES ('KT2026','Kỳ thi Tuyển sinh lớp 10 THPT năm học 2026–2027','2026-06-06','2026-06-07','Đã kết thúc'),('KT2027','Kỳ thi Tuyển sinh lớp 10 THPT năm học 2027–2028','2027-06-05','2027-06-06','Đang chuẩn bị');
/*!40000 ALTER TABLE `ky_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mon_thi`
--

DROP TABLE IF EXISTS `mon_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mon_thi` (
  `maMon` varchar(20) NOT NULL,
  `tenMon` varchar(100) NOT NULL,
  PRIMARY KEY (`maMon`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mon_thi`
--

LOCK TABLES `mon_thi` WRITE;
/*!40000 ALTER TABLE `mon_thi` DISABLE KEYS */;
INSERT INTO `mon_thi` VALUES ('MON_ANH','Tiếng Anh'),('MON_TOAN','Toán'),('MON_VAN','Ngữ văn');
/*!40000 ALTER TABLE `mon_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoi_dung`
--

DROP TABLE IF EXISTS `nguoi_dung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nguoi_dung` (
  `maNguoiDung` varchar(20) NOT NULL,
  `tenDangNhap` varchar(100) NOT NULL,
  `matKhauHash` varchar(255) NOT NULL,
  `hoTen` varchar(100) NOT NULL,
  `trangThaiTaiKhoan` varchar(30) NOT NULL DEFAULT 'Hoạt động',
  `soLanDangNhapSai` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`maNguoiDung`),
  UNIQUE KEY `tenDangNhap` (`tenDangNhap`),
  CONSTRAINT `chk_nd_solansai` CHECK (`soLanDangNhapSai` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung`
--

LOCK TABLES `nguoi_dung` WRITE;
/*!40000 ALTER TABLE `nguoi_dung` DISABLE KEYS */;
INSERT INTO `nguoi_dung` VALUES ('ND270101','ts27_02_01','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Nguyễn Minh Khôi','Hoạt động',0),('ND270102','ts27_02_02','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Trần Minh Khôi','Hoạt động',0),('ND270103','ts27_02_03','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Lê Minh Khôi','Hoạt động',0),('ND270104','ts27_02_04','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phạm Minh Khôi','Hoạt động',0),('ND270105','ts27_02_05','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Hoàng Minh Khôi','Hoạt động',0),('ND270106','ts27_02_06','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Huỳnh Minh Khôi','Hoạt động',0),('ND270107','ts27_02_07','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phan Minh Khôi','Hoạt động',0),('ND270108','ts27_02_08','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Vũ Minh Khôi','Hoạt động',0),('ND270109','ts27_02_09','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Võ Minh Khôi','Hoạt động',0),('ND270110','ts27_02_10','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Đặng Minh Khôi','Hoạt động',0),('ND270111','ts27_02_11','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Nguyễn Ngọc Anh','Hoạt động',0),('ND270112','ts27_02_12','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Trần Ngọc Anh','Hoạt động',0),('ND270113','ts27_02_13','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Lê Ngọc Anh','Hoạt động',0),('ND270114','ts27_02_14','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phạm Ngọc Anh','Hoạt động',0),('ND270115','ts27_02_15','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Hoàng Ngọc Anh','Hoạt động',0),('ND270116','ts27_02_16','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Huỳnh Ngọc Anh','Hoạt động',0),('ND270117','ts27_02_17','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phan Ngọc Anh','Hoạt động',0),('ND270118','ts27_02_18','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Vũ Ngọc Anh','Hoạt động',0),('ND270119','ts27_02_19','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Võ Ngọc Anh','Hoạt động',0),('ND270120','ts27_02_20','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Đặng Ngọc Anh','Hoạt động',0),('ND270201','ts27_03_01','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Nguyễn Gia Bảo','Hoạt động',0),('ND270202','ts27_03_02','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Trần Gia Bảo','Hoạt động',0),('ND270203','ts27_03_03','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Lê Gia Bảo','Hoạt động',0),('ND270204','ts27_03_04','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phạm Gia Bảo','Hoạt động',0),('ND270205','ts27_03_05','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Hoàng Gia Bảo','Hoạt động',0),('ND270206','ts27_03_06','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Huỳnh Gia Bảo','Hoạt động',0),('ND270207','ts27_03_07','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phan Gia Bảo','Hoạt động',0),('ND270208','ts27_03_08','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Vũ Gia Bảo','Hoạt động',0),('ND270209','ts27_03_09','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Võ Gia Bảo','Hoạt động',0),('ND270210','ts27_03_10','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Đặng Gia Bảo','Hoạt động',0),('ND270211','ts27_03_11','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Nguyễn Thanh Trúc','Hoạt động',0),('ND270212','ts27_03_12','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Trần Thanh Trúc','Hoạt động',0),('ND270213','ts27_03_13','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Lê Thanh Trúc','Hoạt động',0),('ND270214','ts27_03_14','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phạm Thanh Trúc','Hoạt động',0),('ND270215','ts27_03_15','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Hoàng Thanh Trúc','Hoạt động',0),('ND270216','ts27_03_16','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Huỳnh Thanh Trúc','Hoạt động',0),('ND270217','ts27_03_17','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phan Thanh Trúc','Hoạt động',0),('ND270218','ts27_03_18','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Vũ Thanh Trúc','Hoạt động',0),('ND270219','ts27_03_19','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Võ Thanh Trúc','Hoạt động',0),('ND270220','ts27_03_20','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Đặng Thanh Trúc','Hoạt động',0),('ND270301','ts27_04_01','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Nguyễn Quốc Bảo','Hoạt động',0),('ND270302','ts27_04_02','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Trần Quốc Bảo','Hoạt động',0),('ND270303','ts27_04_03','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Lê Quốc Bảo','Hoạt động',0),('ND270304','ts27_04_04','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phạm Quốc Bảo','Hoạt động',0),('ND270305','ts27_04_05','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Hoàng Quốc Bảo','Hoạt động',0),('ND270306','ts27_04_06','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Huỳnh Quốc Bảo','Hoạt động',0),('ND270307','ts27_04_07','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phan Quốc Bảo','Hoạt động',0),('ND270308','ts27_04_08','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Vũ Quốc Bảo','Hoạt động',0),('ND270309','ts27_04_09','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Võ Quốc Bảo','Hoạt động',0),('ND270310','ts27_04_10','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Đặng Quốc Bảo','Hoạt động',0),('ND270311','ts27_04_11','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Nguyễn Khánh Linh','Hoạt động',0),('ND270312','ts27_04_12','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Trần Khánh Linh','Hoạt động',0),('ND270313','ts27_04_13','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Lê Khánh Linh','Hoạt động',0),('ND270314','ts27_04_14','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phạm Khánh Linh','Hoạt động',0),('ND270315','ts27_04_15','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Hoàng Khánh Linh','Hoạt động',0),('ND270316','ts27_04_16','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Huỳnh Khánh Linh','Hoạt động',0),('ND270317','ts27_04_17','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phan Khánh Linh','Hoạt động',0),('ND270318','ts27_04_18','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Vũ Khánh Linh','Hoạt động',0),('ND270319','ts27_04_19','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Võ Khánh Linh','Hoạt động',0),('ND270320','ts27_04_20','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Đặng Khánh Linh','Hoạt động',0),('ND270401','ts27_05_01','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Nguyễn Hoàng Nam','Hoạt động',0),('ND270402','ts27_05_02','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Trần Hoàng Nam','Hoạt động',0),('ND270403','ts27_05_03','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Lê Hoàng Nam','Hoạt động',0),('ND270404','ts27_05_04','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phạm Hoàng Nam','Hoạt động',0),('ND270405','ts27_05_05','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Hoàng Hoàng Nam','Hoạt động',0),('ND270406','ts27_05_06','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Huỳnh Hoàng Nam','Hoạt động',0),('ND270407','ts27_05_07','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phan Hoàng Nam','Hoạt động',0),('ND270408','ts27_05_08','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Vũ Hoàng Nam','Hoạt động',0),('ND270409','ts27_05_09','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Võ Hoàng Nam','Hoạt động',0),('ND270410','ts27_05_10','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Đặng Hoàng Nam','Hoạt động',0),('ND270411','ts27_05_11','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Nguyễn Bảo Ngọc','Hoạt động',0),('ND270412','ts27_05_12','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Trần Bảo Ngọc','Hoạt động',0),('ND270413','ts27_05_13','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Lê Bảo Ngọc','Hoạt động',0),('ND270414','ts27_05_14','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phạm Bảo Ngọc','Hoạt động',0),('ND270415','ts27_05_15','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Hoàng Bảo Ngọc','Hoạt động',0),('ND270416','ts27_05_16','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Huỳnh Bảo Ngọc','Hoạt động',0),('ND270417','ts27_05_17','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Phan Bảo Ngọc','Hoạt động',0),('ND270418','ts27_05_18','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Vũ Bảo Ngọc','Hoạt động',0),('ND270419','ts27_05_19','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Võ Bảo Ngọc','Hoạt động',0),('ND270420','ts27_05_20','$2y$12$niH5CzwvK1vO7uUzlEALIuk0YMUfzAynVASE6NLnKPVbh3/6yevdi','Đặng Bảo Ngọc','Hoạt động',0),('ND_M301','m3_ts01','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Nguyễn Minh Anh','Hoạt động',0),('ND_M302','m3_ts02','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Trần Quốc Bình','Hoạt động',0),('ND_M303','m3_ts03','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Lê Thị Chi','Hoạt động',0),('ND_M304','m3_ts04','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Phạm Đức Dũng','Hoạt động',0),('ND_M305','m3_ts05','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Võ Ngọc Hà','Hoạt động',0),('ND_M306','m3_ts06','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Đặng Gia Khang','Hoạt động',0),('ND_M307','m3_ts07','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Bùi Thanh Lam','Hoạt động',0),('ND_M308','m3_ts08','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Hoàng Nhật Minh','Hoạt động',0),('ND_M309','m3_ts09','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Ngô Bảo Ngọc','Hoạt động',0),('ND_M310','m3_ts10','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Đỗ Tấn Phát','Hoạt động',0),('ND_M311','m3_ts11','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Huỳnh Như Quỳnh','Hoạt động',0),('ND_M312','m3_ts12','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Phan Văn Sơn','Hoạt động',0),('ND_M4HT01','m4_hoidongthi','$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq','Cán bộ Hội đồng thi','Hoạt động',0),('ND_M4PK01','m4_phuckhao','$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq','Cán bộ Hội đồng phúc khảo','Hoạt động',0),('ND_M4TS01','m4_ts01','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Trần Gia Bảo (M4)','Hoạt động',0),('ND_M4TS02','m4_ts02','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Lê Ngọc Minh (M4)','Hoạt động',0),('ND_M4TS03','m4_ts03','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Phạm Thảo Vy (M4)','Hoạt động',0),('ND_M4TS04','m4_ts04','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Nguyễn Hải Đăng (M4)','Hoạt động',0),('ND_SO01','canbo_so','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Trần Huỳnh Minh Nhật (Sở GD&ĐT)','Hoạt động',0),('ND_THCS01','canbo_thcs','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Cán bộ Hồ sơ THCS Ngô Sĩ Liên','Hoạt động',0),('ND_THCS02','thcs_lequydon','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Cán bộ Hồ sơ THCS Lê Quý Đôn','Hoạt động',0),('ND_THPT01','canbo_thpt','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Cán bộ Tuyển sinh THPT Nguyễn Thượng Hiền','Hoạt động',0),('ND_THPT02','thpt_giadinh','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Cán bộ Tuyển sinh THPT Gia Định','Hoạt động',0),('ND_TS01','ts001','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Lê Minh Khôi','Hoạt động',0),('ND_TS02','ts002','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Nguyễn Ngọc Bảo Trân','Hoạt động',0),('ND_TS03','ts003','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Phạm Gia Huy','Hoạt động',0),('ND_TS04','ts004','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Võ Hoàng Yến','Hoạt động',0),('ND_TS05','ts005','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Đặng Quốc Bảo','Hoạt động',0),('ND_TS06','ts006','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Hoàng Thảo Vy','Hoạt động',0),('ND_TS26_01','ts26_01','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Lê Minh Khôi','Hoạt động',0),('ND_TS26_02','ts26_02','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Ngọc Bảo Trân','Hoạt động',0),('ND_TS26_03','ts26_03','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Phạm Gia Huy','Hoạt động',0),('ND_TS26_04','ts26_04','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Võ Hoàng Yến','Hoạt động',0),('ND_TS26_05','ts26_05','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Đặng Quốc Bảo','Hoạt động',0),('ND_TS26_06','ts26_06','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Hoàng Thảo Vy','Hoạt động',0),('ND_TS26_07','ts26_07','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Hoàng An','Hoạt động',0),('ND_TS26_08','ts26_08','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Trần Ngọc Anh','Hoạt động',0),('ND_TS26_09','ts26_09','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Lê Gia Bảo','Hoạt động',0),('ND_TS26_10','ts26_10','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Phạm Minh Châu','Hoạt động',0),('ND_TS26_11','ts26_11','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Võ Thanh Duy','Hoạt động',0),('ND_TS26_12','ts26_12','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Quỳnh Giao','Hoạt động',0),('ND_TS26_13','ts26_13','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Đặng Hoàng Long','Hoạt động',0),('ND_TS26_14','ts26_14','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Bùi Thảo My','Hoạt động',0),('ND_TS26_15','ts26_15','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Phan Quốc Nam','Hoạt động',0),('ND_TS26_16','ts26_16','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Trần Minh Ngọc','Hoạt động',0),('ND_TS26_17','ts26_17','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Đỗ Khánh Phương','Hoạt động',0),('ND_TS26_18','ts26_18','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Huỳnh Gia Phúc','Hoạt động',0),('ND_TS26_19','ts26_19','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Nhật Quang','Hoạt động',0),('ND_TS26_20','ts26_20','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Lê Hoài Thương','Hoạt động',0),('ND_TS26_21','ts26_21','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Phạm Đức Tín','Hoạt động',0),('ND_TS26_22','ts26_22','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Vũ Ngọc Uyên','Hoạt động',0),('ND_TS26_23','ts26_23','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Trần Anh Vũ','Hoạt động',0),('ND_TS26_24','ts26_24','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Bảo Yến','Hoạt động',0),('ND_TS26_25','ts26_25','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Đinh Minh Khang','Hoạt động',0),('ND_TS26_26','ts26_26','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Mai Hà Linh','Hoạt động',0),('ND_TS26_27','ts26_27','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Tuấn Minh','Hoạt động',0),('ND_TS26_28','ts26_28','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Lâm Thùy Nhi','Hoạt động',0),('ND_TS26_29','ts26_29','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Phạm Quang Phúc','Hoạt động',0),('ND_TS26_30','ts26_30','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Tường Vy','Hoạt động',0),('ND_TS26_31','ts26_31','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Võ Đức Anh','Hoạt động',0),('ND_TS26_32','ts26_32','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Trần Đức Bình','Hoạt động',0),('ND_TS26_33','ts26_33','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Lê Thị Cẩm','Hoạt động',0),('ND_TS26_34','ts26_34','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Thanh Dũng','Hoạt động',0),('ND_TS26_35','ts26_35','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Phạm Mai Hương','Hoạt động',0),('ND_TS26_36','ts26_36','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Đỗ Anh Kiệt','Hoạt động',0);
/*!40000 ALTER TABLE `nguoi_dung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoi_dung_truong_thcs`
--

DROP TABLE IF EXISTS `nguoi_dung_truong_thcs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nguoi_dung_truong_thcs` (
  `maNguoiDung` varchar(20) NOT NULL,
  `maTruongTHCS` varchar(20) NOT NULL,
  PRIMARY KEY (`maNguoiDung`),
  KEY `fk_ndthcs_thcs` (`maTruongTHCS`),
  CONSTRAINT `fk_ndthcs_nd` FOREIGN KEY (`maNguoiDung`) REFERENCES `nguoi_dung` (`maNguoiDung`),
  CONSTRAINT `fk_ndthcs_thcs` FOREIGN KEY (`maTruongTHCS`) REFERENCES `truong_thcs` (`maTruongTHCS`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung_truong_thcs`
--

LOCK TABLES `nguoi_dung_truong_thcs` WRITE;
/*!40000 ALTER TABLE `nguoi_dung_truong_thcs` DISABLE KEYS */;
INSERT INTO `nguoi_dung_truong_thcs` VALUES ('ND_THCS01','THCS01'),('ND_THCS02','THCS02');
/*!40000 ALTER TABLE `nguoi_dung_truong_thcs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoi_dung_truong_thpt`
--

DROP TABLE IF EXISTS `nguoi_dung_truong_thpt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nguoi_dung_truong_thpt` (
  `maNguoiDung` varchar(20) NOT NULL,
  `maTruongTHPT` varchar(20) NOT NULL,
  PRIMARY KEY (`maNguoiDung`),
  KEY `fk_ndtt_thpt` (`maTruongTHPT`),
  CONSTRAINT `fk_ndtt_nd` FOREIGN KEY (`maNguoiDung`) REFERENCES `nguoi_dung` (`maNguoiDung`),
  CONSTRAINT `fk_ndtt_thpt` FOREIGN KEY (`maTruongTHPT`) REFERENCES `truong_thpt` (`maTruongTHPT`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung_truong_thpt`
--

LOCK TABLES `nguoi_dung_truong_thpt` WRITE;
/*!40000 ALTER TABLE `nguoi_dung_truong_thpt` DISABLE KEYS */;
INSERT INTO `nguoi_dung_truong_thpt` VALUES ('ND_THPT01','THPT01'),('ND_THPT02','THPT02');
/*!40000 ALTER TABLE `nguoi_dung_truong_thpt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoi_dung_vai_tro`
--

DROP TABLE IF EXISTS `nguoi_dung_vai_tro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nguoi_dung_vai_tro` (
  `maNguoiDung` varchar(20) NOT NULL,
  `maVaiTro` varchar(20) NOT NULL,
  PRIMARY KEY (`maNguoiDung`,`maVaiTro`),
  KEY `fk_ndvt_vt` (`maVaiTro`),
  CONSTRAINT `fk_ndvt_nd` FOREIGN KEY (`maNguoiDung`) REFERENCES `nguoi_dung` (`maNguoiDung`),
  CONSTRAINT `fk_ndvt_vt` FOREIGN KEY (`maVaiTro`) REFERENCES `vai_tro` (`maVaiTro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung_vai_tro`
--

LOCK TABLES `nguoi_dung_vai_tro` WRITE;
/*!40000 ALTER TABLE `nguoi_dung_vai_tro` DISABLE KEYS */;
INSERT INTO `nguoi_dung_vai_tro` VALUES ('ND270101','VT_TS'),('ND270102','VT_TS'),('ND270103','VT_TS'),('ND270104','VT_TS'),('ND270105','VT_TS'),('ND270106','VT_TS'),('ND270107','VT_TS'),('ND270108','VT_TS'),('ND270109','VT_TS'),('ND270110','VT_TS'),('ND270111','VT_TS'),('ND270112','VT_TS'),('ND270113','VT_TS'),('ND270114','VT_TS'),('ND270115','VT_TS'),('ND270116','VT_TS'),('ND270117','VT_TS'),('ND270118','VT_TS'),('ND270119','VT_TS'),('ND270120','VT_TS'),('ND270201','VT_TS'),('ND270202','VT_TS'),('ND270203','VT_TS'),('ND270204','VT_TS'),('ND270205','VT_TS'),('ND270206','VT_TS'),('ND270207','VT_TS'),('ND270208','VT_TS'),('ND270209','VT_TS'),('ND270210','VT_TS'),('ND270211','VT_TS'),('ND270212','VT_TS'),('ND270213','VT_TS'),('ND270214','VT_TS'),('ND270215','VT_TS'),('ND270216','VT_TS'),('ND270217','VT_TS'),('ND270218','VT_TS'),('ND270219','VT_TS'),('ND270220','VT_TS'),('ND270301','VT_TS'),('ND270302','VT_TS'),('ND270303','VT_TS'),('ND270304','VT_TS'),('ND270305','VT_TS'),('ND270306','VT_TS'),('ND270307','VT_TS'),('ND270308','VT_TS'),('ND270309','VT_TS'),('ND270310','VT_TS'),('ND270311','VT_TS'),('ND270312','VT_TS'),('ND270313','VT_TS'),('ND270314','VT_TS'),('ND270315','VT_TS'),('ND270316','VT_TS'),('ND270317','VT_TS'),('ND270318','VT_TS'),('ND270319','VT_TS'),('ND270320','VT_TS'),('ND270401','VT_TS'),('ND270402','VT_TS'),('ND270403','VT_TS'),('ND270404','VT_TS'),('ND270405','VT_TS'),('ND270406','VT_TS'),('ND270407','VT_TS'),('ND270408','VT_TS'),('ND270409','VT_TS'),('ND270410','VT_TS'),('ND270411','VT_TS'),('ND270412','VT_TS'),('ND270413','VT_TS'),('ND270414','VT_TS'),('ND270415','VT_TS'),('ND270416','VT_TS'),('ND270417','VT_TS'),('ND270418','VT_TS'),('ND270419','VT_TS'),('ND270420','VT_TS'),('ND_M4HT01','VT_HDT'),('ND_M4PK01','VT_HDPK'),('ND_M4TS01','VT_TS'),('ND_M4TS02','VT_TS'),('ND_M4TS03','VT_TS'),('ND_M4TS04','VT_TS'),('ND_SO01','VT_SO'),('ND_THCS01','VT_THCS'),('ND_THCS02','VT_THCS'),('ND_THPT01','VT_THPT'),('ND_THPT02','VT_THPT'),('ND_TS01','VT_TS'),('ND_TS02','VT_TS'),('ND_TS03','VT_TS'),('ND_TS04','VT_TS'),('ND_TS05','VT_TS'),('ND_TS06','VT_TS'),('ND_TS26_01','VT_TS'),('ND_TS26_02','VT_TS'),('ND_TS26_03','VT_TS'),('ND_TS26_04','VT_TS'),('ND_TS26_05','VT_TS'),('ND_TS26_06','VT_TS'),('ND_TS26_07','VT_TS'),('ND_TS26_08','VT_TS'),('ND_TS26_09','VT_TS'),('ND_TS26_10','VT_TS'),('ND_TS26_11','VT_TS'),('ND_TS26_12','VT_TS'),('ND_TS26_13','VT_TS'),('ND_TS26_14','VT_TS'),('ND_TS26_15','VT_TS'),('ND_TS26_16','VT_TS'),('ND_TS26_17','VT_TS'),('ND_TS26_18','VT_TS'),('ND_TS26_19','VT_TS'),('ND_TS26_20','VT_TS'),('ND_TS26_21','VT_TS'),('ND_TS26_22','VT_TS'),('ND_TS26_23','VT_TS'),('ND_TS26_24','VT_TS'),('ND_TS26_25','VT_TS'),('ND_TS26_26','VT_TS'),('ND_TS26_27','VT_TS'),('ND_TS26_28','VT_TS'),('ND_TS26_29','VT_TS'),('ND_TS26_30','VT_TS'),('ND_TS26_31','VT_TS'),('ND_TS26_32','VT_TS'),('ND_TS26_33','VT_TS'),('ND_TS26_34','VT_TS'),('ND_TS26_35','VT_TS'),('ND_TS26_36','VT_TS');
/*!40000 ALTER TABLE `nguoi_dung_vai_tro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguyen_vong`
--

DROP TABLE IF EXISTS `nguyen_vong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nguyen_vong` (
  `maNguyenVong` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `maTruongTHPT` varchar(20) NOT NULL,
  `maHeXetTuyen` varchar(20) NOT NULL,
  `thuTuUuTien` int(11) NOT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Chưa xác nhận',
  `thoiGianXacNhan` datetime DEFAULT NULL,
  `thoiGianCapNhat` datetime DEFAULT NULL,
  PRIMARY KEY (`maNguyenVong`),
  KEY `fk_nv_hs` (`maHoSo`),
  KEY `fk_nv_thpt` (`maTruongTHPT`),
  KEY `fk_nv_he` (`maHeXetTuyen`),
  CONSTRAINT `fk_nv_he` FOREIGN KEY (`maHeXetTuyen`) REFERENCES `he_xet_tuyen` (`maHeXetTuyen`),
  CONSTRAINT `fk_nv_hs` FOREIGN KEY (`maHoSo`) REFERENCES `ho_so_du_thi` (`maHoSo`),
  CONSTRAINT `fk_nv_thpt` FOREIGN KEY (`maTruongTHPT`) REFERENCES `truong_thpt` (`maTruongTHPT`),
  CONSTRAINT `chk_nv_thutu` CHECK (`thuTuUuTien` between 1 and 3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguyen_vong`
--

LOCK TABLES `nguyen_vong` WRITE;
/*!40000 ALTER TABLE `nguyen_vong` DISABLE KEYS */;
INSERT INTO `nguyen_vong` VALUES ('NV01','HS01','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 08:30:00',NULL),('NV02','HS01','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 08:30:00',NULL),('NV03','HS02','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 09:00:00',NULL),('NV04','HS02','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 09:00:00',NULL),('NV05','HS03','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 09:15:00',NULL),('NV06','HS03','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 09:15:00',NULL),('NV07','HS04','THPT02','HE_THUONG',1,'Đã xác nhận','2026-05-15 10:00:00',NULL),('NV08','HS04','THPT03','HE_THUONG',2,'Đã xác nhận','2026-05-15 10:00:00',NULL),('NV09','HS05','THPT03','HE_THUONG',1,'Đã xác nhận','2026-05-15 10:20:00',NULL),('NV10','HS06','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 11:00:00',NULL),('NV26_01_1','HS26_01','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 08:30:00','2026-05-15 08:30:00'),('NV26_01_2','HS26_01','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 08:30:00','2026-05-15 08:30:00'),('NV26_02_1','HS26_02','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 09:00:00','2026-05-15 09:00:00'),('NV26_02_2','HS26_02','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 09:00:00','2026-05-15 09:00:00'),('NV26_03_1','HS26_03','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 09:15:00','2026-05-15 09:15:00'),('NV26_03_2','HS26_03','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 09:15:00','2026-05-15 09:15:00'),('NV26_04_1','HS26_04','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 10:00:00','2026-05-15 10:00:00'),('NV26_04_2','HS26_04','THPT03','HE_THUONG',2,'Đã xác nhận','2026-05-15 10:00:00','2026-05-15 10:00:00'),('NV26_05_1','HS26_05','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 10:20:00','2026-05-15 10:20:00'),('NV26_06_1','HS26_06','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 11:00:00','2026-05-15 11:00:00'),('NV26_07_1','HS26_07','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_07_2','HS26_07','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_08_1','HS26_08','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_08_2','HS26_08','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_09_1','HS26_09','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_09_2','HS26_09','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_10_1','HS26_10','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_10_2','HS26_10','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_11_1','HS26_11','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_11_2','HS26_11','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_12_1','HS26_12','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_12_2','HS26_12','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_13_1','HS26_13','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_13_2','HS26_13','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_14_1','HS26_14','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_14_2','HS26_14','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_15_1','HS26_15','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_15_2','HS26_15','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_16_1','HS26_16','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_16_2','HS26_16','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_17_1','HS26_17','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_17_2','HS26_17','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_18_1','HS26_18','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_18_2','HS26_18','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_19_1','HS26_19','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_19_2','HS26_19','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_20_1','HS26_20','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_20_2','HS26_20','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_21_1','HS26_21','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_21_2','HS26_21','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_22_1','HS26_22','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_22_2','HS26_22','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_23_1','HS26_23','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_23_2','HS26_23','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_24_1','HS26_24','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_24_2','HS26_24','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_25_1','HS26_25','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_25_2','HS26_25','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_26_1','HS26_26','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_26_2','HS26_26','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_27_1','HS26_27','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_27_2','HS26_27','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_28_1','HS26_28','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_28_2','HS26_28','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_29_1','HS26_29','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_29_2','HS26_29','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_30_1','HS26_30','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_30_2','HS26_30','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_31_1','HS26_31','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_31_2','HS26_31','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_32_1','HS26_32','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_33_1','HS26_33','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_34_1','HS26_34','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_35_1','HS26_35','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV26_36_1','HS26_36','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'),('NV2701011','HS270101','HCM79_004','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701012','HS270101','HCM79_006','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701013','HS270101','HCM79_008','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701021','HS270102','HCM79_009','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701022','HS270102','HCM79_010','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701023','HS270102','HCM79_012','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701031','HS270103','HCM79_013','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701032','HS270103','HCM79_014','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701033','HS270103','HCM79_015','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701041','HS270104','HCM79_016','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701042','HS270104','HCM79_017','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701043','HS270104','HCM79_018','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701051','HS270105','HCM79_020','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701052','HS270105','HCM79_021','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701053','HS270105','HCM79_023','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701061','HS270106','HCM79_024','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701062','HS270106','HCM79_025','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701063','HS270106','HCM79_026','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701071','HS270107','HCM79_027','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701072','HS270107','HCM79_030','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701073','HS270107','HCM79_033','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701081','HS270108','HCM79_034','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701082','HS270108','HCM79_035','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701083','HS270108','HCM79_036','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701091','HS270109','HCM79_037','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701092','HS270109','HCM79_039','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701093','HS270109','HCM79_040','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701101','HS270110','HCM79_041','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701102','HS270110','HCM79_043','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701103','HS270110','HCM79_044','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701111','HS270111','HCM79_045','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701112','HS270111','HCM79_047','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701113','HS270111','HCM79_048','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701121','HS270112','HCM79_049','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701122','HS270112','HCM79_050','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701123','HS270112','HCM79_051','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701131','HS270113','HCM79_052','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701132','HS270113','HCM79_054','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701133','HS270113','HCM79_055','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701141','HS270114','HCM79_056','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701142','HS270114','HCM79_059','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701143','HS270114','HCM79_060','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701151','HS270115','HCM79_061','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701152','HS270115','HCM79_062','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701153','HS270115','HCM79_063','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701161','HS270116','HCM79_064','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701162','HS270116','HCM79_065','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701163','HS270116','HCM79_067','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701171','HS270117','HCM79_068','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701172','HS270117','HCM79_070','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701173','HS270117','HCM79_072','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701181','HS270118','HCM79_073','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701182','HS270118','HCM79_074','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701183','HS270118','HCM79_075','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701191','HS270119','HCM79_076','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701192','HS270119','HCM79_082','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701193','HS270119','HCM79_164','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701201','HS270120','HCM79_166','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701202','HS270120','HCM79_172','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2701203','HS270120','HCM79_177','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702011','HS270201','HCM79_179','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702012','HS270201','HCM79_181','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702013','HS270201','HCM79_187','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702021','HS270202','HCM79_191','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702022','HS270202','HCM79_193','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702023','HS270202','HCM79_205','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702031','HS270203','HCM79_215','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702032','HS270203','HCM79_220','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702033','HS270203','HCM79_223','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702041','HS270204','HCM79_225','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702042','HS270204','HCM79_226','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702043','HS270204','HCM79_228','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702051','HS270205','HCM79_230','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702052','HS270205','HCM79_233','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702053','HS270205','HCM79_235','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702061','HS270206','HCM79_236','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702062','HS270206','HCM79_237','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702063','HS270206','HCM79_238','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702071','HS270207','HCM79_239','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702072','HS270207','HCM79_249','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702073','HS270207','HCM79_401','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702081','HS270208','HCM79_402','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702082','HS270208','HCM79_407','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702083','HS270208','HCM79_414','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702091','HS270209','HCM79_415','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702092','HS270209','HCM79_416','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702093','HS270209','HCM79_419','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702101','HS270210','HCM79_434','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702102','HS270210','HCM79_436','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702103','HS270210','HCM79_438','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702111','HS270211','HCM79_439','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702112','HS270211','HCM79_440','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702113','HS270211','HCM79_441','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702121','HS270212','HCM79_702','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702122','HS270212','HCM79_703','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702123','HS270212','HCM79_705','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702131','HS270213','HCM79_707','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702132','HS270213','HCM79_709','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702133','HS270213','HCM79_710','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702141','HS270214','HCM79_730','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702142','HS270214','HCM79_731','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702143','HS270214','HCM79_732','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702151','HS270215','HCM79_733','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702152','HS270215','HCM79_734','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702153','HS270215','HCM79_735','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702161','HS270216','HCM79_740','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702162','HS270216','HCM79_745','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702163','HS270216','HCM79_760','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702171','HS270217','HCM79_X_AN_NGHIA','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702172','HS270217','HCM79_X_AN_NHON_TAY','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702173','HS270217','HCM79_X_BA_DIEM','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702181','HS270218','HCM79_X_BINH_AN','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702182','HS270218','HCM79_X_BINH_CHANH','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702183','HS270218','HCM79_X_CAN_THANH','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702191','HS270219','HCM79_X_CU_CHI','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702192','HS270219','HCM79_X_DA_PHUOC','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702193','HS270219','HCM79_X_DI_AN','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702201','HS270220','HCM79_X_DUONG_VAN_DU','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702202','HS270220','HCM79_X_HOA_HOI','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2702203','HS270220','HCM79_X_HO_THI_BI','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703011','HS270301','HCM79_X_LE_MINH_XUAN','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703012','HS270301','HCM79_X_LONG_THOI','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703013','HS270301','HCM79_X_NGO_QUYEN_BR','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703021','HS270302','HCM79_X_NGUYEN_AN_NI','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703022','HS270302','HCM79_X_NGUYEN_BINH_','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703023','HS270302','HCM79_X_NGUYEN_DINH_','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703031','HS270303','HCM79_X_NGUYEN_DU_BR','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703032','HS270303','HCM79_X_NGUYEN_HUU_C','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703033','HS270303','HCM79_X_NGUYEN_HUU_T','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703041','HS270304','HCM79_X_NGUYEN_KHUYE','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703042','HS270304','HCM79_X_NGUYEN_THI_M','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703043','HS270304','HCM79_X_NGUYEN_TRAI_','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703051','HS270305','HCM79_X_NGUYEN_VAN_C','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703052','HS270305','HCM79_X_PHAM_VAN_SAN','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703053','HS270305','HCM79_X_PHONG_PHU','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703061','HS270306','HCM79_X_PHUOC_KIEN','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703062','HS270306','HCM79_X_QUANG_TRUNG','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703063','HS270306','HCM79_X_TAN_THONG_HO','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703071','HS270307','HCM79_X_TAN_TUC','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703072','HS270307','HCM79_X_THANH_AN','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703073','HS270307','HCM79_X_TRAN_PHU_BR','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703081','HS270308','HCM79_X_TRAN_VAN_ON','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703082','HS270308','HCM79_X_TRINH_HOAI_D','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703083','HS270308','HCM79_X_TRUNG_LAP','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703091','HS270309','HCM79_X_TRUNG_PHU','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703092','HS270309','HCM79_004','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703093','HS270309','HCM79_006','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703101','HS270310','HCM79_008','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703102','HS270310','HCM79_009','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703103','HS270310','HCM79_010','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703111','HS270311','HCM79_012','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703112','HS270311','HCM79_013','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703113','HS270311','HCM79_014','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703121','HS270312','HCM79_015','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703122','HS270312','HCM79_016','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703123','HS270312','HCM79_017','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703131','HS270313','HCM79_018','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703132','HS270313','HCM79_020','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703133','HS270313','HCM79_021','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703141','HS270314','HCM79_023','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703142','HS270314','HCM79_024','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703143','HS270314','HCM79_025','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703151','HS270315','HCM79_026','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703152','HS270315','HCM79_027','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703153','HS270315','HCM79_030','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703161','HS270316','HCM79_033','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703162','HS270316','HCM79_034','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703163','HS270316','HCM79_035','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703171','HS270317','HCM79_036','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703172','HS270317','HCM79_037','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703173','HS270317','HCM79_039','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703181','HS270318','HCM79_040','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703182','HS270318','HCM79_041','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703183','HS270318','HCM79_043','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703191','HS270319','HCM79_044','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703192','HS270319','HCM79_045','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703193','HS270319','HCM79_047','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703201','HS270320','HCM79_048','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703202','HS270320','HCM79_049','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2703203','HS270320','HCM79_050','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704011','HS270401','HCM79_051','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704012','HS270401','HCM79_052','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704013','HS270401','HCM79_054','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704021','HS270402','HCM79_055','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704022','HS270402','HCM79_056','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704023','HS270402','HCM79_059','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704031','HS270403','HCM79_060','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704032','HS270403','HCM79_061','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704033','HS270403','HCM79_062','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704041','HS270404','HCM79_063','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704042','HS270404','HCM79_064','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704043','HS270404','HCM79_065','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704051','HS270405','HCM79_067','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704052','HS270405','HCM79_068','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704053','HS270405','HCM79_070','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704061','HS270406','HCM79_072','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704062','HS270406','HCM79_073','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704063','HS270406','HCM79_074','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704071','HS270407','HCM79_075','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704072','HS270407','HCM79_076','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704073','HS270407','HCM79_082','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704081','HS270408','HCM79_164','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704082','HS270408','HCM79_166','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704083','HS270408','HCM79_172','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704091','HS270409','HCM79_177','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704092','HS270409','HCM79_179','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704093','HS270409','HCM79_181','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704101','HS270410','HCM79_187','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704102','HS270410','HCM79_191','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704103','HS270410','HCM79_193','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704111','HS270411','HCM79_205','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704112','HS270411','HCM79_215','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704113','HS270411','HCM79_220','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704121','HS270412','HCM79_223','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704122','HS270412','HCM79_225','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704123','HS270412','HCM79_226','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704131','HS270413','HCM79_228','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704132','HS270413','HCM79_230','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704133','HS270413','HCM79_233','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704141','HS270414','HCM79_235','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704142','HS270414','HCM79_236','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704143','HS270414','HCM79_237','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704151','HS270415','HCM79_238','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704152','HS270415','HCM79_239','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704153','HS270415','HCM79_249','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704161','HS270416','HCM79_401','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704162','HS270416','HCM79_402','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704163','HS270416','HCM79_407','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704171','HS270417','HCM79_414','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704172','HS270417','HCM79_415','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704173','HS270417','HCM79_416','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704181','HS270418','HCM79_419','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704182','HS270418','HCM79_434','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704183','HS270418','HCM79_436','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704191','HS270419','HCM79_438','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704192','HS270419','HCM79_439','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704193','HS270419','HCM79_440','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704201','HS270420','HCM79_441','HE_THUONG',1,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704202','HS270420','HCM79_702','HE_THUONG',2,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16'),('NV2704203','HS270420','HCM79_703','HE_THUONG',3,'Đã xác nhận','2026-12-04 23:20:16','2026-12-04 23:20:16');
/*!40000 ALTER TABLE `nguyen_vong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nhan_su`
--

DROP TABLE IF EXISTS `nhan_su`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nhan_su` (
  `maNhanSu` varchar(20) NOT NULL,
  `hoTen` varchar(100) NOT NULL,
  `ngaySinh` date DEFAULT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `loaiNhanSu` varchar(30) NOT NULL DEFAULT 'Giám thị',
  `chuyenMon` varchar(100) DEFAULT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Chưa phân công',
  PRIMARY KEY (`maNhanSu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nhan_su`
--

LOCK TABLES `nhan_su` WRITE;
/*!40000 ALTER TABLE `nhan_su` DISABLE KEYS */;
INSERT INTO `nhan_su` VALUES ('NS01','Nguyễn Văn Minh','1985-03-15','0901234561','minh.nv@sgddt.edu.vn','Giám thị','Toán','Đã phân công'),('NS02','Trần Thị Hoa','1988-07-20','0901234562','hoa.tt@sgddt.edu.vn','Giám thị','Ngữ văn','Đã phân công'),('NS03','Lê Hoàng Nam','1982-11-10','0901234563','nam.lh@sgddt.edu.vn','Giám thị','Tiếng Anh','Chưa phân công'),('NS04','Phạm Thị Lan','1990-05-25','0901234564','lan.pt@sgddt.edu.vn','Giám thị','Vật lý','Chưa phân công'),('NS05','Võ Quốc Huy','1987-09-12','0901234565','huy.vq@sgddt.edu.vn','Giám thị','Hóa học','Chưa phân công'),('NS06','Đặng Thị Mai','1986-01-18','0901234566','mai.dt@sgddt.edu.vn','Giám thị','Sinh học','Chưa phân công'),('NS07','Nguyễn Thị Ngọc','1989-04-22','0901234567','ngoc.nt@sgddt.edu.vn','Giám thị','Lịch sử','Chưa phân công'),('NS08','Trần Quốc Bảo','1984-08-30','0901234568','bao.tq@sgddt.edu.vn','Giám thị','Địa lý','Chưa phân công'),('NS09','PGS.TS. Phạm Minh Tuấn','1978-02-14','0912345001','tuan.pm@sgddt.edu.vn','Cán bộ ra đề','Toán','Đang hoạt động'),('NS10','TS. Lê Thu Hà','1980-06-19','0912345002','ha.lt@sgddt.edu.vn','Cán bộ ra đề','Ngữ văn','Đang hoạt động'),('NS11','ThS. Huỳnh Thanh Phong','1983-09-08','0912345003','phong.ht@sgddt.edu.vn','Cán bộ ra đề','Tiếng Anh','Đang hoạt động'),('NS12','ThS. Nguyễn Thị Kim Chi','1981-12-11','0912345004','chi.ntk@sgddt.edu.vn','Cả hai','Toán','Chưa phân công');
/*!40000 ALTER TABLE `nhan_su` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nhan_su_ky_thi`
--

DROP TABLE IF EXISTS `nhan_su_ky_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nhan_su_ky_thi` (
  `maNhanSu` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Đang hoạt động',
  PRIMARY KEY (`maNhanSu`,`maKyThi`),
  KEY `idx_nskt_kythi` (`maKyThi`),
  CONSTRAINT `fk_nskt_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_nskt_ns` FOREIGN KEY (`maNhanSu`) REFERENCES `nhan_su` (`maNhanSu`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nhan_su_ky_thi`
--

LOCK TABLES `nhan_su_ky_thi` WRITE;
/*!40000 ALTER TABLE `nhan_su_ky_thi` DISABLE KEYS */;
INSERT INTO `nhan_su_ky_thi` VALUES ('NS01','KT2026','Đang hoạt động'),('NS02','KT2026','Đang hoạt động'),('NS03','KT2026','Đang hoạt động'),('NS04','KT2026','Đang hoạt động'),('NS05','KT2026','Đang hoạt động'),('NS06','KT2026','Đang hoạt động'),('NS07','KT2026','Đang hoạt động'),('NS08','KT2026','Đang hoạt động'),('NS09','KT2026','Đang hoạt động'),('NS10','KT2026','Đang hoạt động'),('NS11','KT2026','Đang hoạt động'),('NS12','KT2026','Đang hoạt động');
/*!40000 ALTER TABLE `nhan_su_ky_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nhat_ky_he_thong`
--

DROP TABLE IF EXISTS `nhat_ky_he_thong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nhat_ky_he_thong` (
  `maNhatKy` bigint(20) NOT NULL AUTO_INCREMENT,
  `maNguoiDung` varchar(20) DEFAULT NULL,
  `thoiGian` datetime NOT NULL DEFAULT current_timestamp(),
  `thaoTac` varchar(100) NOT NULL,
  `noiDung` text DEFAULT NULL,
  `doiTuongTacDong` varchar(100) DEFAULT NULL,
  `maBanGhi` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`maNhatKy`),
  KEY `fk_nk_nd` (`maNguoiDung`),
  CONSTRAINT `fk_nk_nd` FOREIGN KEY (`maNguoiDung`) REFERENCES `nguoi_dung` (`maNguoiDung`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nhat_ky_he_thong`
--

LOCK TABLES `nhat_ky_he_thong` WRITE;
/*!40000 ALTER TABLE `nhat_ky_he_thong` DISABLE KEYS */;
/*!40000 ALTER TABLE `nhat_ky_he_thong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phan_bo_thi_sinh`
--

DROP TABLE IF EXISTS `phan_bo_thi_sinh`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phan_bo_thi_sinh` (
  `maPhanBo` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `maPhong` varchar(20) NOT NULL,
  `soBaoDanh` varchar(20) NOT NULL,
  `trangThai` varchar(30) NOT NULL,
  PRIMARY KEY (`maPhanBo`),
  UNIQUE KEY `maHoSo` (`maHoSo`),
  KEY `fk_pbts_pt` (`maPhong`),
  CONSTRAINT `fk_pbts_hs` FOREIGN KEY (`maHoSo`) REFERENCES `ho_so_du_thi` (`maHoSo`),
  CONSTRAINT `fk_pbts_pt` FOREIGN KEY (`maPhong`) REFERENCES `phong_thi` (`maPhong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phan_bo_thi_sinh`
--

LOCK TABLES `phan_bo_thi_sinh` WRITE;
/*!40000 ALTER TABLE `phan_bo_thi_sinh` DISABLE KEYS */;
INSERT INTO `phan_bo_thi_sinh` VALUES ('PB01','HS01','P001','020001','Đã phân bổ'),('PB02','HS02','P001','020002','Đã phân bổ'),('PB03','HS03','P001','020003','Đã phân bổ'),('PB04','HS04','P001','020004','Đã phân bổ'),('PB05','HS05','P001','020005','Đã phân bổ'),('PB06','HS06','P001','020006','Đã phân bổ'),('PB26_01','HS26_01','P26_NGO_SI_LIEN_01','260001','Đã phân bổ'),('PB26_02','HS26_02','P26_NGO_SI_LIEN_01','260002','Đã phân bổ'),('PB26_03','HS26_03','P26_NGO_SI_LIEN_01','260003','Đã phân bổ'),('PB26_04','HS26_04','P26_NGO_SI_LIEN_01','260004','Đã phân bổ'),('PB26_05','HS26_05','P26_NGO_SI_LIEN_01','260005','Đã phân bổ'),('PB26_06','HS26_06','P26_NGO_SI_LIEN_01','260006','Đã phân bổ'),('PB26_07','HS26_07','P26_NGO_SI_LIEN_01','260007','Đã phân bổ'),('PB26_08','HS26_08','P26_NGO_SI_LIEN_01','260008','Đã phân bổ'),('PB26_09','HS26_09','P26_NGO_SI_LIEN_01','260009','Đã phân bổ'),('PB26_10','HS26_10','P26_NGO_SI_LIEN_01','260010','Đã phân bổ'),('PB26_11','HS26_11','P26_NGO_SI_LIEN_01','260011','Đã phân bổ'),('PB26_12','HS26_12','P26_NGO_SI_LIEN_01','260012','Đã phân bổ'),('PB26_13','HS26_13','P26_NGO_SI_LIEN_01','260013','Đã phân bổ'),('PB26_14','HS26_14','P26_NGO_SI_LIEN_01','260014','Đã phân bổ'),('PB26_15','HS26_15','P26_NGO_SI_LIEN_01','260015','Đã phân bổ'),('PB26_16','HS26_16','P26_NGO_SI_LIEN_01','260016','Đã phân bổ'),('PB26_17','HS26_17','P26_NGO_SI_LIEN_01','260017','Đã phân bổ'),('PB26_18','HS26_18','P26_NGO_SI_LIEN_01','260018','Đã phân bổ'),('PB26_19','HS26_19','P26_NGO_SI_LIEN_01','260019','Đã phân bổ'),('PB26_20','HS26_20','P26_NGO_SI_LIEN_01','260020','Đã phân bổ'),('PB26_21','HS26_21','P26_NGO_SI_LIEN_01','260021','Đã phân bổ'),('PB26_22','HS26_22','P26_NGO_SI_LIEN_01','260022','Đã phân bổ'),('PB26_23','HS26_23','P26_NGO_SI_LIEN_01','260023','Đã phân bổ'),('PB26_24','HS26_24','P26_NGO_SI_LIEN_01','260024','Đã phân bổ'),('PB26_25','HS26_25','P26_NGO_SI_LIEN_01','260025','Đã phân bổ'),('PB26_26','HS26_26','P26_NGO_SI_LIEN_01','260026','Đã phân bổ'),('PB26_27','HS26_27','P26_NGO_SI_LIEN_01','260027','Đã phân bổ'),('PB26_28','HS26_28','P26_NGO_SI_LIEN_01','260028','Đã phân bổ'),('PB26_29','HS26_29','P26_NGO_SI_LIEN_01','260029','Đã phân bổ'),('PB26_30','HS26_30','P26_NGO_SI_LIEN_01','260030','Đã phân bổ'),('PB26_31','HS26_31','P26_NGO_SI_LIEN_01','260031','Đã phân bổ'),('PB26_32','HS26_32','P26_NGO_SI_LIEN_01','260032','Đã phân bổ'),('PB26_33','HS26_33','P26_NGO_SI_LIEN_01','260033','Đã phân bổ'),('PB26_34','HS26_34','P26_NGO_SI_LIEN_01','260034','Đã phân bổ'),('PB26_35','HS26_35','P26_NGO_SI_LIEN_01','260035','Đã phân bổ'),('PB26_36','HS26_36','P26_NGO_SI_LIEN_01','260036','Đã phân bổ');
/*!40000 ALTER TABLE `phan_bo_thi_sinh` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phan_cong_cham_thi`
--

DROP TABLE IF EXISTS `phan_cong_cham_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phan_cong_cham_thi` (
  `maPhanCong` int(11) NOT NULL AUTO_INCREMENT,
  `maTuiBaiThi` varchar(20) NOT NULL,
  `maCBCT1` varchar(20) NOT NULL,
  `maCBCT2` varchar(20) NOT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Đã phân công',
  `quyenNhapDiem` tinyint(4) NOT NULL DEFAULT 1,
  `nguoiThucHien` varchar(20) NOT NULL,
  `thoiGianPhanCong` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`maPhanCong`),
  UNIQUE KEY `maTuiBaiThi` (`maTuiBaiThi`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phan_cong_cham_thi`
--

LOCK TABLES `phan_cong_cham_thi` WRITE;
/*!40000 ALTER TABLE `phan_cong_cham_thi` DISABLE KEYS */;
/*!40000 ALTER TABLE `phan_cong_cham_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phan_cong_coi_thi`
--

DROP TABLE IF EXISTS `phan_cong_coi_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phan_cong_coi_thi` (
  `maPhanCong` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `maDiaDiem` varchar(20) NOT NULL,
  `maCaThi` varchar(20) NOT NULL,
  `maPhong` varchar(20) NOT NULL,
  `maNhanSu` varchar(20) NOT NULL,
  `vaiTro` varchar(30) NOT NULL,
  `trangThai` varchar(30) NOT NULL DEFAULT 'Đã phân công',
  PRIMARY KEY (`maPhanCong`),
  UNIQUE KEY `uq_pcct_ca_phong_vaitro` (`maCaThi`,`maPhong`,`vaiTro`),
  UNIQUE KEY `uq_pcct_ca_nhansu` (`maCaThi`,`maNhanSu`),
  KEY `fk_pcct_kt` (`maKyThi`),
  KEY `fk_pcct_dd` (`maDiaDiem`),
  KEY `fk_pcct_pt` (`maPhong`),
  KEY `fk_pcct_ns` (`maNhanSu`),
  KEY `idx_pcct_site_exam` (`maDiaDiem`,`maKyThi`),
  KEY `idx_pcct_staff_exam` (`maNhanSu`,`maKyThi`),
  KEY `idx_pcct_ca_exam` (`maCaThi`,`maKyThi`),
  CONSTRAINT `fk_pcct_ca` FOREIGN KEY (`maCaThi`) REFERENCES `ca_thi` (`maCaThi`),
  CONSTRAINT `fk_pcct_ca_exam` FOREIGN KEY (`maCaThi`, `maKyThi`) REFERENCES `ca_thi` (`maCaThi`, `maKyThi`),
  CONSTRAINT `fk_pcct_dd` FOREIGN KEY (`maDiaDiem`) REFERENCES `dia_diem_thi` (`maDiaDiem`),
  CONSTRAINT `fk_pcct_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`),
  CONSTRAINT `fk_pcct_ns` FOREIGN KEY (`maNhanSu`) REFERENCES `nhan_su` (`maNhanSu`),
  CONSTRAINT `fk_pcct_pt` FOREIGN KEY (`maPhong`) REFERENCES `phong_thi` (`maPhong`),
  CONSTRAINT `fk_pcct_site_exam` FOREIGN KEY (`maDiaDiem`, `maKyThi`) REFERENCES `dia_diem_ky_thi` (`maDiaDiem`, `maKyThi`),
  CONSTRAINT `fk_pcct_staff_exam` FOREIGN KEY (`maNhanSu`, `maKyThi`) REFERENCES `nhan_su_ky_thi` (`maNhanSu`, `maKyThi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phan_cong_coi_thi`
--

LOCK TABLES `phan_cong_coi_thi` WRITE;
/*!40000 ALTER TABLE `phan_cong_coi_thi` DISABLE KEYS */;
INSERT INTO `phan_cong_coi_thi` VALUES ('PCCT01','KT2026','DD01','CA01','P001','NS01','Giám thị 1','Đã phân công'),('PCCT02','KT2026','DD01','CA01','P001','NS02','Giám thị 2','Đã phân công');
/*!40000 ALTER TABLE `phan_cong_coi_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phan_cong_ra_de`
--

DROP TABLE IF EXISTS `phan_cong_ra_de`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phan_cong_ra_de` (
  `maPhanCong` varchar(20) NOT NULL,
  `maHoiDong` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `maNhanSu` varchar(20) NOT NULL,
  `vaiTro` varchar(50) NOT NULL,
  PRIMARY KEY (`maPhanCong`),
  UNIQUE KEY `uq_pcrd_hd_ns` (`maHoiDong`,`maNhanSu`),
  KEY `fk_pcrd_ns` (`maNhanSu`),
  KEY `idx_pcrd_hd_exam` (`maHoiDong`,`maKyThi`),
  KEY `idx_pcrd_staff_exam` (`maNhanSu`,`maKyThi`),
  CONSTRAINT `fk_pcrd_hd` FOREIGN KEY (`maHoiDong`) REFERENCES `hoi_dong_ra_de_thi` (`maHoiDong`),
  CONSTRAINT `fk_pcrd_hd_exam` FOREIGN KEY (`maHoiDong`, `maKyThi`) REFERENCES `hoi_dong_ra_de_thi` (`maHoiDong`, `maKyThi`),
  CONSTRAINT `fk_pcrd_ns` FOREIGN KEY (`maNhanSu`) REFERENCES `nhan_su` (`maNhanSu`),
  CONSTRAINT `fk_pcrd_staff_exam` FOREIGN KEY (`maNhanSu`, `maKyThi`) REFERENCES `nhan_su_ky_thi` (`maNhanSu`, `maKyThi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phan_cong_ra_de`
--

LOCK TABLES `phan_cong_ra_de` WRITE;
/*!40000 ALTER TABLE `phan_cong_ra_de` DISABLE KEYS */;
/*!40000 ALTER TABLE `phan_cong_ra_de` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phong_thi`
--

DROP TABLE IF EXISTS `phong_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phong_thi` (
  `maPhong` varchar(20) NOT NULL,
  `maDiaDiem` varchar(20) NOT NULL,
  `tenPhong` varchar(50) NOT NULL,
  `sucChua` int(11) NOT NULL,
  `trangThai` varchar(30) NOT NULL,
  PRIMARY KEY (`maPhong`),
  KEY `fk_pt_ddt` (`maDiaDiem`),
  CONSTRAINT `fk_pt_ddt` FOREIGN KEY (`maDiaDiem`) REFERENCES `dia_diem_thi` (`maDiaDiem`),
  CONSTRAINT `chk_pt_succhua` CHECK (`sucChua` between 1 and 24)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phong_thi`
--

LOCK TABLES `phong_thi` WRITE;
/*!40000 ALTER TABLE `phong_thi` DISABLE KEYS */;
INSERT INTO `phong_thi` VALUES ('P001','DD01','Phòng 01',24,'Sẵn sàng'),('P002','DD01','Phòng 02',24,'Sẵn sàng'),('P003','DD01','Phòng 03',24,'Sẵn sàng'),('P004','DD02','Phòng 01',24,'Sẵn sàng'),('P005','DD02','Phòng 02',24,'Sẵn sàng'),('P006','DD02','Phòng 03',24,'Sẵn sàng'),('P007','DD02','Phòng 04',24,'Sẵn sàng'),('P008','DD03','Phòng 01',24,'Sẵn sàng'),('P009','DD03','Phòng 02',24,'Sẵn sàng'),('P010','DD03','Phòng 03',24,'Sẵn sàng'),('P26_NGO_SI_LIEN_01','DD26_NGO_SI_LIEN','Phòng thi 01',24,'Đã sử dụng');
/*!40000 ALTER TABLE `phong_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phuong_xa`
--

DROP TABLE IF EXISTS `phuong_xa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phuong_xa` (
  `maPhuongXa` varchar(20) NOT NULL,
  `tenPhuongXa` varchar(120) NOT NULL,
  `loaiDonVi` enum('Phường','Xã','Đặc khu') NOT NULL,
  `khuVuc` varchar(80) NOT NULL DEFAULT 'TP.HCM',
  PRIMARY KEY (`maPhuongXa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phuong_xa`
--

LOCK TABLES `phuong_xa` WRITE;
/*!40000 ALTER TABLE `phuong_xa` DISABLE KEYS */;
INSERT INTO `phuong_xa` VALUES ('DK_CON_DAO','Côn Đảo','Đặc khu','TP.HCM'),('PX_AN_DONG','An Đông','Phường','TP.HCM'),('PX_AN_HOI_DONG','An Hội Đông','Phường','TP.HCM'),('PX_AN_HOI_TAY','An Hội Tây','Phường','TP.HCM'),('PX_AN_KHANH','An Khánh','Phường','TP.HCM'),('PX_AN_LAC','An Lạc','Phường','TP.HCM'),('PX_AN_NHON','An Nhơn','Phường','TP.HCM'),('PX_AN_PHU','An Phú','Phường','TP.HCM'),('PX_AN_PHU_DONG','An Phú Đông','Phường','TP.HCM'),('PX_BAN_CO','Bàn Cờ','Phường','TP.HCM'),('PX_BAY_HIEN','Bảy Hiền','Phường','TP.HCM'),('PX_BA_RIA','Bà Rịa','Phường','TP.HCM'),('PX_BEN_CAT','Bến Cát','Phường','TP.HCM'),('PX_BEN_THANH','Bến Thành','Phường','TP.HCM'),('PX_BINH_CO','Bình Cơ','Phường','TP.HCM'),('PX_BINH_DONG','Bình Đông','Phường','TP.HCM'),('PX_BINH_DUONG','Bình Dương','Phường','TP.HCM'),('PX_BINH_HOA','Bình Hòa','Phường','TP.HCM'),('PX_BINH_HUNG_HOA','Bình Hưng Hòa','Phường','TP.HCM'),('PX_BINH_LOI_TRUNG','Bình Lợi Trung','Phường','TP.HCM'),('PX_BINH_PHU','Bình Phú','Phường','TP.HCM'),('PX_BINH_QUOI','Bình Quới','Phường','TP.HCM'),('PX_BINH_TAN','Bình Tân','Phường','TP.HCM'),('PX_BINH_TAY','Bình Tây','Phường','TP.HCM'),('PX_BINH_THANH','Bình Thạnh','Phường','TP.HCM'),('PX_BINH_THOI','Bình Thới','Phường','TP.HCM'),('PX_BINH_TIEN','Bình Tiên','Phường','TP.HCM'),('PX_BINH_TRI_DONG','Bình Trị Đông','Phường','TP.HCM'),('PX_BINH_TRUNG','Bình Trưng','Phường','TP.HCM'),('PX_CAT_LAI','Cát Lái','Phường','TP.HCM'),('PX_CAU_KIEU','Cầu Kiệu','Phường','TP.HCM'),('PX_CAU_ONG_LANH','Cầu Ông Lãnh','Phường','TP.HCM'),('PX_CHANH_HIEP','Chánh Hiệp','Phường','TP.HCM'),('PX_CHANH_HUNG','Chánh Hưng','Phường','TP.HCM'),('PX_CHANH_PHU_HOA','Chánh Phú Hòa','Phường','TP.HCM'),('PX_CHO_LON','Chợ Lớn','Phường','TP.HCM'),('PX_CHO_QUAN','Chợ Quán','Phường','TP.HCM'),('PX_DIEN_HONG','Diên Hồng','Phường','TP.HCM'),('PX_DI_AN','Dĩ An','Phường','TP.HCM'),('PX_DONG_HOA','Đông Hòa','Phường','TP.HCM'),('PX_DONG_HUNG_THUAN','Đông Hưng Thuận','Phường','TP.HCM'),('PX_DUC_NHUAN','Đức Nhuận','Phường','TP.HCM'),('PX_GIA_DINH','Gia Định','Phường','TP.HCM'),('PX_GO_VAP','Gò Vấp','Phường','TP.HCM'),('PX_HANH_THONG','Hạnh Thông','Phường','TP.HCM'),('PX_HIEP_BINH','Hiệp Bình','Phường','TP.HCM'),('PX_HOA_BINH','Hòa Bình','Phường','TP.HCM'),('PX_HOA_HUNG','Hòa Hưng','Phường','TP.HCM'),('PX_HOA_LOI','Hòa Lợi','Phường','TP.HCM'),('PX_KHANH_HOI','Khánh Hội','Phường','TP.HCM'),('PX_LAI_THIEU','Lái Thiêu','Phường','TP.HCM'),('PX_LINH_XUAN','Linh Xuân','Phường','TP.HCM'),('PX_LONG_BINH','Long Bình','Phường','TP.HCM'),('PX_LONG_HUONG','Long Hương','Phường','TP.HCM'),('PX_LONG_NGUYEN','Long Nguyên','Phường','TP.HCM'),('PX_LONG_PHUOC','Long Phước','Phường','TP.HCM'),('PX_LONG_TRUONG','Long Trường','Phường','TP.HCM'),('PX_MINH_PHUNG','Minh Phụng','Phường','TP.HCM'),('PX_NHIEU_LOC','Nhiêu Lộc','Phường','TP.HCM'),('PX_PHUOC_LONG','Phước Long','Phường','TP.HCM'),('PX_PHUOC_THANG','Phước Thắng','Phường','TP.HCM'),('PX_PHU_AN','Phú An','Phường','TP.HCM'),('PX_PHU_DINH','Phú Định','Phường','TP.HCM'),('PX_PHU_LAM','Phú Lâm','Phường','TP.HCM'),('PX_PHU_LOI','Phú Lợi','Phường','TP.HCM'),('PX_PHU_MY','Phú Mỹ','Phường','TP.HCM'),('PX_PHU_NHUAN','Phú Nhuận','Phường','TP.HCM'),('PX_PHU_THANH','Phú Thạnh','Phường','TP.HCM'),('PX_PHU_THO','Phú Thọ','Phường','TP.HCM'),('PX_PHU_THO_HOA','Phú Thọ Hòa','Phường','TP.HCM'),('PX_PHU_THUAN','Phú Thuận','Phường','TP.HCM'),('PX_RACH_DUA','Rạch Dừa','Phường','TP.HCM'),('PX_SAI_GON','Sài Gòn','Phường','TP.HCM'),('PX_TAM_BINH','Tam Bình','Phường','TP.HCM'),('PX_TAM_LONG','Tam Long','Phường','TP.HCM'),('PX_TAM_THANG','Tam Thắng','Phường','TP.HCM'),('PX_TANG_NHON_PHU','Tăng Nhơn Phú','Phường','TP.HCM'),('PX_TAN_BINH','Tân Bình','Phường','TP.HCM'),('PX_TAN_DINH','Tân Định','Phường','TP.HCM'),('PX_TAN_DONG_HIEP','Tân Đông Hiệp','Phường','TP.HCM'),('PX_TAN_HAI','Tân Hải','Phường','TP.HCM'),('PX_TAN_HIEP','Tân Hiệp','Phường','TP.HCM'),('PX_TAN_HOA','Tân Hòa','Phường','TP.HCM'),('PX_TAN_HUNG','Tân Hưng','Phường','TP.HCM'),('PX_TAN_KHANH','Tân Khánh','Phường','TP.HCM'),('PX_TAN_MY','Tân Mỹ','Phường','TP.HCM'),('PX_TAN_PHU','Tân Phú','Phường','TP.HCM'),('PX_TAN_PHUOC','Tân Phước','Phường','TP.HCM'),('PX_TAN_SON','Tân Sơn','Phường','TP.HCM'),('PX_TAN_SON_HOA','Tân Sơn Hòa','Phường','TP.HCM'),('PX_TAN_SON_NHAT','Tân Sơn Nhất','Phường','TP.HCM'),('PX_TAN_SON_NHI','Tân Sơn Nhì','Phường','TP.HCM'),('PX_TAN_TAO','Tân Tạo','Phường','TP.HCM'),('PX_TAN_THANH','Tân Thành','Phường','TP.HCM'),('PX_TAN_THOI_HIEP','Tân Thới Hiệp','Phường','TP.HCM'),('PX_TAN_THUAN','Tân Thuận','Phường','TP.HCM'),('PX_TAN_UYEN','Tân Uyên','Phường','TP.HCM'),('PX_TAY_NAM','Tây Nam','Phường','TP.HCM'),('PX_TAY_THANH','Tây Thạnh','Phường','TP.HCM'),('PX_THANH_MY_TAY','Thạnh Mỹ Tây','Phường','TP.HCM'),('PX_THOI_AN','Thới An','Phường','TP.HCM'),('PX_THOI_HOA','Thới Hòa','Phường','TP.HCM'),('PX_THONG_TAY_HOI','Thông Tây Hội','Phường','TP.HCM'),('PX_THUAN_AN','Thuận An','Phường','TP.HCM'),('PX_THUAN_GIAO','Thuận Giao','Phường','TP.HCM'),('PX_THU_DAU_MOT','Thủ Dầu Một','Phường','TP.HCM'),('PX_THU_DUC','Thủ Đức','Phường','TP.HCM'),('PX_TRUNG_MY_TAY','Trung Mỹ Tây','Phường','TP.HCM'),('PX_VINH_HOI','Vĩnh Hội','Phường','TP.HCM'),('PX_VINH_TAN','Vĩnh Tân','Phường','TP.HCM'),('PX_VUNG_TAU','Vũng Tàu','Phường','TP.HCM'),('PX_VUON_LAI','Vườn Lài','Phường','TP.HCM'),('PX_XOM_CHIEU','Xóm Chiếu','Phường','TP.HCM'),('PX_XUAN_HOA','Xuân Hòa','Phường','TP.HCM'),('XA_AN_LONG','An Long','Xã','TP.HCM'),('XA_AN_NHON_TAY','An Nhơn Tây','Xã','TP.HCM'),('XA_AN_THOI_DONG','An Thới Đông','Xã','TP.HCM'),('XA_BAC_TAN_UYEN','Bắc Tân Uyên','Xã','TP.HCM'),('XA_BAU_BANG','Bàu Bàng','Xã','TP.HCM'),('XA_BAU_LAM','Bàu Lâm','Xã','TP.HCM'),('XA_BA_DIEM','Bà Điểm','Xã','TP.HCM'),('XA_BINH_CHANH','Bình Chánh','Xã','TP.HCM'),('XA_BINH_CHAU','Bình Châu','Xã','TP.HCM'),('XA_BINH_GIA','Bình Giã','Xã','TP.HCM'),('XA_BINH_HUNG','Bình Hưng','Xã','TP.HCM'),('XA_BINH_KHANH','Bình Khánh','Xã','TP.HCM'),('XA_BINH_LOI','Bình Lợi','Xã','TP.HCM'),('XA_BINH_MY','Bình Mỹ','Xã','TP.HCM'),('XA_CAN_GIO','Cần Giờ','Xã','TP.HCM'),('XA_CHAU_DUC','Châu Đức','Xã','TP.HCM'),('XA_CHAU_PHA','Châu Pha','Xã','TP.HCM'),('XA_CU_CHI','Củ Chi','Xã','TP.HCM'),('XA_DAT_DO','Đất Đỏ','Xã','TP.HCM'),('XA_DAU_TIENG','Dầu Tiếng','Xã','TP.HCM'),('XA_DONG_THANH','Đông Thạnh','Xã','TP.HCM'),('XA_HIEP_PHUOC','Hiệp Phước','Xã','TP.HCM'),('XA_HOA_HIEP','Hòa Hiệp','Xã','TP.HCM'),('XA_HOA_HOI','Hòa Hội','Xã','TP.HCM'),('XA_HOC_MON','Hóc Môn','Xã','TP.HCM'),('XA_HO_TRAM','Hồ Tràm','Xã','TP.HCM'),('XA_HUNG_LONG','Hưng Long','Xã','TP.HCM'),('XA_KIM_LONG','Kim Long','Xã','TP.HCM'),('XA_LONG_DIEN','Long Điền','Xã','TP.HCM'),('XA_LONG_HAI','Long Hải','Xã','TP.HCM'),('XA_LONG_HOA','Long Hòa','Xã','TP.HCM'),('XA_LONG_SON','Long Sơn','Xã','TP.HCM'),('XA_MINH_THANH','Minh Thạnh','Xã','TP.HCM'),('XA_NGAI_GIAO','Ngãi Giao','Xã','TP.HCM'),('XA_NGHIA_THANH','Nghĩa Thành','Xã','TP.HCM'),('XA_NHA_BE','Nhà Bè','Xã','TP.HCM'),('XA_NHUAN_DUC','Nhuận Đức','Xã','TP.HCM'),('XA_PHUOC_HAI','Phước Hải','Xã','TP.HCM'),('XA_PHUOC_HOA','Phước Hòa','Xã','TP.HCM'),('XA_PHUOC_THANH','Phước Thành','Xã','TP.HCM'),('XA_PHU_GIAO','Phú Giáo','Xã','TP.HCM'),('XA_PHU_HOA_DONG','Phú Hòa Đông','Xã','TP.HCM'),('XA_TAN_AN_HOI','Tân An Hội','Xã','TP.HCM'),('XA_TAN_NHUT','Tân Nhựt','Xã','TP.HCM'),('XA_TAN_VINH_LOC','Tân Vĩnh Lộc','Xã','TP.HCM'),('XA_THAI_MY','Thái Mỹ','Xã','TP.HCM'),('XA_THANH_AN_CAN_GIO','Thạnh An','Xã','TP.HCM'),('XA_THANH_AN_DAU_TIEN','Thanh An','Xã','TP.HCM'),('XA_THUONG_TAN','Thường Tân','Xã','TP.HCM'),('XA_TRU_VAN_THO','Trừ Văn Thố','Xã','TP.HCM'),('XA_VINH_LOC','Vĩnh Lộc','Xã','TP.HCM'),('XA_XUAN_SON','Xuân Sơn','Xã','TP.HCM'),('XA_XUAN_THOI_SON','Xuân Thới Sơn','Xã','TP.HCM'),('XA_XUYEN_MOC','Xuyên Mộc','Xã','TP.HCM');
/*!40000 ALTER TABLE `phuong_xa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quy_tac_xet_tuyen`
--

DROP TABLE IF EXISTS `quy_tac_xet_tuyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quy_tac_xet_tuyen` (
  `maQuyTac` varchar(20) NOT NULL,
  `tenQuyTac` varchar(150) NOT NULL,
  `noiDungQuyTac` text NOT NULL,
  `trangThaiApDung` varchar(30) NOT NULL,
  PRIMARY KEY (`maQuyTac`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quy_tac_xet_tuyen`
--

LOCK TABLES `quy_tac_xet_tuyen` WRITE;
/*!40000 ALTER TABLE `quy_tac_xet_tuyen` DISABLE KEYS */;
INSERT INTO `quy_tac_xet_tuyen` VALUES ('QT2026','Quy tắc xét tuyển lớp 10 năm 2026','{\"congThuc\":\"Toan*heSoToan + Van*heSoVan + Anh*heSoAnh + MonChuyen*heSoMonChuyen + UuTien\",\"heSoToan\":1,\"heSoVan\":1,\"heSoAnh\":1,\"heSoMonChuyen\":2,\"diemUuTienToiDa\":2,\"diemLiet\":0,\"xetTheoThuTuNV\":true}','Đang áp dụng'),('QT26_2026','Quy tắc xét tuyển lớp 10 năm học 2026–2027','{\"congThuc\":\"Toan + Van + Anh + UuTien\",\"heSoToan\":1,\"heSoVan\":1,\"heSoAnh\":1,\"heSoMonChuyen\":2,\"diemUuTienToiDa\":2,\"diemLiet\":0,\"xetTheoThuTuNV\":true}','Đã áp dụng');
/*!40000 ALTER TABLE `quy_tac_xet_tuyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quyen`
--

DROP TABLE IF EXISTS `quyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quyen` (
  `maQuyen` varchar(20) NOT NULL,
  `tenQuyen` varchar(100) NOT NULL,
  `moTa` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maQuyen`),
  UNIQUE KEY `tenQuyen` (`tenQuyen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quyen`
--

LOCK TABLES `quyen` WRITE;
/*!40000 ALTER TABLE `quyen` DISABLE KEYS */;
INSERT INTO `quyen` VALUES ('Q_BC_TK','Xuất báo cáo thống kê','Xem và tải báo cáo thống kê tuyển sinh'),('Q_CN_DIEM','Cập nhật điểm thi','Upload file điểm thi, kiểm tra mã phách và chốt điểm bài thi'),('Q_CN_NV','Cập nhật nguyện vọng','Điều chỉnh nguyện vọng trong thời hạn cổng mở'),('Q_CN_PK','Cập nhật điểm phúc khảo','Upload file điểm phúc khảo kèm biên bản giải trình'),('Q_DK_NV','Đăng ký nguyện vọng','Đăng ký và xác nhận nguyện vọng dự tuyển'),('Q_LAP_HS','Lập hồ sơ dự thi','Nhập danh sách học sinh từ Excel và lập hồ sơ dự thi'),('Q_PB_CT','Phân bổ chỉ tiêu tuyển sinh','Thiết lập và phê duyệt chỉ tiêu tuyển sinh cho trường THPT'),('Q_PD_KQTS','Phê duyệt kết quả tuyển sinh','Tạo và phê duyệt kết quả xét tuyển'),('Q_PQ_ND','Phân quyền người dùng','Quản lý vai trò và quyền hạn người dùng trong hệ thống'),('Q_TC_DIEM','Tra cứu điểm thi & kết quả','Xem bảng điểm chi tiết, kết quả trúng tuyển và tải phiếu báo điểm PDF'),('Q_TN_DSTT','Tiếp nhận danh sách trúng tuyển','Tiếp nhận và tải danh sách trúng tuyển của trường'),('Q_XN_NH','Xác nhận nhập học','Xác nhận nhập học cho thí sinh trúng tuyển');
/*!40000 ALTER TABLE `quyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tep_danh_sach`
--

DROP TABLE IF EXISTS `tep_danh_sach`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tep_danh_sach` (
  `maTep` varchar(20) NOT NULL,
  `maDanhSach` varchar(20) NOT NULL,
  `tenTep` varchar(255) NOT NULL,
  `dinhDangTep` varchar(20) NOT NULL,
  `duongDanTep` varchar(500) NOT NULL,
  `thoiGianTao` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`maTep`),
  KEY `fk_tds_ds` (`maDanhSach`),
  CONSTRAINT `fk_tds_ds` FOREIGN KEY (`maDanhSach`) REFERENCES `danh_sach_trung_tuyen` (`maDanhSach`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tep_danh_sach`
--

LOCK TABLES `tep_danh_sach` WRITE;
/*!40000 ALTER TABLE `tep_danh_sach` DISABLE KEYS */;
/*!40000 ALTER TABLE `tep_danh_sach` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thi_sinh`
--

DROP TABLE IF EXISTS `thi_sinh`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `thi_sinh` (
  `maThiSinh` varchar(20) NOT NULL,
  `cccdMaDinhDanh` varchar(20) NOT NULL,
  `hoTen` varchar(100) NOT NULL,
  `ngaySinh` date NOT NULL,
  `gioiTinh` varchar(20) NOT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `maTruongTHCS` varchar(20) NOT NULL,
  `maNguoiDung` varchar(20) NOT NULL,
  PRIMARY KEY (`maThiSinh`),
  UNIQUE KEY `cccdMaDinhDanh` (`cccdMaDinhDanh`),
  UNIQUE KEY `maNguoiDung` (`maNguoiDung`),
  KEY `fk_ts_thcs` (`maTruongTHCS`),
  CONSTRAINT `fk_ts_nd` FOREIGN KEY (`maNguoiDung`) REFERENCES `nguoi_dung` (`maNguoiDung`),
  CONSTRAINT `fk_ts_thcs` FOREIGN KEY (`maTruongTHCS`) REFERENCES `truong_thcs` (`maTruongTHCS`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thi_sinh`
--

LOCK TABLES `thi_sinh` WRITE;
/*!40000 ALTER TABLE `thi_sinh` DISABLE KEYS */;
INSERT INTO `thi_sinh` VALUES ('TS01','079211000001','Lê Minh Khôi','2011-03-15','Nam','Tân Bình, TP.HCM','THCS01','ND_TS01'),('TS02','079311000002','Nguyễn Ngọc Bảo Trân','2011-07-22','Nữ','Quận 3, TP.HCM','THCS02','ND_TS02'),('TS03','079211000003','Phạm Gia Huy','2011-01-10','Nam','Tân Bình, TP.HCM','THCS01','ND_TS03'),('TS04','079311000004','Võ Hoàng Yến','2011-09-05','Nữ','Phú Nhuận, TP.HCM','THCS02','ND_TS04'),('TS05','079211000005','Đặng Quốc Bảo','2011-11-18','Nam','Bình Thạnh, TP.HCM','THCS01','ND_TS05'),('TS06','079311000006','Hoàng Thảo Vy','2011-05-30','Nữ','Gò Vấp, TP.HCM','THCS02','ND_TS06'),('TS26_01','TEST26TS0001','Lê Minh Khôi','2011-03-15','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_01'),('TS26_02','TEST26TS0002','Nguyễn Ngọc Bảo Trân','2011-07-22','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_02'),('TS26_03','TEST26TS0003','Phạm Gia Huy','2011-01-10','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_03'),('TS26_04','TEST26TS0004','Võ Hoàng Yến','2011-09-05','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_04'),('TS26_05','TEST26TS0005','Đặng Quốc Bảo','2011-11-18','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_05'),('TS26_06','TEST26TS0006','Hoàng Thảo Vy','2011-05-30','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_06'),('TS26_07','TEST26TS0007','Nguyễn Hoàng An','2011-02-14','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_07'),('TS26_08','TEST26TS0008','Trần Ngọc Anh','2011-06-22','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_08'),('TS26_09','TEST26TS0009','Lê Gia Bảo','2011-01-08','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_09'),('TS26_10','TEST26TS0010','Phạm Minh Châu','2011-08-13','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_10'),('TS26_11','TEST26TS0011','Võ Thanh Duy','2011-11-04','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_11'),('TS26_12','TEST26TS0012','Nguyễn Quỳnh Giao','2011-04-19','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_12'),('TS26_13','TEST26TS0013','Đặng Hoàng Long','2011-03-21','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_13'),('TS26_14','TEST26TS0014','Bùi Thảo My','2011-09-17','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_14'),('TS26_15','TEST26TS0015','Phan Quốc Nam','2011-12-09','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_15'),('TS26_16','TEST26TS0016','Trần Minh Ngọc','2011-05-23','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_16'),('TS26_17','TEST26TS0017','Đỗ Khánh Phương','2011-07-11','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_17'),('TS26_18','TEST26TS0018','Huỳnh Gia Phúc','2011-10-06','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_18'),('TS26_19','TEST26TS0019','Nguyễn Nhật Quang','2011-02-28','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_19'),('TS26_20','TEST26TS0020','Lê Hoài Thương','2011-06-03','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_20'),('TS26_21','TEST26TS0021','Phạm Đức Tín','2011-01-25','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_21'),('TS26_22','TEST26TS0022','Vũ Ngọc Uyên','2011-04-07','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_22'),('TS26_23','TEST26TS0023','Trần Anh Vũ','2011-09-28','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_23'),('TS26_24','TEST26TS0024','Nguyễn Bảo Yến','2011-03-16','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_24'),('TS26_25','TEST26TS0025','Đinh Minh Khang','2011-12-20','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_25'),('TS26_26','TEST26TS0026','Mai Hà Linh','2011-05-01','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_26'),('TS26_27','TEST26TS0027','Nguyễn Tuấn Minh','2011-08-02','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_27'),('TS26_28','TEST26TS0028','Lâm Thùy Nhi','2011-06-19','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_28'),('TS26_29','TEST26TS0029','Phạm Quang Phúc','2011-10-12','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_29'),('TS26_30','TEST26TS0030','Nguyễn Tường Vy','2011-02-06','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_30'),('TS26_31','TEST26TS0031','Võ Đức Anh','2011-04-27','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_31'),('TS26_32','TEST26TS0032','Trần Đức Bình','2011-11-15','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_32'),('TS26_33','TEST26TS0033','Lê Thị Cẩm','2011-07-24','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_33'),('TS26_34','TEST26TS0034','Nguyễn Thanh Dũng','2011-03-11','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_34'),('TS26_35','TEST26TS0035','Phạm Mai Hương','2011-08-26','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_35'),('TS26_36','TEST26TS0036','Đỗ Anh Kiệt','2011-01-30','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_36'),('TS270101','079201200001','Nguyễn Minh Khôi','2012-01-30','Nam',NULL,'THCS02','ND270101'),('TS270102','079201200002','Trần Minh Khôi','2012-02-28','Nam',NULL,'THCS02','ND270102'),('TS270103','079201200003','Lê Minh Khôi','2012-03-28','Nam',NULL,'THCS02','ND270103'),('TS270104','079201200004','Phạm Minh Khôi','2012-04-26','Nam',NULL,'THCS02','ND270104'),('TS270105','079201200005','Hoàng Minh Khôi','2012-05-25','Nam',NULL,'THCS02','ND270105'),('TS270106','079201200006','Huỳnh Minh Khôi','2012-06-23','Nam',NULL,'THCS02','ND270106'),('TS270107','079201200007','Phan Minh Khôi','2012-07-22','Nam',NULL,'THCS02','ND270107'),('TS270108','079201200008','Vũ Minh Khôi','2012-08-20','Nam',NULL,'THCS02','ND270108'),('TS270109','079201200009','Võ Minh Khôi','2012-09-18','Nam',NULL,'THCS02','ND270109'),('TS270110','079201200010','Đặng Minh Khôi','2012-10-17','Nam',NULL,'THCS02','ND270110'),('TS270111','079201200011','Nguyễn Ngọc Anh','2012-11-15','Nữ',NULL,'THCS02','ND270111'),('TS270112','079201200012','Trần Ngọc Anh','2012-12-14','Nữ',NULL,'THCS02','ND270112'),('TS270113','079201200013','Lê Ngọc Anh','2012-01-13','Nữ',NULL,'THCS02','ND270113'),('TS270114','079201200014','Phạm Ngọc Anh','2012-02-11','Nữ',NULL,'THCS02','ND270114'),('TS270115','079201200015','Hoàng Ngọc Anh','2012-03-11','Nữ',NULL,'THCS02','ND270115'),('TS270116','079201200016','Huỳnh Ngọc Anh','2012-04-09','Nữ',NULL,'THCS02','ND270116'),('TS270117','079201200017','Phan Ngọc Anh','2012-05-08','Nữ',NULL,'THCS02','ND270117'),('TS270118','079201200018','Vũ Ngọc Anh','2012-06-06','Nữ',NULL,'THCS02','ND270118'),('TS270119','079201200019','Võ Ngọc Anh','2012-07-05','Nữ',NULL,'THCS02','ND270119'),('TS270120','079201200020','Đặng Ngọc Anh','2012-08-03','Nữ',NULL,'THCS02','ND270120'),('TS270201','079201200021','Nguyễn Gia Bảo','2012-09-01','Nam',NULL,'THCS03','ND270201'),('TS270202','079201200022','Trần Gia Bảo','2012-09-30','Nam',NULL,'THCS03','ND270202'),('TS270203','079201200023','Lê Gia Bảo','2012-10-29','Nam',NULL,'THCS03','ND270203'),('TS270204','079201200024','Phạm Gia Bảo','2012-11-27','Nam',NULL,'THCS03','ND270204'),('TS270205','079201200025','Hoàng Gia Bảo','2012-12-26','Nam',NULL,'THCS03','ND270205'),('TS270206','079201200026','Huỳnh Gia Bảo','2012-01-25','Nam',NULL,'THCS03','ND270206'),('TS270207','079201200027','Phan Gia Bảo','2012-02-23','Nam',NULL,'THCS03','ND270207'),('TS270208','079201200028','Vũ Gia Bảo','2012-03-23','Nam',NULL,'THCS03','ND270208'),('TS270209','079201200029','Võ Gia Bảo','2012-04-21','Nam',NULL,'THCS03','ND270209'),('TS270210','079201200030','Đặng Gia Bảo','2012-05-20','Nam',NULL,'THCS03','ND270210'),('TS270211','079201200031','Nguyễn Thanh Trúc','2012-06-18','Nữ',NULL,'THCS03','ND270211'),('TS270212','079201200032','Trần Thanh Trúc','2012-07-17','Nữ',NULL,'THCS03','ND270212'),('TS270213','079201200033','Lê Thanh Trúc','2012-08-15','Nữ',NULL,'THCS03','ND270213'),('TS270214','079201200034','Phạm Thanh Trúc','2012-09-13','Nữ',NULL,'THCS03','ND270214'),('TS270215','079201200035','Hoàng Thanh Trúc','2012-10-12','Nữ',NULL,'THCS03','ND270215'),('TS270216','079201200036','Huỳnh Thanh Trúc','2012-11-10','Nữ',NULL,'THCS03','ND270216'),('TS270217','079201200037','Phan Thanh Trúc','2012-12-09','Nữ',NULL,'THCS03','ND270217'),('TS270218','079201200038','Vũ Thanh Trúc','2012-01-08','Nữ',NULL,'THCS03','ND270218'),('TS270219','079201200039','Võ Thanh Trúc','2012-02-06','Nữ',NULL,'THCS03','ND270219'),('TS270220','079201200040','Đặng Thanh Trúc','2012-03-06','Nữ',NULL,'THCS03','ND270220'),('TS270301','079201200041','Nguyễn Quốc Bảo','2012-04-04','Nam',NULL,'THCS04','ND270301'),('TS270302','079201200042','Trần Quốc Bảo','2012-05-03','Nam',NULL,'THCS04','ND270302'),('TS270303','079201200043','Lê Quốc Bảo','2012-06-01','Nam',NULL,'THCS04','ND270303'),('TS270304','079201200044','Phạm Quốc Bảo','2012-06-30','Nam',NULL,'THCS04','ND270304'),('TS270305','079201200045','Hoàng Quốc Bảo','2012-07-29','Nam',NULL,'THCS04','ND270305'),('TS270306','079201200046','Huỳnh Quốc Bảo','2012-08-27','Nam',NULL,'THCS04','ND270306'),('TS270307','079201200047','Phan Quốc Bảo','2012-09-25','Nam',NULL,'THCS04','ND270307'),('TS270308','079201200048','Vũ Quốc Bảo','2012-10-24','Nam',NULL,'THCS04','ND270308'),('TS270309','079201200049','Võ Quốc Bảo','2012-11-22','Nam',NULL,'THCS04','ND270309'),('TS270310','079201200050','Đặng Quốc Bảo','2012-12-21','Nam',NULL,'THCS04','ND270310'),('TS270311','079201200051','Nguyễn Khánh Linh','2012-01-20','Nữ',NULL,'THCS04','ND270311'),('TS270312','079201200052','Trần Khánh Linh','2012-02-18','Nữ',NULL,'THCS04','ND270312'),('TS270313','079201200053','Lê Khánh Linh','2012-03-18','Nữ',NULL,'THCS04','ND270313'),('TS270314','079201200054','Phạm Khánh Linh','2012-04-16','Nữ',NULL,'THCS04','ND270314'),('TS270315','079201200055','Hoàng Khánh Linh','2012-05-15','Nữ',NULL,'THCS04','ND270315'),('TS270316','079201200056','Huỳnh Khánh Linh','2012-06-13','Nữ',NULL,'THCS04','ND270316'),('TS270317','079201200057','Phan Khánh Linh','2012-07-12','Nữ',NULL,'THCS04','ND270317'),('TS270318','079201200058','Vũ Khánh Linh','2012-08-10','Nữ',NULL,'THCS04','ND270318'),('TS270319','079201200059','Võ Khánh Linh','2012-09-08','Nữ',NULL,'THCS04','ND270319'),('TS270320','079201200060','Đặng Khánh Linh','2012-10-07','Nữ',NULL,'THCS04','ND270320'),('TS270401','079201200061','Nguyễn Hoàng Nam','2012-11-05','Nam',NULL,'THCS05','ND270401'),('TS270402','079201200062','Trần Hoàng Nam','2012-12-04','Nam',NULL,'THCS05','ND270402'),('TS270403','079201200063','Lê Hoàng Nam','2012-01-03','Nam',NULL,'THCS05','ND270403'),('TS270404','079201200064','Phạm Hoàng Nam','2012-02-01','Nam',NULL,'THCS05','ND270404'),('TS270405','079201200065','Hoàng Hoàng Nam','2012-03-01','Nam',NULL,'THCS05','ND270405'),('TS270406','079201200066','Huỳnh Hoàng Nam','2012-03-30','Nam',NULL,'THCS05','ND270406'),('TS270407','079201200067','Phan Hoàng Nam','2012-04-28','Nam',NULL,'THCS05','ND270407'),('TS270408','079201200068','Vũ Hoàng Nam','2012-05-27','Nam',NULL,'THCS05','ND270408'),('TS270409','079201200069','Võ Hoàng Nam','2012-06-25','Nam',NULL,'THCS05','ND270409'),('TS270410','079201200070','Đặng Hoàng Nam','2012-07-24','Nam',NULL,'THCS05','ND270410'),('TS270411','079201200071','Nguyễn Bảo Ngọc','2012-08-22','Nữ',NULL,'THCS05','ND270411'),('TS270412','079201200072','Trần Bảo Ngọc','2012-09-20','Nữ',NULL,'THCS05','ND270412'),('TS270413','079201200073','Lê Bảo Ngọc','2012-10-19','Nữ',NULL,'THCS05','ND270413'),('TS270414','079201200074','Phạm Bảo Ngọc','2012-11-17','Nữ',NULL,'THCS05','ND270414'),('TS270415','079201200075','Hoàng Bảo Ngọc','2012-12-16','Nữ',NULL,'THCS05','ND270415'),('TS270416','079201200076','Huỳnh Bảo Ngọc','2012-01-15','Nữ',NULL,'THCS05','ND270416'),('TS270417','079201200077','Phan Bảo Ngọc','2012-02-13','Nữ',NULL,'THCS05','ND270417'),('TS270418','079201200078','Vũ Bảo Ngọc','2012-03-13','Nữ',NULL,'THCS05','ND270418'),('TS270419','079201200079','Võ Bảo Ngọc','2012-04-11','Nữ',NULL,'THCS05','ND270419'),('TS270420','079201200080','Đặng Bảo Ngọc','2012-05-10','Nữ',NULL,'THCS05','ND270420'),('TSM301','079333000001','Nguyễn Minh Anh','2011-04-12','Nam','TP.HCM','THCS01','ND_M301'),('TSM302','079333000002','Trần Quốc Bình','2011-04-12','Nữ','TP.HCM','THCS01','ND_M302'),('TSM303','079333000003','Lê Thị Chi','2011-04-12','Nam','TP.HCM','THCS01','ND_M303'),('TSM304','079333000004','Phạm Đức Dũng','2011-04-12','Nữ','TP.HCM','THCS01','ND_M304'),('TSM305','079333000005','Võ Ngọc Hà','2011-04-12','Nam','TP.HCM','THCS01','ND_M305'),('TSM306','079333000006','Đặng Gia Khang','2011-04-12','Nữ','TP.HCM','THCS01','ND_M306'),('TSM307','079333000007','Bùi Thanh Lam','2011-04-12','Nam','TP.HCM','THCS01','ND_M307'),('TSM308','079333000008','Hoàng Nhật Minh','2011-04-12','Nữ','TP.HCM','THCS01','ND_M308'),('TSM309','079333000009','Ngô Bảo Ngọc','2011-04-12','Nam','TP.HCM','THCS01','ND_M309'),('TSM310','079333000010','Đỗ Tấn Phát','2011-04-12','Nữ','TP.HCM','THCS01','ND_M310'),('TSM311','079333000011','Huỳnh Như Quỳnh','2011-04-12','Nam','TP.HCM','THCS01','ND_M311'),('TSM312','079333000012','Phan Văn Sơn','2011-04-12','Nữ','TP.HCM','THCS01','ND_M312'),('TSM401','079444000001','Trần Gia Bảo (M4)','2011-02-10','Nam','TP.HCM','THCS01','ND_M4TS01'),('TSM402','079444000002','Lê Ngọc Minh (M4)','2011-05-14','Nữ','TP.HCM','THCS01','ND_M4TS02'),('TSM403','079444000003','Phạm Thảo Vy (M4)','2011-08-22','Nữ','TP.HCM','THCS02','ND_M4TS03'),('TSM404','079444000004','Nguyễn Hải Đăng (M4)','2011-10-05','Nam','TP.HCM','THCS02','ND_M4TS04');
/*!40000 ALTER TABLE `thi_sinh` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thi_sinh_uu_tien`
--

DROP TABLE IF EXISTS `thi_sinh_uu_tien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `thi_sinh_uu_tien` (
  `maThiSinh` varchar(20) NOT NULL,
  `maDoiTuong` varchar(20) NOT NULL,
  PRIMARY KEY (`maThiSinh`,`maDoiTuong`),
  KEY `fk_tsut_dt` (`maDoiTuong`),
  CONSTRAINT `fk_tsut_dt` FOREIGN KEY (`maDoiTuong`) REFERENCES `doi_tuong_uu_tien` (`maDoiTuong`),
  CONSTRAINT `fk_tsut_ts` FOREIGN KEY (`maThiSinh`) REFERENCES `thi_sinh` (`maThiSinh`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thi_sinh_uu_tien`
--

LOCK TABLES `thi_sinh_uu_tien` WRITE;
/*!40000 ALTER TABLE `thi_sinh_uu_tien` DISABLE KEYS */;
INSERT INTO `thi_sinh_uu_tien` VALUES ('TS01','UT00'),('TS02','UT01'),('TS03','UT02'),('TS04','UT00'),('TS05','UT00'),('TS06','UT00');
/*!40000 ALTER TABLE `thi_sinh_uu_tien` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `truong_thcs`
--

DROP TABLE IF EXISTS `truong_thcs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `truong_thcs` (
  `maTruongTHCS` varchar(20) NOT NULL,
  `tenTruong` varchar(150) NOT NULL,
  `diaChi` varchar(255) NOT NULL,
  PRIMARY KEY (`maTruongTHCS`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `truong_thcs`
--

LOCK TABLES `truong_thcs` WRITE;
/*!40000 ALTER TABLE `truong_thcs` DISABLE KEYS */;
INSERT INTO `truong_thcs` VALUES ('THCS01','THCS Ngô Sĩ Liên','Quận Tân Bình, TP.HCM'),('THCS02','THCS Lê Quý Đôn','Quận 3, TP.HCM'),('THCS03','THCS Trần Hưng Đạo','Quận 5, TP.HCM'),('THCS04','THCS Võ Trường Toản','Quận 10, TP.HCM'),('THCS05','THCS Nguyễn Văn Cừ','Quận 7, TP.HCM');
/*!40000 ALTER TABLE `truong_thcs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `truong_thpt`
--

DROP TABLE IF EXISTS `truong_thpt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `truong_thpt` (
  `maTruongTHPT` varchar(20) NOT NULL,
  `tenTruong` varchar(150) NOT NULL,
  `diaChi` varchar(255) NOT NULL,
  `khaNangTiepNhan` int(11) NOT NULL,
  `maPhuongXa` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`maTruongTHPT`),
  KEY `fk_thpt_phuong_xa` (`maPhuongXa`),
  CONSTRAINT `fk_thpt_phuong_xa` FOREIGN KEY (`maPhuongXa`) REFERENCES `phuong_xa` (`maPhuongXa`),
  CONSTRAINT `chk_thpt_khanang` CHECK (`khaNangTiepNhan` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `truong_thpt`
--

LOCK TABLES `truong_thpt` WRITE;
/*!40000 ALTER TABLE `truong_thpt` DISABLE KEYS */;
INSERT INTO `truong_thpt` VALUES ('HCM79_001','THPT chuyên Lê Hồng Phong','Phường Chợ Quán, TP.HCM',449,'PX_CHO_QUAN'),('HCM79_002','THPT chuyên Trần Đại Nghĩa','Phường An Khánh, TP.HCM',448,'PX_AN_KHANH'),('HCM79_004','THPT Bình Chiểu','Phường Tam Bình, TP.HCM',359,'PX_TAM_BINH'),('HCM79_006','THPT Bình Phú','Phường Bình Phú, TP.HCM',492,'PX_BINH_PHU'),('HCM79_008','THPT Bùi Thị Xuân','Phường Bến Thành, TP.HCM',408,'PX_BEN_THANH'),('HCM79_009','THPT Đào Sơn Tây','Phường Linh Xuân, TP.HCM',457,'PX_LINH_XUAN'),('HCM79_010','THPT Dương Văn Thì','Phường Tăng Nhơn Phú, TP.HCM',465,'PX_TANG_NHON_PHU'),('HCM79_012','THPT Giồng Ông Tố','Phường Bình Trưng, TP.HCM',373,'PX_BINH_TRUNG'),('HCM79_013','THPT Gò Vấp','Phường Hạnh Thông, TP.HCM',398,'PX_HANH_THONG'),('HCM79_014','THPT Hàn Thuyên','Phường Phú Nhuận, TP.HCM',484,'PX_PHU_NHUAN'),('HCM79_015','THPT Hiệp Bình','Phường Hiệp Bình, TP.HCM',395,'PX_HIEP_BINH'),('HCM79_016','THPT Hoàng Hoa Thám','Phường Gia Định, TP.HCM',385,'PX_GIA_DINH'),('HCM79_017','THPT Hùng Vương','Phường Chợ Lớn, TP.HCM',385,'PX_CHO_LON'),('HCM79_018','THPT Lê Quý Đôn','Phường Xuân Hòa, TP.HCM',460,'PX_XUAN_HOA'),('HCM79_020','THPT Lê Trọng Tấn','Phường Tân Sơn Nhì, TP.HCM',409,'PX_TAN_SON_NHI'),('HCM79_021','THPT Linh Trung','Phường Linh Xuân, TP.HCM',399,'PX_LINH_XUAN'),('HCM79_023','THPT Lương Thế Vinh','Phường Cầu Ông Lãnh, TP.HCM',304,'PX_CAU_ONG_LANH'),('HCM79_024','THPT Lương Văn Can','Phường Chánh Hưng, TP.HCM',419,'PX_CHANH_HUNG'),('HCM79_025','THPT Mạc Đĩnh Chi','Phường Phú Lâm, TP.HCM',479,'PX_PHU_LAM'),('HCM79_026','THPT Marie Curie','Phường Xuân Hòa, TP.HCM',324,'PX_XUAN_HOA'),('HCM79_027','THPT Nam Kỳ Khởi Nghĩa','Phường Minh Phụng, TP.HCM',442,'PX_MINH_PHUNG'),('HCM79_030','THPT Ngô Gia Tự','Phường Phú Định, TP.HCM',340,'PX_PHU_DINH'),('HCM79_033','THPT Nguyễn Chí Thanh','Phường Tân Bình, TP.HCM',425,'PX_TAN_BINH'),('HCM79_034','THPT Nguyễn Công Trứ','Phường Thông Tây Hội, TP.HCM',437,'PX_THONG_TAY_HOI'),('HCM79_035','THPT Nguyễn Du','Phường Hòa Hưng, TP.HCM',347,'PX_HOA_HUNG'),('HCM79_036','THPT Nguyễn Hiền','Phường Bình Thới, TP.HCM',386,'PX_BINH_THOI'),('HCM79_037','THPT Nguyễn Huệ','Phường Long Bình, TP.HCM',480,'PX_LONG_BINH'),('HCM79_039','THPT Nguyễn Hữu Huân','Phường Thủ Đức, TP.HCM',342,'PX_THU_DUC'),('HCM79_040','THPT Nguyễn Hữu Thọ','Phường Xóm Chiếu, TP.HCM',345,'PX_XOM_CHIEU'),('HCM79_041','THPT Nguyễn Khuyến','Phường Hòa Hưng, TP.HCM',392,'PX_HOA_HUNG'),('HCM79_043','THPT Nguyễn Thái Bình','Phường Tân Hòa, TP.HCM',338,'PX_TAN_HOA'),('HCM79_044','THPT Nguyễn Thị Diệu','Phường Xuân Hòa, TP.HCM',449,'PX_XUAN_HOA'),('HCM79_045','THPT Nguyễn Thị Minh Khai','Phường Xuân Hòa, TP.HCM',500,'PX_XUAN_HOA'),('HCM79_047','THPT Nguyễn Trãi','Phường Xóm Chiếu, TP.HCM',451,'PX_XOM_CHIEU'),('HCM79_048','THPT Nguyễn Trung Trực','Phường An Hội Đông, TP.HCM',371,'PX_AN_HOI_DONG'),('HCM79_049','THPT Nguyễn Văn Linh','Phường Bình Đông, TP.HCM',401,'PX_BINH_DONG'),('HCM79_050','THPT Nguyễn Văn Tăng','Phường Long Bình, TP.HCM',452,'PX_LONG_BINH'),('HCM79_051','THPT Phạm Phú Thứ','Phường Bình Tiên, TP.HCM',350,'PX_BINH_TIEN'),('HCM79_052','THPT Phan Đăng Lưu','Phường Bình Lợi Trung, TP.HCM',321,'PX_BINH_LOI_TRUNG'),('HCM79_054','THPT Phước Long','Phường Phước Long, TP.HCM',323,'PX_PHUOC_LONG'),('HCM79_055','THPT Tạ Quang Bửu','Phường Bình Đông, TP.HCM',375,'PX_BINH_DONG'),('HCM79_056','THPT Tam Phú','Phường Tam Bình, TP.HCM',410,'PX_TAM_BINH'),('HCM79_059','THPT Tây Thạnh','Phường Tây Thạnh, TP.HCM',495,'PX_TAY_THANH'),('HCM79_060','THPT Ten Lơ Man','Phường Bến Thành, TP.HCM',441,'PX_BEN_THANH'),('HCM79_061','THPT Thanh Đa','Phường Bình Thạnh, TP.HCM',365,'PX_BINH_THANH'),('HCM79_062','THPT Thạnh Lộc','Phường An Phú Đông, TP.HCM',462,'PX_AN_PHU_DONG'),('HCM79_063','THPT Thủ Đức','Phường Thủ Đức, TP.HCM',400,'PX_THU_DUC'),('HCM79_064','THPT Thủ Thiêm','Phường Bình Trưng, TP.HCM',445,'PX_BINH_TRUNG'),('HCM79_065','THPT Trần Hưng Đạo','Phường An Nhơn, TP.HCM',436,'PX_AN_NHON'),('HCM79_067','THPT Trần Khai Nguyên','Phường An Đông, TP.HCM',423,'PX_AN_DONG'),('HCM79_068','THPT Trần Phú','Phường Phú Thọ Hòa, TP.HCM',338,'PX_PHU_THO_HOA'),('HCM79_070','THPT Trần Văn Giàu','Phường Bình Lợi Trung, TP.HCM',441,'PX_BINH_LOI_TRUNG'),('HCM79_072','THPT Trường Chinh','Phường Đông Hưng Thuận, TP.HCM',487,'PX_DONG_HUNG_THUAN'),('HCM79_073','THPT Vĩnh Lộc','Phường Bình Tân, TP.HCM',452,'PX_BINH_TAN'),('HCM79_074','THPT Võ Thị Sáu','Phường Gia Định, TP.HCM',413,'PX_GIA_DINH'),('HCM79_075','THPT Võ Trường Toản','Phường Tân Thới Hiệp, TP.HCM',455,'PX_TAN_THOI_HIEP'),('HCM79_076','THPT Võ Văn Kiệt','Phường Phú Định, TP.HCM',348,'PX_PHU_DINH'),('HCM79_082','THCS và THPT Diên Hồng','Phường Diên Hồng, TP.HCM',408,'PX_DIEN_HONG'),('HCM79_164','THPT Hòa Bình','Phường Tân Phú, TP.HCM',351,'PX_TAN_PHU'),('HCM79_166','THPT Lê Thánh Tông','Phường Tân Sơn Nhì, TP.HCM',404,'PX_TAN_SON_NHI'),('HCM79_172','THPT Nguyễn Tri Phương','Phường An Hội Tây, TP.HCM',363,'PX_AN_HOI_TAY'),('HCM79_177','THPT Tân Phú','Phường Tân Phú, TP.HCM',448,'PX_TAN_PHU'),('HCM79_179','THPT Thái Bình Dương','Phường Tân Sơn Hòa, TP.HCM',369,'PX_TAN_SON_HOA'),('HCM79_181','THPT Trí Đức','Phường Tân Phú, TP.HCM',348,'PX_TAN_PHU'),('HCM79_187','THPT Việt Anh','Phường An Hội Tây, TP.HCM',422,'PX_AN_HOI_TAY'),('HCM79_191','THCS và THPT Phan Bội Châu','Phường Bình Tây, TP.HCM',486,'PX_BINH_TAY'),('HCM79_193','THCS và THPT Bắc Sơn','Phường Đông Hưng Thuận, TP.HCM',492,'PX_DONG_HUNG_THUAN'),('HCM79_205','THCS và THPT Lạc Hồng','Phường Trung Mỹ Tây, TP.HCM',410,'PX_TRUNG_MY_TAY'),('HCM79_215','THCS và THPT Hồng Hà','Phường Gò Vấp, TP.HCM',417,'PX_GO_VAP'),('HCM79_220','THPT An Dương Vương','Phường Thủ Đức, TP.HCM',456,'PX_THU_DUC'),('HCM79_223','THPT Đông Dương','Phường An Phú Đông, TP.HCM',351,'PX_AN_PHU_DONG'),('HCM79_225','THPT Hưng Đạo','Phường Đức Nhuận, TP.HCM',319,'PX_DUC_NHUAN'),('HCM79_226','THPT Lam Sơn','Phường Thạnh Mỹ Tây, TP.HCM',449,'PX_THANH_MY_TAY'),('HCM79_227','THPT Lý Thái Tổ','Phường An Nhơn, TP.HCM',450,'PX_AN_NHON'),('HCM79_228','THPT Minh Đức','Phường Phú Thọ Hòa, TP.HCM',495,'PX_PHU_THO_HOA'),('HCM79_230','THPT Quốc Trí','Phường Phú Lâm, TP.HCM',371,'PX_PHU_LAM'),('HCM79_233','THPT Thủ Khoa Huân','Phường Tây Thạnh, TP.HCM',342,'PX_TAY_THANH'),('HCM79_235','THPT Trần Quốc Tuấn','Phường Bình Thới, TP.HCM',470,'PX_BINH_THOI'),('HCM79_236','THPT Việt Nhật','Phường Hạnh Thông, TP.HCM',484,'PX_HANH_THONG'),('HCM79_237','THPT Việt Mỹ Anh','Phường Bình Thới, TP.HCM',410,'PX_BINH_THOI'),('HCM79_238','THPT Việt Âu','Phường Tân Thới Hiệp, TP.HCM',467,'PX_TAN_THOI_HIEP'),('HCM79_239','THPT Vĩnh Viễn','Phường Tân Sơn Nhì, TP.HCM',383,'PX_TAN_SON_NHI'),('HCM79_249','THPT Thăng Long','Phường Chợ Lớn, TP.HCM',418,'PX_CHO_LON'),('HCM79_401','THPT An Mỹ','Phường Bình Dương, TP.HCM',407,'PX_BINH_DUONG'),('HCM79_402','THPT Bến Cát','Phường Bến Cát, TP.HCM',369,'PX_BEN_CAT'),('HCM79_405','THPT chuyên Hùng Vương','Phường Thủ Dầu Một, TP.HCM',425,'PX_THU_DAU_MOT'),('HCM79_407','THPT Huỳnh Văn Nghệ','Phường Tân Uyên, TP.HCM',497,'PX_TAN_UYEN'),('HCM79_414','THPT Tân Phước Khánh','Phường Tân Khánh, TP.HCM',387,'PX_TAN_KHANH'),('HCM79_415','THPT Tây Nam','Phường Phú An, TP.HCM',341,'PX_PHU_AN'),('HCM79_416','THPT Thái Hòa','Phường Tân Khánh, TP.HCM',326,'PX_TAN_KHANH'),('HCM79_419','THPT Võ Minh Đức','Phường Thủ Dầu Một, TP.HCM',349,'PX_THU_DAU_MOT'),('HCM79_434','THPT Bàu Bàng','Xã Bàu Bàng, TP.HCM',303,'XA_BAU_BANG'),('HCM79_436','THPT Lê Lợi','Xã Bắc Tân Uyên, TP.HCM',474,'XA_BAC_TAN_UYEN'),('HCM79_438','THPT Phước Hòa','Xã Phước Hòa, TP.HCM',330,'XA_PHUOC_HOA'),('HCM79_439','THPT Phước Vĩnh','Xã Phú Giáo, TP.HCM',328,'XA_PHU_GIAO'),('HCM79_440','THPT Thanh Tuyền','Phường Tây Nam, TP.HCM',349,'PX_TAY_NAM'),('HCM79_441','THPT Thường Tân','Xã Thường Tân, TP.HCM',470,'XA_THUONG_TAN'),('HCM79_701','THPT chuyên Lê Quý Đôn','Phường Phước Thắng, TP.HCM',443,'PX_PHUOC_THANG'),('HCM79_702','THPT Bà Rịa','Phường Bà Rịa, TP.HCM',470,'PX_BA_RIA'),('HCM79_703','THPT Châu Thành','Phường Bà Rịa, TP.HCM',389,'PX_BA_RIA'),('HCM79_705','THPT Hắc Dịch','Phường Tân Thành, TP.HCM',469,'PX_TAN_THANH'),('HCM79_707','THPT Nguyễn Huệ - Bà Rịa - Vũng Tàu','Phường Rạch Dừa, TP.HCM',430,'PX_RACH_DUA'),('HCM79_709','THPT Phú Mỹ','Phường Phú Mỹ, TP.HCM',482,'PX_PHU_MY'),('HCM79_710','THPT Trần Hưng Đạo - Bà Rịa - Vũng Tàu','Phường Tân Hải, TP.HCM',415,'PX_TAN_HAI'),('HCM79_730','THPT Bưng Riềng','Xã Xuyên Mộc, TP.HCM',487,'XA_XUYEN_MOC'),('HCM79_731','THPT Dương Bạch Mai','Xã Phước Hải, TP.HCM',316,'XA_PHUOC_HAI'),('HCM79_732','THPT Hòa Bình','Xã Hòa Hội, TP.HCM',382,'XA_HOA_HOI'),('HCM79_733','THPT Hòa Hội','Xã Hòa Hội, TP.HCM',481,'XA_HOA_HOI'),('HCM79_734','THPT Long Hải - Phước Tỉnh','Xã Long Hải, TP.HCM',309,'XA_LONG_HAI'),('HCM79_735','THPT Minh Đạm','Xã Long Hải, TP.HCM',406,'XA_LONG_HAI'),('HCM79_740','THPT Phước Bửu','Xã Hồ Tràm, TP.HCM',318,'XA_HO_TRAM'),('HCM79_745','THPT Xuyên Mộc','Xã Hồ Tràm, TP.HCM',362,'XA_HO_TRAM'),('HCM79_760','THPT Võ Thị Sáu - Côn Đảo','Đặc khu Côn Đảo, TP.HCM',490,'DK_CON_DAO'),('HCM79_X_AN_NGHIA','THPT An Nghĩa','Xã An Thới Đông, TP.HCM',401,'XA_AN_THOI_DONG'),('HCM79_X_AN_NHON_TAY','THPT An Nhơn Tây','Xã An Nhơn Tây, TP.HCM',451,'XA_AN_NHON_TAY'),('HCM79_X_BA_DIEM','THPT Bà Điểm','Xã Bà Điểm, TP.HCM',433,'XA_BA_DIEM'),('HCM79_X_BINH_AN','THPT Bình An','Phường Đông Hòa, TP.HCM',343,'PX_DONG_HOA'),('HCM79_X_BINH_CHANH','THPT Bình Chánh','Xã Bình Chánh, TP.HCM',340,'XA_BINH_CHANH'),('HCM79_X_CAN_THANH','THPT Cần Thạnh','Xã Cần Giờ, TP.HCM',431,'XA_CAN_GIO'),('HCM79_X_CU_CHI','THPT Củ Chi','Xã Củ Chi, TP.HCM',350,'XA_CU_CHI'),('HCM79_X_DA_PHUOC','THPT Đa Phước','Xã Bình Chánh, TP.HCM',467,'XA_BINH_CHANH'),('HCM79_X_DI_AN','THPT Dĩ An','Phường Dĩ An, TP.HCM',475,'PX_DI_AN'),('HCM79_X_DUONG_VAN_DU','THPT Dương Văn Dương','Xã Nhà Bè, TP.HCM',432,'XA_NHA_BE'),('HCM79_X_HOA_HOI','THPT Hòa Hội','Xã Hòa Hội, TP.HCM',439,'XA_HOA_HOI'),('HCM79_X_HO_THI_BI','THPT Hồ Thị Bi','Xã Hóc Môn, TP.HCM',322,'XA_HOC_MON'),('HCM79_X_LE_MINH_XUAN','THPT Lê Minh Xuân','Xã Tân Nhựt, TP.HCM',407,'XA_TAN_NHUT'),('HCM79_X_LE_QUY_DON_B','THPT chuyên Lê Quý Đôn','Phường Phước Thắng, TP.HCM',358,'PX_PHUOC_THANG'),('HCM79_X_LONG_THOI','THPT Long Thới','Xã Hiệp Phước, TP.HCM',375,'XA_HIEP_PHUOC'),('HCM79_X_NGO_QUYEN_BR','THPT Ngô Quyền - Bà Rịa - Vũng Tàu','Xã Nghĩa Thành, TP.HCM',408,'XA_NGHIA_THANH'),('HCM79_X_NGUYEN_AN_NI','THPT Nguyễn An Ninh - Bình Dương','Phường Dĩ An, TP.HCM',345,'PX_DI_AN'),('HCM79_X_NGUYEN_BINH_','THPT Nguyễn Bỉnh Khiêm','Phường Tam Long, TP.HCM',493,'PX_TAM_LONG'),('HCM79_X_NGUYEN_DINH_','THPT Nguyễn Đình Chiểu','Phường Phú Lợi, TP.HCM',327,'PX_PHU_LOI'),('HCM79_X_NGUYEN_DU_BR','THPT Nguyễn Du - Bà Rịa - Vũng Tàu','Xã Ngãi Giao, TP.HCM',481,'XA_NGAI_GIAO'),('HCM79_X_NGUYEN_HUU_C','THPT Nguyễn Hữu Cầu','Xã Hóc Môn, TP.HCM',336,'XA_HOC_MON'),('HCM79_X_NGUYEN_HUU_T','THPT Nguyễn Hữu Tiến','Xã Bà Điểm, TP.HCM',347,'XA_BA_DIEM'),('HCM79_X_NGUYEN_KHUYE','THPT Nguyễn Khuyến - Bình Dương','Phường Bình Dương, TP.HCM',440,'PX_BINH_DUONG'),('HCM79_X_NGUYEN_THI_M','THPT Nguyễn Thị Minh Khai - Bình Dương','Phường Bình Dương, TP.HCM',485,'PX_BINH_DUONG'),('HCM79_X_NGUYEN_TRAI_','THPT Nguyễn Trãi - Bình Dương','Phường Bình Dương, TP.HCM',412,'PX_BINH_DUONG'),('HCM79_X_NGUYEN_VAN_C','THPT Nguyễn Văn Cừ','Xã Hóc Môn, TP.HCM',356,'XA_HOC_MON'),('HCM79_X_PHAM_VAN_SAN','THPT Phạm Văn Sáng','Xã Xuân Thới Sơn, TP.HCM',418,'XA_XUAN_THOI_SON'),('HCM79_X_PHONG_PHU','THPT Phong Phú','Xã Bình Hưng, TP.HCM',372,'XA_BINH_HUNG'),('HCM79_X_PHUOC_KIEN','THPT Phước Kiển','Xã Nhà Bè, TP.HCM',489,'XA_NHA_BE'),('HCM79_X_QUANG_TRUNG','THPT Quang Trung','Xã Củ Chi, TP.HCM',339,'XA_CU_CHI'),('HCM79_X_TAN_THONG_HO','THPT Tân Thông Hội','Xã Tân An Hội, TP.HCM',371,'XA_TAN_AN_HOI'),('HCM79_X_TAN_TUC','THPT Tân Túc','Xã Tân Nhựt, TP.HCM',407,'XA_TAN_NHUT'),('HCM79_X_THANH_AN','THCS và THPT Thạnh An','Xã Thạnh An, TP.HCM',417,'XA_THANH_AN_CAN_GIO'),('HCM79_X_TRAN_PHU_BR','THPT Trần Phú - Bà Rịa - Vũng Tàu','Xã Kim Long, TP.HCM',471,'XA_KIM_LONG'),('HCM79_X_TRAN_VAN_ON','THPT Trần Văn Ơn','Phường Thuận An, TP.HCM',467,'PX_THUAN_AN'),('HCM79_X_TRINH_HOAI_D','THPT Trịnh Hoài Đức','Phường Thuận An, TP.HCM',390,'PX_THUAN_AN'),('HCM79_X_TRUNG_LAP','THPT Trung Lập','Xã An Nhơn Tây, TP.HCM',432,'XA_AN_NHON_TAY'),('HCM79_X_TRUNG_PHU','THPT Trung Phú','Xã Củ Chi, TP.HCM',434,'XA_CU_CHI'),('THPT01','THPT Nguyễn Thượng Hiền','649 Hoàng Văn Thụ, phường Tân Sơn Nhất, TP.HCM',300,'PX_TAN_SON_NHAT'),('THPT02','THPT Gia Định','44 Võ Oanh, phường Thạnh Mỹ Tây, TP.HCM',350,'PX_THANH_MY_TAY'),('THPT03','THPT Phú Nhuận','5 Hoàng Minh Giám, phường Đức Nhuận, TP.HCM',400,'PX_DUC_NHUAN');
/*!40000 ALTER TABLE `truong_thpt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tui_bai_thi`
--

DROP TABLE IF EXISTS `tui_bai_thi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tui_bai_thi` (
  `maTuiBaiThi` varchar(20) NOT NULL,
  `maKyThi` varchar(20) NOT NULL,
  `maMon` varchar(20) NOT NULL,
  `maPhong` varchar(20) NOT NULL,
  `maBi` varchar(30) NOT NULL,
  `trangThai` varchar(30) NOT NULL,
  PRIMARY KEY (`maTuiBaiThi`),
  KEY `fk_tbt_mon` (`maMon`),
  KEY `fk_tbt_pt` (`maPhong`),
  KEY `idx_tbt_kythi` (`maKyThi`),
  CONSTRAINT `fk_tbt_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`),
  CONSTRAINT `fk_tbt_mon` FOREIGN KEY (`maMon`) REFERENCES `mon_thi` (`maMon`),
  CONSTRAINT `fk_tbt_pt` FOREIGN KEY (`maPhong`) REFERENCES `phong_thi` (`maPhong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tui_bai_thi`
--

LOCK TABLES `tui_bai_thi` WRITE;
/*!40000 ALTER TABLE `tui_bai_thi` DISABLE KEYS */;
INSERT INTO `tui_bai_thi` VALUES ('T26_ANH','KT2026','MON_ANH','P26_NGO_SI_LIEN_01','BI26_ANH','Đã chấm xong'),('T26_TOAN','KT2026','MON_TOAN','P26_NGO_SI_LIEN_01','BI26_TOAN','Đã chấm xong'),('T26_VAN','KT2026','MON_VAN','P26_NGO_SI_LIEN_01','BI26_VAN','Đã chấm xong'),('TUI_ANH','KT2026','MON_ANH','P001','BI_A01','Đã chấm xong'),('TUI_TOAN','KT2026','MON_TOAN','P001','BI_T01','Đã chấm xong'),('TUI_VAN','KT2026','MON_VAN','P001','BI_V01','Đã chấm xong');
/*!40000 ALTER TABLE `tui_bai_thi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vai_tro`
--

DROP TABLE IF EXISTS `vai_tro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vai_tro` (
  `maVaiTro` varchar(20) NOT NULL,
  `tenVaiTro` varchar(100) NOT NULL,
  `moTa` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maVaiTro`),
  UNIQUE KEY `tenVaiTro` (`tenVaiTro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vai_tro`
--

LOCK TABLES `vai_tro` WRITE;
/*!40000 ALTER TABLE `vai_tro` DISABLE KEYS */;
INSERT INTO `vai_tro` VALUES ('VT_HDPK','Hội đồng phúc khảo','Cập nhật điểm phúc khảo và biên bản giải trình'),('VT_HDT','Hội đồng thi','Cập nhật điểm thi theo túi bài và mã phách'),('VT_SO','Cán bộ Sở GD&ĐT','Phê duyệt chỉ tiêu, kết quả tuyển sinh và xuất báo cáo thống kê'),('VT_THCS','Cán bộ Trường THCS','Lập hồ sơ dự thi và cấp tài khoản cho học sinh lớp 9'),('VT_THPT','Cán bộ Trường THPT','Tiếp nhận danh sách trúng tuyển và xác nhận nhập học'),('VT_TS','Thí sinh','Đăng ký nguyện vọng và tra cứu kết quả');
/*!40000 ALTER TABLE `vai_tro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vai_tro_quyen`
--

DROP TABLE IF EXISTS `vai_tro_quyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vai_tro_quyen` (
  `maVaiTro` varchar(20) NOT NULL,
  `maQuyen` varchar(20) NOT NULL,
  PRIMARY KEY (`maVaiTro`,`maQuyen`),
  KEY `fk_vtq_quyen` (`maQuyen`),
  CONSTRAINT `fk_vtq_quyen` FOREIGN KEY (`maQuyen`) REFERENCES `quyen` (`maQuyen`),
  CONSTRAINT `fk_vtq_vaitro` FOREIGN KEY (`maVaiTro`) REFERENCES `vai_tro` (`maVaiTro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vai_tro_quyen`
--

LOCK TABLES `vai_tro_quyen` WRITE;
/*!40000 ALTER TABLE `vai_tro_quyen` DISABLE KEYS */;
INSERT INTO `vai_tro_quyen` VALUES ('VT_HDPK','Q_CN_PK'),('VT_HDT','Q_CN_DIEM'),('VT_SO','Q_BC_TK'),('VT_SO','Q_CN_DIEM'),('VT_SO','Q_CN_PK'),('VT_SO','Q_PB_CT'),('VT_SO','Q_PD_KQTS'),('VT_SO','Q_PQ_ND'),('VT_THCS','Q_LAP_HS'),('VT_THPT','Q_TN_DSTT'),('VT_THPT','Q_XN_NH'),('VT_TS','Q_CN_NV'),('VT_TS','Q_DK_NV'),('VT_TS','Q_TC_DIEM');
/*!40000 ALTER TABLE `vai_tro_quyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `vw_danhsachtrungtuyen`
--

DROP TABLE IF EXISTS `vw_danhsachtrungtuyen`;
/*!50001 DROP VIEW IF EXISTS `vw_danhsachtrungtuyen`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_danhsachtrungtuyen` AS SELECT
 1 AS `maThiSinh`,
  1 AS `soBaoDanh`,
  1 AS `hoTen`,
  1 AS `maKyThi`,
  1 AS `maTruongTHPT`,
  1 AS `tenTruongTHPT`,
  1 AS `tongDiemXetTuyen`,
  1 AS `nguyenVongTrungTuyen`,
  1 AS `ketQua`,
  1 AS `trangThai` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_thongketuyensinhtheotruong`
--

DROP TABLE IF EXISTS `vw_thongketuyensinhtheotruong`;
/*!50001 DROP VIEW IF EXISTS `vw_thongketuyensinhtheotruong`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_thongketuyensinhtheotruong` AS SELECT
 1 AS `maKyThi`,
  1 AS `maTruongTHPT`,
  1 AS `tenTruongTHPT`,
  1 AS `soThiSinhTrungTuyen` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `xac_nhan_nhap_hoc`
--

DROP TABLE IF EXISTS `xac_nhan_nhap_hoc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xac_nhan_nhap_hoc` (
  `maXacNhan` varchar(20) NOT NULL,
  `maHoSoNhapHoc` varchar(20) NOT NULL,
  `trangThaiNhapHoc` varchar(30) NOT NULL,
  `maCanBo` varchar(20) NOT NULL,
  `thoiGianXacNhan` datetime NOT NULL,
  `ghiChu` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maXacNhan`),
  UNIQUE KEY `maHoSoNhapHoc` (`maHoSoNhapHoc`),
  KEY `fk_xnnh_nd` (`maCanBo`),
  CONSTRAINT `fk_xnnh_hsnh` FOREIGN KEY (`maHoSoNhapHoc`) REFERENCES `ho_so_nhap_hoc` (`maHoSoNhapHoc`),
  CONSTRAINT `fk_xnnh_nd` FOREIGN KEY (`maCanBo`) REFERENCES `nguoi_dung` (`maNguoiDung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xac_nhan_nhap_hoc`
--

LOCK TABLES `xac_nhan_nhap_hoc` WRITE;
/*!40000 ALTER TABLE `xac_nhan_nhap_hoc` DISABLE KEYS */;
INSERT INTO `xac_nhan_nhap_hoc` VALUES ('XN26_01','NH26_01','Đã nhập học','ND_THPT01','2026-06-28 09:00:00','Dữ liệu kiểm thử lịch sử'),('XN26_02','NH26_02','Đã nhập học','ND_THPT01','2026-06-28 09:10:00','Dữ liệu kiểm thử lịch sử'),('XN26_03','NH26_03','Đã nhập học','ND_THPT01','2026-06-28 09:20:00','Dữ liệu kiểm thử lịch sử'),('XN26_04','NH26_04','Đã nhập học','ND_THPT01','2026-06-28 09:30:00','Dữ liệu kiểm thử lịch sử'),('XN26_05','NH26_05','Đã nhập học','ND_THPT01','2026-06-28 09:40:00','Dữ liệu kiểm thử lịch sử'),('XN26_07','NH26_07','Đã nhập học','ND_THPT01','2026-06-28 10:00:00','Dữ liệu kiểm thử lịch sử'),('XN26_08','NH26_08','Đã nhập học','ND_THPT01','2026-06-28 10:01:00','Dữ liệu kiểm thử lịch sử'),('XN26_09','NH26_09','Đã nhập học','ND_THPT01','2026-06-28 10:02:00','Dữ liệu kiểm thử lịch sử'),('XN26_10','NH26_10','Đã nhập học','ND_THPT01','2026-06-28 10:03:00','Dữ liệu kiểm thử lịch sử'),('XN26_11','NH26_11','Đã nhập học','ND_THPT01','2026-06-28 10:04:00','Dữ liệu kiểm thử lịch sử'),('XN26_12','NH26_12','Đã nhập học','ND_THPT01','2026-06-28 10:05:00','Dữ liệu kiểm thử lịch sử'),('XN26_13','NH26_13','Đã nhập học','ND_THPT01','2026-06-28 10:06:00','Dữ liệu kiểm thử lịch sử'),('XN26_14','NH26_14','Đã nhập học','ND_THPT01','2026-06-28 10:07:00','Dữ liệu kiểm thử lịch sử'),('XN26_15','NH26_15','Đã nhập học','ND_THPT01','2026-06-28 10:08:00','Dữ liệu kiểm thử lịch sử'),('XN26_16','NH26_16','Đã nhập học','ND_THPT01','2026-06-28 10:09:00','Dữ liệu kiểm thử lịch sử'),('XN26_17','NH26_17','Đã nhập học','ND_THPT01','2026-06-28 10:10:00','Dữ liệu kiểm thử lịch sử'),('XN26_18','NH26_18','Đã nhập học','ND_THPT01','2026-06-28 10:11:00','Dữ liệu kiểm thử lịch sử'),('XN26_19','NH26_19','Đã nhập học','ND_THPT01','2026-06-28 10:12:00','Dữ liệu kiểm thử lịch sử'),('XN26_20','NH26_20','Đã nhập học','ND_THPT01','2026-06-28 10:13:00','Dữ liệu kiểm thử lịch sử'),('XN26_21','NH26_21','Đã nhập học','ND_THPT01','2026-06-28 10:14:00','Dữ liệu kiểm thử lịch sử'),('XN26_22','NH26_22','Đã nhập học','ND_THPT01','2026-06-28 10:15:00','Dữ liệu kiểm thử lịch sử'),('XN26_23','NH26_23','Đã nhập học','ND_THPT01','2026-06-28 10:16:00','Dữ liệu kiểm thử lịch sử'),('XN26_24','NH26_24','Đã nhập học','ND_THPT01','2026-06-28 10:17:00','Dữ liệu kiểm thử lịch sử'),('XN26_25','NH26_25','Đã nhập học','ND_THPT01','2026-06-28 10:18:00','Dữ liệu kiểm thử lịch sử'),('XN26_26','NH26_26','Đã nhập học','ND_THPT01','2026-06-28 10:19:00','Dữ liệu kiểm thử lịch sử'),('XN26_27','NH26_27','Đã nhập học','ND_THPT01','2026-06-28 10:20:00','Dữ liệu kiểm thử lịch sử'),('XN26_28','NH26_28','Đã nhập học','ND_THPT01','2026-06-28 10:21:00','Dữ liệu kiểm thử lịch sử'),('XN26_29','NH26_29','Đã nhập học','ND_THPT01','2026-06-28 10:22:00','Dữ liệu kiểm thử lịch sử'),('XN26_30','NH26_30','Đã nhập học','ND_THPT01','2026-06-28 10:23:00','Dữ liệu kiểm thử lịch sử'),('XN26_31','NH26_31','Đã nhập học','ND_THPT01','2026-06-28 10:24:00','Dữ liệu kiểm thử lịch sử');
/*!40000 ALTER TABLE `xac_nhan_nhap_hoc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'tuyen_sinh_10'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_DemNguyenVongTheoTruong` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_DemNguyenVongTheoTruong`(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_thuTuUuTien INT) RETURNS int(11)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_soLuong INT DEFAULT 0;
    SELECT COUNT(*) INTO v_soLuong
    FROM NGUYEN_VONG nv
    JOIN HO_SO_DU_THI hs ON nv.maHoSo = hs.maHoSo
    WHERE nv.maTruongTHPT = p_maTruongTHPT
      AND hs.maKyThi = p_maKyThi
      AND nv.thuTuUuTien = p_thuTuUuTien
      AND nv.trangThai = 'Đã xác nhận';
    RETURN v_soLuong;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_DemThiSinhTrungTuyen` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_DemThiSinhTrungTuyen`(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci) RETURNS int(11)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_soLuong INT DEFAULT 0;
    SELECT COUNT(*) INTO v_soLuong
    FROM KET_QUA_XET_TUYEN kq
    JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
    WHERE kq.maTruongTrungTuyen = p_maTruongTHPT
      AND hs.maKyThi = p_maKyThi
      AND kq.ketQua = 'Trúng tuyển'
      AND kq.trangThai = 'Đã phê duyệt';
    RETURN v_soLuong;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_TinhTongDiemXetTuyen` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_TinhTongDiemXetTuyen`(p_maHoSo VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maHeXetTuyen VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci) RETURNS decimal(5,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_diemToan DECIMAL(5,2) DEFAULT 0;
    DECLARE v_diemVan DECIMAL(5,2) DEFAULT 0;
    DECLARE v_diemAnh DECIMAL(5,2) DEFAULT 0;
    DECLARE v_diemChuyen DECIMAL(5,2) DEFAULT 0;
    DECLARE v_diemUuTien DECIMAL(5,2) DEFAULT 0;
    DECLARE v_tongDiem DECIMAL(5,2) DEFAULT 0;
    DECLARE v_heSoToan DECIMAL(4,2) DEFAULT 1;
    DECLARE v_heSoVan DECIMAL(4,2) DEFAULT 1;
    DECLARE v_heSoAnh DECIMAL(4,2) DEFAULT 1;
    DECLARE v_heSoChuyen DECIMAL(4,2) DEFAULT 2;
    DECLARE v_diemUuTienToiDa DECIMAL(4,2) DEFAULT NULL;

    
    SELECT COALESCE(MAX(CASE WHEN bt.maMon = 'MON_TOAN' THEN COALESCE(dpk.diemPhucKhao, dt.diem) END), 0),
           COALESCE(MAX(CASE WHEN bt.maMon = 'MON_VAN'  THEN COALESCE(dpk.diemPhucKhao, dt.diem) END), 0),
           COALESCE(MAX(CASE WHEN bt.maMon = 'MON_ANH'  THEN COALESCE(dpk.diemPhucKhao, dt.diem) END), 0),
           COALESCE(MAX(CASE WHEN bt.maMon = 'MON_CHUYEN' THEN COALESCE(dpk.diemPhucKhao, dt.diem) END), 0)
    INTO v_diemToan, v_diemVan, v_diemAnh, v_diemChuyen
    FROM PHAN_BO_THI_SINH pb
    JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo
    JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
    LEFT JOIN DIEM_PHUC_KHAO dpk ON dpk.maDiemThi = dt.maDiemThi AND dpk.trangThai = 'Đã cập nhật'
    WHERE pb.maHoSo = p_maHoSo;

    
    SELECT COALESCE(SUM(dtut.mucUuTien), 0)
    INTO v_diemUuTien
    FROM HO_SO_DU_THI hs
    JOIN THI_SINH_UU_TIEN tsut ON tsut.maThiSinh = hs.maThiSinh
    JOIN DOI_TUONG_UU_TIEN dtut ON dtut.maDoiTuong = tsut.maDoiTuong
    WHERE hs.maHoSo = p_maHoSo;

    
    SELECT COALESCE(CAST(JSON_UNQUOTE(JSON_EXTRACT(noiDungQuyTac, '$.heSoToan')) AS DECIMAL(4,2)), 1),
           COALESCE(CAST(JSON_UNQUOTE(JSON_EXTRACT(noiDungQuyTac, '$.heSoVan')) AS DECIMAL(4,2)), 1),
           COALESCE(CAST(JSON_UNQUOTE(JSON_EXTRACT(noiDungQuyTac, '$.heSoAnh')) AS DECIMAL(4,2)), 1),
           COALESCE(CAST(JSON_UNQUOTE(JSON_EXTRACT(noiDungQuyTac, '$.heSoMonChuyen')) AS DECIMAL(4,2)), 2),
           CAST(JSON_UNQUOTE(JSON_EXTRACT(noiDungQuyTac, '$.diemUuTienToiDa')) AS DECIMAL(4,2))
    INTO v_heSoToan, v_heSoVan, v_heSoAnh, v_heSoChuyen, v_diemUuTienToiDa
    FROM QUY_TAC_XET_TUYEN
    WHERE trangThaiApDung = 'Đang áp dụng'
    ORDER BY maQuyTac
    LIMIT 1;

    IF v_diemUuTienToiDa IS NOT NULL AND v_diemUuTien > v_diemUuTienToiDa THEN
        SET v_diemUuTien = v_diemUuTienToiDa;
    END IF;

    IF p_maHeXetTuyen = 'HE_CHUYEN' THEN
        SET v_tongDiem = (v_diemToan * v_heSoToan) + (v_diemVan * v_heSoVan) + (v_diemAnh * v_heSoAnh) + (v_diemChuyen * v_heSoChuyen) + v_diemUuTien;
    ELSE
        SET v_tongDiem = (v_diemToan * v_heSoToan) + (v_diemVan * v_heSoVan) + (v_diemAnh * v_heSoAnh) + v_diemUuTien;
    END IF;

    RETURN v_tongDiem;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_TinhTyLeNhapHoc` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_TinhTyLeNhapHoc`(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci) RETURNS decimal(5,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_trungTuyen INT DEFAULT 0;
    DECLARE v_daNhapHoc INT DEFAULT 0;

    SET v_trungTuyen = fn_DemThiSinhTrungTuyen(p_maTruongTHPT, p_maKyThi);
    IF v_trungTuyen = 0 THEN
        RETURN 0.00;
    END IF;

    SELECT COUNT(*) INTO v_daNhapHoc
    FROM KET_QUA_XET_TUYEN kq
    JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
    JOIN HO_SO_NHAP_HOC hsnh ON hsnh.maKetQua = kq.maKetQua
    JOIN XAC_NHAN_NHAP_HOC xnnh ON xnnh.maHoSoNhapHoc = hsnh.maHoSoNhapHoc
    WHERE kq.maTruongTrungTuyen = p_maTruongTHPT
      AND hs.maKyThi = p_maKyThi
      AND kq.ketQua = 'Trúng tuyển'
      AND kq.trangThai = 'Đã phê duyệt'
      AND xnnh.trangThaiNhapHoc = 'Đã xác nhận nhập học';

    RETURN ROUND((v_daNhapHoc / v_trungTuyen) * 100, 2);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_CapNhatDiemPhucKhao` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_CapNhatDiemPhucKhao`(
    IN p_maDiemThi VARCHAR(20),
    IN p_diemPhucKhao DECIMAL(4,2),
    IN p_nguoiThucHien VARCHAR(20),
    IN p_bienBanGiaiTrinh VARCHAR(255),
    OUT p_maDiemPhucKhao VARCHAR(20)
)
BEGIN
    DECLARE v_diemBanDau DECIMAL(4,2) DEFAULT NULL;
    DECLARE v_existingPK VARCHAR(20) DEFAULT NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_diemPhucKhao < 0 OR p_diemPhucKhao > 10 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Điểm phúc khảo phải nằm trong khoảng từ 0 đến 10.';
    END IF;

    START TRANSACTION;

    SELECT diem INTO v_diemBanDau
    FROM DIEM_THI
    WHERE maDiemThi = p_maDiemThi
    FOR UPDATE;

    IF v_diemBanDau IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Không tìm thấy bản ghi điểm thi gốc để cập nhật phúc khảo.';
    END IF;

    IF p_diemPhucKhao <> v_diemBanDau AND (p_bienBanGiaiTrinh IS NULL OR TRIM(p_bienBanGiaiTrinh) = '') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Điểm phúc khảo thay đổi so với điểm ban đầu bắt buộc phải có biên bản giải trình.';
    END IF;

    SELECT maDiemPhucKhao INTO v_existingPK
    FROM DIEM_PHUC_KHAO
    WHERE maDiemThi = p_maDiemThi
    FOR UPDATE;

    IF v_existingPK IS NULL THEN
        SET p_maDiemPhucKhao = CONCAT('PK', LPAD(FLOOR(RAND() * 99999999), 8, '0'));
        INSERT INTO DIEM_PHUC_KHAO
            (maDiemPhucKhao, maDiemThi, diemBanDau, diemPhucKhao, trangThai, nguoiThucHien, thoiGianCapNhat, bienBanGiaiTrinh)
        VALUES
            (p_maDiemPhucKhao, p_maDiemThi, v_diemBanDau, p_diemPhucKhao, 'Đã cập nhật', p_nguoiThucHien, NOW(), NULLIF(TRIM(p_bienBanGiaiTrinh), ''));
    ELSE
        SET p_maDiemPhucKhao = v_existingPK;
        UPDATE DIEM_PHUC_KHAO
        SET diemBanDau = v_diemBanDau,
            diemPhucKhao = p_diemPhucKhao,
            trangThai = 'Đã cập nhật',
            nguoiThucHien = p_nguoiThucHien,
            thoiGianCapNhat = NOW(),
            bienBanGiaiTrinh = NULLIF(TRIM(p_bienBanGiaiTrinh), '')
        WHERE maDiemPhucKhao = v_existingPK;
    END IF;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_CapNhatDiemThi` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_CapNhatDiemThi`(
    IN p_maBaiThi VARCHAR(20),
    IN p_diem DECIMAL(4,2),
    IN p_nguoiCapNhat VARCHAR(20),
    OUT p_maDiemThi VARCHAR(20)
)
BEGIN
    DECLARE v_maPhach VARCHAR(30) DEFAULT NULL;
    DECLARE v_existingId VARCHAR(20) DEFAULT NULL;
    DECLARE v_existingStatus VARCHAR(30) DEFAULT NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_diem < 0 OR p_diem > 10 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Điểm thi phải nằm trong khoảng từ 0 đến 10.';
    END IF;

    START TRANSACTION;

    SELECT maPhach INTO v_maPhach
    FROM BAI_THI
    WHERE maBaiThi = p_maBaiThi
    FOR UPDATE;

    IF v_maPhach IS NULL OR TRIM(v_maPhach) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bài thi chưa có mã phách hợp lệ.';
    END IF;

    SELECT maDiemThi, trangThai INTO v_existingId, v_existingStatus
    FROM DIEM_THI
    WHERE maBaiThi = p_maBaiThi
    FOR UPDATE;

    IF v_existingStatus = 'Đã chốt' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Điểm thi đã chốt, không được phép chỉnh sửa.';
    END IF;

    IF v_existingId IS NULL THEN
        SET p_maDiemThi = CONCAT('DT', LPAD(FLOOR(RAND() * 99999999), 8, '0'));
        INSERT INTO DIEM_THI (maDiemThi, maBaiThi, diem, trangThai, nguoiCapNhat, thoiGianCapNhat)
        VALUES (p_maDiemThi, p_maBaiThi, p_diem, 'Đã cập nhật điểm', p_nguoiCapNhat, NOW());
    ELSE
        SET p_maDiemThi = v_existingId;
        UPDATE DIEM_THI
        SET diem = p_diem,
            trangThai = 'Đã cập nhật điểm',
            nguoiCapNhat = p_nguoiCapNhat,
            thoiGianCapNhat = NOW()
        WHERE maDiemThi = v_existingId;
    END IF;

    UPDATE BAI_THI
    SET trangThai = 'Đã cập nhật điểm'
    WHERE maBaiThi = p_maBaiThi;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_PheDuyetKetQuaTuyenSinh` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_PheDuyetKetQuaTuyenSinh`(
    IN p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
    IN p_nguoiPheDuyet VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
    OUT p_soLuongPheDuyet INT
)
BEGIN
    DECLARE v_countDuKien INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*) INTO v_countDuKien
    FROM KET_QUA_XET_TUYEN kq
    JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
    WHERE hs.maKyThi = p_maKyThi AND kq.trangThai = 'Dự kiến';

    IF v_countDuKien = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Không có kết quả xét tuyển dự kiến để phê duyệt.';
    END IF;

    
    UPDATE KET_QUA_XET_TUYEN kq
    JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
    SET kq.trangThai = 'Đã phê duyệt',
        kq.nguoiPheDuyet = p_nguoiPheDuyet,
        kq.thoiGianPheDuyet = NOW()
    WHERE hs.maKyThi = p_maKyThi
      AND kq.trangThai = 'Dự kiến';

    SET p_soLuongPheDuyet = ROW_COUNT();

    
    INSERT INTO NHAT_KY_HE_THONG (maNguoiDung, thaoTac, noiDung, doiTuongTacDong, maBanGhi)
    VALUES (p_nguoiPheDuyet, 'PHE_DUYET_KQTS', CONCAT('Phê duyệt ', p_soLuongPheDuyet, ' kết quả xét tuyển kỳ ', p_maKyThi), 'KET_QUA_XET_TUYEN', p_maKyThi);

    
    INSERT IGNORE INTO DANH_SACH_TRUNG_TUYEN (maDanhSach, maTruongTHPT, maKyThi, trangThaiTiepNhan)
    SELECT CONCAT('DS', LPAD(FLOOR(RAND() * 100000000), 8, '0')),
           kq.maTruongTrungTuyen, p_maKyThi, 'Chưa tiếp nhận'
    FROM KET_QUA_XET_TUYEN kq
    JOIN HO_SO_DU_THI hs ON hs.maHoSo = kq.maHoSo
    WHERE hs.maKyThi = p_maKyThi
      AND kq.ketQua = 'Trúng tuyển'
      AND kq.trangThai = 'Đã phê duyệt'
    GROUP BY kq.maTruongTrungTuyen;

    INSERT IGNORE INTO CHI_TIET_DS_TRUNG_TUYEN (maDanhSach, maKetQua)
    SELECT ds.maDanhSach, kq.maKetQua
    FROM DANH_SACH_TRUNG_TUYEN ds
    JOIN HO_SO_DU_THI hs ON hs.maKyThi = ds.maKyThi
    JOIN KET_QUA_XET_TUYEN kq ON kq.maHoSo = hs.maHoSo
                             AND kq.maTruongTrungTuyen = ds.maTruongTHPT
    WHERE ds.maKyThi = p_maKyThi
      AND kq.ketQua = 'Trúng tuyển'
      AND kq.trangThai = 'Đã phê duyệt';

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_XacNhanNhapHoc` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_XacNhanNhapHoc`(
    IN p_maHoSoNhapHoc VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
    IN p_maCanBo VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
    IN p_ghiChu VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
    OUT p_maXacNhan VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci
)
BEGIN
    DECLARE v_ketQua VARCHAR(30);
    DECLARE v_trangThaiKQ VARCHAR(30);
    DECLARE v_trangThaiTiepNhan VARCHAR(30);
    DECLARE v_daXacNhan INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*) INTO v_daXacNhan
    FROM XAC_NHAN_NHAP_HOC
    WHERE maHoSoNhapHoc = p_maHoSoNhapHoc;

    IF v_daXacNhan > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Thí sinh đã được xác nhận nhập học trước đó.';
    END IF;

    SELECT kq.ketQua, kq.trangThai, COALESCE(dstt.trangThaiTiepNhan, 'Chưa tiếp nhận')
    INTO v_ketQua, v_trangThaiKQ, v_trangThaiTiepNhan
    FROM HO_SO_NHAP_HOC hsnh
    JOIN KET_QUA_XET_TUYEN kq ON hsnh.maKetQua = kq.maKetQua
    JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
    LEFT JOIN DANH_SACH_TRUNG_TUYEN dstt
           ON dstt.maTruongTHPT = kq.maTruongTrungTuyen AND dstt.maKyThi = hs.maKyThi
    WHERE hsnh.maHoSoNhapHoc = p_maHoSoNhapHoc;

    IF v_ketQua <> 'Trúng tuyển' OR v_trangThaiKQ <> 'Đã phê duyệt' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Kết quả trúng tuyển của thí sinh chưa được phê duyệt chính thức.';
    END IF;

    IF v_trangThaiTiepNhan <> 'Đã tiếp nhận' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trường THPT chưa xác nhận tiếp nhận danh sách trúng tuyển.';
    END IF;

    
    UPDATE HO_SO_NHAP_HOC
    SET tinhTrangHoSo = 'Hợp lệ', ngayNop = CURRENT_DATE,
        ghiChu = COALESCE(NULLIF(p_ghiChu, ''), ghiChu)
    WHERE maHoSoNhapHoc = p_maHoSoNhapHoc;

    SET p_maXacNhan = CONCAT('XN', LPAD(FLOOR(RAND() * 999999), 6, '0'));

    INSERT INTO XAC_NHAN_NHAP_HOC (maXacNhan, maHoSoNhapHoc, trangThaiNhapHoc, maCanBo, thoiGianXacNhan, ghiChu)
    VALUES (p_maXacNhan, p_maHoSoNhapHoc, 'Đã xác nhận nhập học', p_maCanBo, NOW(), COALESCE(NULLIF(p_ghiChu, ''), 'Xác nhận nhập học trực tiếp tại trường'));

    INSERT INTO NHAT_KY_HE_THONG (maNguoiDung, thaoTac, noiDung, doiTuongTacDong, maBanGhi)
    VALUES (p_maCanBo, 'XAC_NHAN_NHAP_HOC', CONCAT('Xác nhận nhập học hồ sơ ', p_maHoSoNhapHoc), 'XAC_NHAN_NHAP_HOC', p_maXacNhan);

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_danhsachtrungtuyen`
--

/*!50001 DROP VIEW IF EXISTS `vw_danhsachtrungtuyen`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_danhsachtrungtuyen` AS select `ts`.`maThiSinh` AS `maThiSinh`,`pb`.`soBaoDanh` AS `soBaoDanh`,`ts`.`hoTen` AS `hoTen`,`hs`.`maKyThi` AS `maKyThi`,`thpt`.`maTruongTHPT` AS `maTruongTHPT`,`thpt`.`tenTruong` AS `tenTruongTHPT`,`kq`.`tongDiemXetTuyen` AS `tongDiemXetTuyen`,`kq`.`nguyenVongTrungTuyen` AS `nguyenVongTrungTuyen`,`kq`.`ketQua` AS `ketQua`,`kq`.`trangThai` AS `trangThai` from ((((`ket_qua_xet_tuyen` `kq` join `ho_so_du_thi` `hs` on(`kq`.`maHoSo` = `hs`.`maHoSo`)) join `thi_sinh` `ts` on(`hs`.`maThiSinh` = `ts`.`maThiSinh`)) join `phan_bo_thi_sinh` `pb` on(`hs`.`maHoSo` = `pb`.`maHoSo`)) join `truong_thpt` `thpt` on(`kq`.`maTruongTrungTuyen` = `thpt`.`maTruongTHPT`)) where `kq`.`ketQua` = 'Trúng tuyển' and `kq`.`trangThai` = 'Đã phê duyệt' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_thongketuyensinhtheotruong`
--

/*!50001 DROP VIEW IF EXISTS `vw_thongketuyensinhtheotruong`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_thongketuyensinhtheotruong` AS select `hs`.`maKyThi` AS `maKyThi`,`thpt`.`maTruongTHPT` AS `maTruongTHPT`,`thpt`.`tenTruong` AS `tenTruongTHPT`,count(`kq`.`maKetQua`) AS `soThiSinhTrungTuyen` from (((`truong_thpt` `thpt` join `ky_thi` `kt`) left join `ho_so_du_thi` `hs` on(`hs`.`maKyThi` = `kt`.`maKyThi`)) left join `ket_qua_xet_tuyen` `kq` on(`kq`.`maHoSo` = `hs`.`maHoSo` and `kq`.`maTruongTrungTuyen` = `thpt`.`maTruongTHPT` and `kq`.`ketQua` = 'Trúng tuyển' and `kq`.`trangThai` = 'Đã phê duyệt')) group by `kt`.`maKyThi`,`hs`.`maKyThi`,`thpt`.`maTruongTHPT`,`thpt`.`tenTruong` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 23:32:09
