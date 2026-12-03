-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: tuyen_sinh_10
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Current Database: `tuyen_sinh_10`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tuyen_sinh_10` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `tuyen_sinh_10`;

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
INSERT INTO `bai_thi` VALUES ('BM3A01','PBM301','MON_ANH','TUI3_AA',NULL,'Chờ làm phách'),('BM3A02','PBM302','MON_ANH','TUI3_AA',NULL,'Chờ làm phách'),('BM3A03','PBM303','MON_ANH','TUI3_AA',NULL,'Chờ làm phách'),('BM3A04','PBM304','MON_ANH','TUI3_AA',NULL,'Chờ làm phách'),('BM3A05','PBM305','MON_ANH','TUI3_AA',NULL,'Chờ làm phách'),('BM3A06','PBM306','MON_ANH','TUI3_AA',NULL,'Chờ làm phách'),('BM3A07','PBM307','MON_ANH','TUI3_AB',NULL,'Chờ làm phách'),('BM3A08','PBM308','MON_ANH','TUI3_AB',NULL,'Chờ làm phách'),('BM3A09','PBM309','MON_ANH','TUI3_AB',NULL,'Chờ làm phách'),('BM3A10','PBM310','MON_ANH','TUI3_AB',NULL,'Chờ làm phách'),('BM3A11','PBM311','MON_ANH','TUI3_AB',NULL,'Chờ làm phách'),('BM3A12','PBM312','MON_ANH','TUI3_AB',NULL,'Chờ làm phách'),('BM3T01','PBM301','MON_TOAN','TUI3_TA',NULL,'Chờ làm phách'),('BM3T02','PBM302','MON_TOAN','TUI3_TA',NULL,'Chờ làm phách'),('BM3T03','PBM303','MON_TOAN','TUI3_TA',NULL,'Chờ làm phách'),('BM3T04','PBM304','MON_TOAN','TUI3_TA',NULL,'Chờ làm phách'),('BM3T05','PBM305','MON_TOAN','TUI3_TA',NULL,'Chờ làm phách'),('BM3T06','PBM306','MON_TOAN','TUI3_TA',NULL,'Chờ làm phách'),('BM3T07','PBM307','MON_TOAN','TUI3_TB',NULL,'Chờ làm phách'),('BM3T08','PBM308','MON_TOAN','TUI3_TB',NULL,'Chờ làm phách'),('BM3T09','PBM309','MON_TOAN','TUI3_TB',NULL,'Chờ làm phách'),('BM3T10','PBM310','MON_TOAN','TUI3_TB',NULL,'Chờ làm phách'),('BM3T11','PBM311','MON_TOAN','TUI3_TB',NULL,'Chờ làm phách'),('BM3T12','PBM312','MON_TOAN','TUI3_TB',NULL,'Chờ làm phách'),('BM3V01','PBM301','MON_VAN','TUI3_VA',NULL,'Chờ làm phách'),('BM3V02','PBM302','MON_VAN','TUI3_VA',NULL,'Chờ làm phách'),('BM3V03','PBM303','MON_VAN','TUI3_VA',NULL,'Chờ làm phách'),('BM3V04','PBM304','MON_VAN','TUI3_VA',NULL,'Chờ làm phách'),('BM3V05','PBM305','MON_VAN','TUI3_VA',NULL,'Chờ làm phách'),('BM3V06','PBM306','MON_VAN','TUI3_VA',NULL,'Chờ làm phách'),('BM3V07','PBM307','MON_VAN','TUI3_VB',NULL,'Chờ làm phách'),('BM3V08','PBM308','MON_VAN','TUI3_VB',NULL,'Chờ làm phách'),('BM3V09','PBM309','MON_VAN','TUI3_VB',NULL,'Chờ làm phách'),('BM3V10','PBM310','MON_VAN','TUI3_VB',NULL,'Chờ làm phách'),('BM3V11','PBM311','MON_VAN','TUI3_VB',NULL,'Chờ làm phách'),('BM3V12','PBM312','MON_VAN','TUI3_VB',NULL,'Chờ làm phách'),('BM4A01','PBM401','MON_ANH','TUI4_ANH','MP4A01','Đã làm phách'),('BM4A02','PBM402','MON_ANH','TUI4_ANH','MP4A02','Đã làm phách'),('BM4A03','PBM403','MON_ANH','TUI4_ANH','MP4A03','Đã làm phách'),('BM4A04','PBM404','MON_ANH','TUI4_ANH','MP4A04','Đã làm phách'),('BM4T01','PBM401','MON_TOAN','TUI4_TOAN','MP4T01','Đã làm phách'),('BM4T02','PBM402','MON_TOAN','TUI4_TOAN','MP4T02','Đã làm phách'),('BM4T03','PBM403','MON_TOAN','TUI4_TOAN','MP4T03','Đã làm phách'),('BM4T04','PBM404','MON_TOAN','TUI4_TOAN','MP4T04','Đã làm phách'),('BM4V01','PBM401','MON_VAN','TUI4_VAN','MP4V01','Đã làm phách'),('BM4V02','PBM402','MON_VAN','TUI4_VAN','MP4V02','Đã làm phách'),('BM4V03','PBM403','MON_VAN','TUI4_VAN','MP4V03','Đã làm phách'),('BM4V04','PBM404','MON_VAN','TUI4_VAN','MP4V04','Đã làm phách'),('BT01','PB01','MON_TOAN','TUI_TOAN','PH01','Đã chấm'),('BT02','PB01','MON_VAN','TUI_VAN','PH02','Đã chấm'),('BT03','PB01','MON_ANH','TUI_ANH','PH03','Đã chấm'),('BT04','PB02','MON_TOAN','TUI_TOAN','PH04','Đã chấm'),('BT05','PB02','MON_VAN','TUI_VAN','PH05','Đã chấm'),('BT06','PB02','MON_ANH','TUI_ANH','PH06','Đã chấm'),('BT07','PB03','MON_TOAN','TUI_TOAN','PH07','Đã chấm'),('BT08','PB03','MON_VAN','TUI_VAN','PH08','Đã chấm'),('BT09','PB03','MON_ANH','TUI_ANH','PH09','Đã chấm'),('BT10','PB04','MON_TOAN','TUI_TOAN','PH10','Đã chấm'),('BT11','PB04','MON_VAN','TUI_VAN','PH11','Đã chấm'),('BT12','PB04','MON_ANH','TUI_ANH','PH12','Đã chấm'),('BT13','PB05','MON_TOAN','TUI_TOAN','PH13','Đã chấm'),('BT14','PB05','MON_VAN','TUI_VAN','PH14','Đã chấm'),('BT15','PB05','MON_ANH','TUI_ANH','PH15','Đã chấm'),('BT16','PB06','MON_TOAN','TUI_TOAN','PH16','Đã chấm'),('BT17','PB06','MON_VAN','TUI_VAN','PH17','Đã chấm'),('BT18','PB06','MON_ANH','TUI_ANH','PH18','Đã chấm');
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
INSERT INTO `ca_thi` VALUES ('CA01','KT2026','MON_VAN','Ca 1 - Ngữ văn (Sáng 06/06/2026)','2026-06-06 08:00:00','2026-06-06 10:00:00'),('CA02','KT2026','MON_ANH','Ca 2 - Tiếng Anh (Chiều 06/06/2026)','2026-06-06 14:00:00','2026-06-06 15:30:00'),('CA03','KT2026','MON_TOAN','Ca 3 - Toán (Sáng 07/06/2026)','2026-06-07 08:00:00','2026-06-07 10:00:00'),('CA04','KT2027','MON_VAN','Ca 1 - Ngữ văn (Sáng 05/06/2027)','2027-06-05 08:00:00','2027-06-05 10:00:00'),('CA05','KT2027','MON_ANH','Ca 2 - Tiếng Anh (Chiều 05/06/2027)','2027-06-05 14:00:00','2027-06-05 15:30:00'),('CA06','KT2027','MON_TOAN','Ca 3 - Toán (Sáng 06/06/2027)','2027-06-06 08:00:00','2027-06-06 10:00:00');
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
INSERT INTO `can_bo_cham_thi` VALUES ('CB001','Nguyễn Văn An','THPT Phú Nhuận','MON_TOAN','Giám khảo','Thạc sĩ','Đã phân công'),('CB002','Trần Thị Bình','THPT Gia Định','MON_TOAN','Giám khảo','Cử nhân','Đã phân công'),('CB003','Lê Văn Cường','THPT Phú Nhuận','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB004','Phạm Thị Dung','THPT Gia Định','MON_TOAN','Giám khảo','Thạc sĩ','Khả dụng'),('CB005','Võ Văn Em','THPT Phú Nhuận','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB006','Đỗ Thị Giang','THPT Gia Định','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB007','Nguyễn Văn Hùng','THPT Phú Nhuận','MON_TOAN','Giám khảo','Thạc sĩ','Khả dụng'),('CB008','Trần Thị Iris','THPT Gia Định','MON_TOAN','Giám khảo','Cử nhân','Khả dụng'),('CB009','Lê Văn Khoa','THPT Phú Nhuận','MON_VAN','Giám khảo','Cử nhân','Đã phân công'),('CB010','Phạm Thị Liên','THPT Gia Định','MON_VAN','Giám khảo','Thạc sĩ','Đã phân công'),('CB011','Võ Văn Mạnh','THPT Phú Nhuận','MON_VAN','Giám khảo','Cử nhân','Khả dụng'),('CB012','Đỗ Thị Nga','THPT Gia Định','MON_VAN','Giám khảo','Cử nhân','Khả dụng'),('CB013','Nguyễn Văn Oanh','THPT Phú Nhuận','MON_VAN','Giám khảo','Thạc sĩ','Khả dụng'),('CB014','Trần Thị Phúc','THPT Gia Định','MON_VAN','Giám khảo','Cử nhân','Khả dụng'),('CB015','Lê Văn Quân','THPT Phú Nhuận','MON_ANH','Giám khảo','Cử nhân','Đã phân công'),('CB016','Phạm Thị Sen','THPT Gia Định','MON_ANH','Giám khảo','Thạc sĩ','Đã phân công'),('CB017','Võ Văn Tâm','THPT Phú Nhuận','MON_ANH','Giám khảo','Cử nhân','Khả dụng'),('CB018','Đỗ Thị Uyên','THPT Gia Định','MON_ANH','Giám khảo','Cử nhân','Khả dụng'),('CBM401','Giám khảo Toán M4-1','Sở GD&ĐT','MON_TOAN','Giám khảo','Thạc sĩ','Đã phân công'),('CBM402','Giám khảo Toán M4-2','Sở GD&ĐT','MON_TOAN','Giám khảo','Thạc sĩ','Đã phân công'),('CBM403','Giám khảo Văn M4-1','Sở GD&ĐT','MON_VAN','Giám khảo','Thạc sĩ','Đã phân công'),('CBM404','Giám khảo Văn M4-2','Sở GD&ĐT','MON_VAN','Giám khảo','Thạc sĩ','Đã phân công'),('CBM405','Giám khảo Anh M4-1','Sở GD&ĐT','MON_ANH','Giám khảo','Thạc sĩ','Đã phân công'),('CBM406','Giám khảo Anh M4-2','Sở GD&ĐT','MON_ANH','Giám khảo','Thạc sĩ','Đã phân công');
/*!40000 ALTER TABLE `can_bo_cham_thi` ENABLE KEYS */;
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
INSERT INTO `chi_tiet_ds_trung_tuyen` VALUES ('DS06883681','KQ8EB93399'),('DS06883681','KQF0B9A2D1'),('DS40071787','KQ642E71CE'),('DS97825085','KQ2F2FC388'),('DS97825085','KQD2498B1F');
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
INSERT INTO `chi_tieu_tuyen_sinh` VALUES ('CT01','THPT01','KH2026','HE_THUONG',2,'Đã phê duyệt'),('CT02','THPT02','KH2026','HE_THUONG',2,'Đã phê duyệt'),('CT03','THPT03','KH2026','HE_THUONG',2,'Đã phê duyệt'),('CT27_01e78d6b592a','HCM79_226','KH2027','HE_THUONG',449,'Đã phê duyệt'),('CT27_03061e7bfc6a','HCM79_027','KH2027','HE_THUONG',442,'Đã phê duyệt'),('CT27_09ef6cd92878','HCM79_067','KH2027','HE_THUONG',423,'Đã phê duyệt'),('CT27_0a028c39089b','HCM79_026','KH2027','HE_THUONG',324,'Đã phê duyệt'),('CT27_0c0d3da8baeb','HCM79_050','KH2027','HE_THUONG',452,'Đã phê duyệt'),('CT27_0d2b41b9de99','HCM79_X_TRUNG_PHU','KH2027','HE_THUONG',434,'Đã phê duyệt'),('CT27_0dc4aa2e25c9','HCM79_239','KH2027','HE_THUONG',383,'Đã phê duyệt'),('CT27_0f37f2879794','HCM79_061','KH2027','HE_THUONG',365,'Đã phê duyệt'),('CT27_0fc082b0090b','HCM79_010','KH2027','HE_THUONG',465,'Đã phê duyệt'),('CT27_108c5c3655cd','HCM79_220','KH2027','HE_THUONG',456,'Đã phê duyệt'),('CT27_16566b4ac9cf','HCM79_X_NGUYEN_THI_M','KH2027','HE_THUONG',485,'Đã phê duyệt'),('CT27_17461885e0e1','HCM79_024','KH2027','HE_THUONG',419,'Đã phê duyệt'),('CT27_1bde33c3c5d1','HCM79_X_BINH_CHANH','KH2027','HE_THUONG',340,'Đã phê duyệt'),('CT27_1d7be3677340','HCM79_X_NGUYEN_TRAI_','KH2027','HE_THUONG',412,'Đã phê duyệt'),('CT27_1e925c8c299f','HCM79_191','KH2027','HE_THUONG',486,'Đã phê duyệt'),('CT27_1f9f5b325846','HCM79_X_NGO_QUYEN_BR','KH2027','HE_THUONG',408,'Đã phê duyệt'),('CT27_21947460a673','HCM79_709','KH2027','HE_THUONG',482,'Đã phê duyệt'),('CT27_259c2f6bacd3','HCM79_X_THANH_AN','KH2027','HE_THUONG',417,'Đã phê duyệt'),('CT27_25b40373b9bd','HCM79_048','KH2027','HE_THUONG',371,'Đã phê duyệt'),('CT27_273b0b8bda3a','HCM79_405','KH2027','HE_THUONG',425,'Đã phê duyệt'),('CT27_28960f8dddd9','HCM79_017','KH2027','HE_THUONG',385,'Đã phê duyệt'),('CT27_2ba294a33b32','HCM79_181','KH2027','HE_THUONG',348,'Đã phê duyệt'),('CT27_2d3433b9654c','HCM79_X_PHAM_VAN_SAN','KH2027','HE_THUONG',418,'Đã phê duyệt'),('CT27_2d6924c8f511','HCM79_044','KH2027','HE_THUONG',449,'Đã phê duyệt'),('CT27_2fb4570144fc','HCM79_039','KH2027','HE_THUONG',342,'Đã phê duyệt'),('CT27_30971cb4686d','HCM79_X_LONG_THOI','KH2027','HE_THUONG',375,'Đã phê duyệt'),('CT27_309b3d38d9fd','HCM79_434','KH2027','HE_THUONG',303,'Đã phê duyệt'),('CT27_313de91c7c6f','HCM79_020','KH2027','HE_THUONG',409,'Đã phê duyệt'),('CT27_3416c40c0836','HCM79_225','KH2027','HE_THUONG',319,'Đã phê duyệt'),('CT27_36058eb5df90','HCM79_233','KH2027','HE_THUONG',342,'Đã phê duyệt'),('CT27_36fbb30c60be','HCM79_023','KH2027','HE_THUONG',304,'Đã phê duyệt'),('CT27_3e4bb5008ff7','HCM79_760','KH2027','HE_THUONG',490,'Đã phê duyệt'),('CT27_40083fc78f7c','HCM79_041','KH2027','HE_THUONG',392,'Đã phê duyệt'),('CT27_403751aa2f58','HCM79_X_NGUYEN_HUU_T','KH2027','HE_THUONG',347,'Đã phê duyệt'),('CT27_4235fa3a1e41','HCM79_166','KH2027','HE_THUONG',404,'Đã phê duyệt'),('CT27_42ba6ac1890c','HCM79_235','KH2027','HE_THUONG',470,'Đã phê duyệt'),('CT27_454fcd3336e8','HCM79_205','KH2027','HE_THUONG',410,'Đã phê duyệt'),('CT27_46319c8f8f29','HCM79_179','KH2027','HE_THUONG',369,'Đã phê duyệt'),('CT27_46ec1a881fd5','HCM79_X_NGUYEN_KHUYE','KH2027','HE_THUONG',440,'Đã phê duyệt'),('CT27_48e719609d6a','HCM79_X_CAN_THANH','KH2027','HE_THUONG',431,'Đã phê duyệt'),('CT27_48e94c3c6de8','HCM79_238','KH2027','HE_THUONG',467,'Đã phê duyệt'),('CT27_4b0797c2d45e','HCM79_062','KH2027','HE_THUONG',462,'Đã phê duyệt'),('CT27_4b74f358cf56','HCM79_223','KH2027','HE_THUONG',351,'Đã phê duyệt'),('CT27_519f2b33caaf','HCM79_237','KH2027','HE_THUONG',410,'Đã phê duyệt'),('CT27_527c45c8d9f1','HCM79_018','KH2027','HE_THUONG',460,'Đã phê duyệt'),('CT27_5546a9edd0b5','HCM79_419','KH2027','HE_THUONG',349,'Đã phê duyệt'),('CT27_5752b72868be','HCM79_228','KH2027','HE_THUONG',495,'Đã phê duyệt'),('CT27_5acaae1fb310','HCM79_X_BA_DIEM','KH2027','HE_THUONG',433,'Đã phê duyệt'),('CT27_5cd98ea55b8a','HCM79_X_PHONG_PHU','KH2027','HE_THUONG',372,'Đã phê duyệt'),('CT27_5db37ff8266e','HCM79_705','KH2027','HE_THUONG',469,'Đã phê duyệt'),('CT27_601c9e7a578d','HCM79_060','KH2027','HE_THUONG',441,'Đã phê duyệt'),('CT27_64f164f544df','HCM79_X_NGUYEN_DINH_','KH2027','HE_THUONG',327,'Đã phê duyệt'),('CT27_6709b5f747fb','HCM79_033','KH2027','HE_THUONG',425,'Đã phê duyệt'),('CT27_6ba97fa280d1','HCM79_049','KH2027','HE_THUONG',401,'Đã phê duyệt'),('CT27_6bbf390a20da','HCM79_075','KH2027','HE_THUONG',455,'Đã phê duyệt'),('CT27_6f0c618f4c9c','HCM79_012','KH2027','HE_THUONG',373,'Đã phê duyệt'),('CT27_7160a1de6dfd','HCM79_415','KH2027','HE_THUONG',341,'Đã phê duyệt'),('CT27_72a523ecd455','HCM79_X_AN_NHON_TAY','KH2027','HE_THUONG',451,'Đã phê duyệt'),('CT27_7327fb5eefee','HCM79_X_LE_QUY_DON_B','KH2027','HE_THUONG',358,'Đã phê duyệt'),('CT27_7533f5620fbd','HCM79_436','KH2027','HE_THUONG',474,'Đã phê duyệt'),('CT27_75855412c48d','HCM79_X_NGUYEN_DU_BR','KH2027','HE_THUONG',481,'Đã phê duyệt'),('CT27_75e11bfec37e','HCM79_037','KH2027','HE_THUONG',480,'Đã phê duyệt'),('CT27_77f4234ce9f8','HCM79_732','KH2027','HE_THUONG',382,'Đã phê duyệt'),('CT27_7aecd860560d','HCM79_401','KH2027','HE_THUONG',407,'Đã phê duyệt'),('CT27_7cf63c213d01','HCM79_416','KH2027','HE_THUONG',326,'Đã phê duyệt'),('CT27_7e825ffb229f','HCM79_438','KH2027','HE_THUONG',330,'Đã phê duyệt'),('CT27_805164ffb26a','HCM79_193','KH2027','HE_THUONG',492,'Đã phê duyệt'),('CT27_82a5c2e4dd4d','HCM79_014','KH2027','HE_THUONG',484,'Đã phê duyệt'),('CT27_83e38b5ec339','HCM79_006','KH2027','HE_THUONG',492,'Đã phê duyệt'),('CT27_85314672182c','HCM79_045','KH2027','HE_THUONG',500,'Đã phê duyệt'),('CT27_8553118294d2','HCM79_440','KH2027','HE_THUONG',349,'Đã phê duyệt'),('CT27_861b3a153d86','HCM79_734','KH2027','HE_THUONG',309,'Đã phê duyệt'),('CT27_8729d8ac86ff','HCM79_X_AN_NGHIA','KH2027','HE_THUONG',401,'Đã phê duyệt'),('CT27_8bcb9280bbc9','HCM79_X_NGUYEN_BINH_','KH2027','HE_THUONG',493,'Đã phê duyệt'),('CT27_8e9a9239a090','HCM79_441','KH2027','HE_THUONG',470,'Đã phê duyệt'),('CT27_8ea83ed4992b','HCM79_731','KH2027','HE_THUONG',316,'Đã phê duyệt'),('CT27_8f419db3307a','HCM79_073','KH2027','HE_THUONG',452,'Đã phê duyệt'),('CT27_917764d682bb','HCM79_730','KH2027','HE_THUONG',487,'Đã phê duyệt'),('CT27_91cf8a252672','HCM79_051','KH2027','HE_THUONG',350,'Đã phê duyệt'),('CT27_94bab8e917c8','HCM79_710','KH2027','HE_THUONG',415,'Đã phê duyệt'),('CT27_952b39150153','HCM79_072','KH2027','HE_THUONG',487,'Đã phê duyệt'),('CT27_9669badb6f6b','HCM79_X_TAN_TUC','KH2027','HE_THUONG',407,'Đã phê duyệt'),('CT27_96a44faa5884','HCM79_X_HO_THI_BI','KH2027','HE_THUONG',322,'Đã phê duyệt'),('CT27_96afaf5a14ff','HCM79_236','KH2027','HE_THUONG',484,'Đã phê duyệt'),('CT27_979ecf2f8fba','HCM79_177','KH2027','HE_THUONG',448,'Đã phê duyệt'),('CT27_98b70831c460','HCM79_002','KH2027','HE_THUONG',448,'Đã phê duyệt'),('CT27_995484b55249','HCM79_414','KH2027','HE_THUONG',387,'Đã phê duyệt'),('CT27_9a3b283d5703','HCM79_056','KH2027','HE_THUONG',410,'Đã phê duyệt'),('CT27_9a43811c6628','HCM79_X_QUANG_TRUNG','KH2027','HE_THUONG',339,'Đã phê duyệt'),('CT27_9b44c314f460','HCM79_001','KH2027','HE_THUONG',449,'Đã phê duyệt'),('CT27_9c27aabd9991','HCM79_X_HOA_HOI','KH2027','HE_THUONG',439,'Đã phê duyệt'),('CT27_9d45e80266d0','HCM79_047','KH2027','HE_THUONG',451,'Đã phê duyệt'),('CT27_9d4cea3bfcd8','HCM79_025','KH2027','HE_THUONG',479,'Đã phê duyệt'),('CT27_9d7db0610367','HCM79_X_DUONG_VAN_DU','KH2027','HE_THUONG',432,'Đã phê duyệt'),('CT27_9e9c9ffb002a','HCM79_X_NGUYEN_AN_NI','KH2027','HE_THUONG',345,'Đã phê duyệt'),('CT27_9f6b001dd924','HCM79_016','KH2027','HE_THUONG',385,'Đã phê duyệt'),('CT27_9faf80334547','HCM79_740','KH2027','HE_THUONG',318,'Đã phê duyệt'),('CT27_a17bba30d83d','HCM79_063','KH2027','HE_THUONG',400,'Đã phê duyệt'),('CT27_a1ea2fa0b812','HCM79_702','KH2027','HE_THUONG',470,'Đã phê duyệt'),('CT27_a5ffa28c0be3','HCM79_009','KH2027','HE_THUONG',457,'Đã phê duyệt'),('CT27_ac24797c89d9','HCM79_068','KH2027','HE_THUONG',338,'Đã phê duyệt'),('CT27_adad38ec2e4a','HCM79_035','KH2027','HE_THUONG',347,'Đã phê duyệt'),('CT27_adc265463d3a','HCM79_X_TRAN_VAN_ON','KH2027','HE_THUONG',467,'Đã phê duyệt'),('CT27_aea9d939bc70','HCM79_230','KH2027','HE_THUONG',371,'Đã phê duyệt'),('CT27_b37d94221519','HCM79_X_TRINH_HOAI_D','KH2027','HE_THUONG',390,'Đã phê duyệt'),('CT27_b4679d5c3f6a','HCM79_707','KH2027','HE_THUONG',430,'Đã phê duyệt'),('CT27_b52fac11bead','HCM79_X_NGUYEN_HUU_C','KH2027','HE_THUONG',336,'Đã phê duyệt'),('CT27_b6e21a912460','HCM79_052','KH2027','HE_THUONG',321,'Đã phê duyệt'),('CT27_b71141eec20d','HCM79_733','KH2027','HE_THUONG',481,'Đã phê duyệt'),('CT27_b7c8ea53cecf','HCM79_074','KH2027','HE_THUONG',413,'Đã phê duyệt'),('CT27_b97edce42f51','HCM79_402','KH2027','HE_THUONG',369,'Đã phê duyệt'),('CT27_ba062decb64f','HCM79_701','KH2027','HE_THUONG',443,'Đã phê duyệt'),('CT27_baf5a5bcd6bc','HCM79_030','KH2027','HE_THUONG',340,'Đã phê duyệt'),('CT27_bbdb19afe537','HCM79_043','KH2027','HE_THUONG',338,'Đã phê duyệt'),('CT27_c6f4efd28860','HCM79_059','KH2027','HE_THUONG',495,'Đã phê duyệt'),('CT27_c8151424d4dc','HCM79_703','KH2027','HE_THUONG',389,'Đã phê duyệt'),('CT27_cb6c997b8b64','HCM79_X_BINH_AN','KH2027','HE_THUONG',343,'Đã phê duyệt'),('CT27_cbfb29d9dd87','HCM79_040','KH2027','HE_THUONG',345,'Đã phê duyệt'),('CT27_d054a1205680','HCM79_439','KH2027','HE_THUONG',328,'Đã phê duyệt'),('CT27_d3bac4f3f42e','HCM79_X_PHUOC_KIEN','KH2027','HE_THUONG',489,'Đã phê duyệt'),('CT27_d4e578eb199f','HCM79_055','KH2027','HE_THUONG',375,'Đã phê duyệt'),('CT27_d511e98b0d0d','HCM79_X_TAN_THONG_HO','KH2027','HE_THUONG',371,'Đã phê duyệt'),('CT27_d7342940f972','HCM79_036','KH2027','HE_THUONG',386,'Đã phê duyệt'),('CT27_d93933fc89c6','HCM79_X_TRUNG_LAP','KH2027','HE_THUONG',432,'Đã phê duyệt'),('CT27_db1cee2651bf','HCM79_034','KH2027','HE_THUONG',437,'Đã phê duyệt'),('CT27_db5930d6ca79','HCM79_745','KH2027','HE_THUONG',362,'Đã phê duyệt'),('CT27_dcb8b89129b0','HCM79_076','KH2027','HE_THUONG',348,'Đã phê duyệt'),('CT27_dd085ca631ae','HCM79_008','KH2027','HE_THUONG',408,'Đã phê duyệt'),('CT27_ded65c797c8d','HCM79_X_CU_CHI','KH2027','HE_THUONG',350,'Đã phê duyệt'),('CT27_e238d712605a','HCM79_735','KH2027','HE_THUONG',406,'Đã phê duyệt'),('CT27_e2e084ac44e3','HCM79_064','KH2027','HE_THUONG',445,'Đã phê duyệt'),('CT27_e655062cc3d4','HCM79_249','KH2027','HE_THUONG',418,'Đã phê duyệt'),('CT27_e8bf9f11620a','HCM79_X_LE_MINH_XUAN','KH2027','HE_THUONG',407,'Đã phê duyệt'),('CT27_eb6a26f127c7','HCM79_X_DA_PHUOC','KH2027','HE_THUONG',467,'Đã phê duyệt'),('CT27_ecf5737853a7','HCM79_070','KH2027','HE_THUONG',441,'Đã phê duyệt'),('CT27_ef4ebbc82cf1','HCM79_065','KH2027','HE_THUONG',436,'Đã phê duyệt'),('CT27_f0767ab3418a','HCM79_187','KH2027','HE_THUONG',422,'Đã phê duyệt'),('CT27_f11cde733537','HCM79_004','KH2027','HE_THUONG',359,'Đã phê duyệt'),('CT27_f1a6e67ad1e5','HCM79_X_NGUYEN_VAN_C','KH2027','HE_THUONG',356,'Đã phê duyệt'),('CT27_f3e2f8876307','HCM79_054','KH2027','HE_THUONG',323,'Đã phê duyệt'),('CT27_f6a7185536c3','HCM79_164','KH2027','HE_THUONG',351,'Đã phê duyệt'),('CT27_f6c1deb2bc8c','HCM79_407','KH2027','HE_THUONG',497,'Đã phê duyệt'),('CT27_f70eef9cb00a','HCM79_172','KH2027','HE_THUONG',363,'Đã phê duyệt'),('CT27_f8a4b65a8513','HCM79_015','KH2027','HE_THUONG',395,'Đã phê duyệt'),('CT27_f960166d9ae1','HCM79_X_TRAN_PHU_BR','KH2027','HE_THUONG',471,'Đã phê duyệt'),('CT27_f9cb508d0bda','HCM79_X_DI_AN','KH2027','HE_THUONG',475,'Đã phê duyệt'),('CT27_f9fcdd1b25a5','HCM79_013','KH2027','HE_THUONG',398,'Đã phê duyệt'),('CT27_fe0117149df7','HCM79_021','KH2027','HE_THUONG',399,'Đã phê duyệt'),('CT27_fe424badf0dc','HCM79_082','KH2027','HE_THUONG',408,'Đã phê duyệt'),('CT27_ff16c011747b','HCM79_215','KH2027','HE_THUONG',417,'Đã phê duyệt');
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
INSERT INTO `danh_sach_trung_tuyen` VALUES ('DS06883681','THPT01','KT2026','Đã tiếp nhận','ND_THPT01','2026-12-03 17:27:52'),('DS40071787','THPT03','KT2026','Chưa tiếp nhận',NULL,NULL),('DS97825085','THPT02','KT2026','Chưa tiếp nhận',NULL,NULL);
/*!40000 ALTER TABLE `danh_sach_trung_tuyen` ENABLE KEYS */;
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
INSERT INTO `dia_diem_thi` VALUES ('DD01','Điểm thi THCS Ngô Sĩ Liên','Tân Bình, TP.HCM',10,240,NULL),('DD02','Điểm thi THPT Bùi Thị Xuân','73 Bùi Thị Xuân, Quận 1, TP.HCM',4,96,'Điểm thi khu vực trung tâm'),('DD03','Điểm thi THPT Marie Curie','159 Nam Kỳ Khởi Nghĩa, Quận 3, TP.HCM',3,72,'Điểm thi dự phòng'),('DD07','Điểm thi THPT Nguyễn Du','XX Đồng Nai, Quận 10, TP.HCM',4,96,'File mẫu định dạng .xls'),('DD08','Điểm thi THPT Võ Thị Sáu','95 Đinh Tiên Hoàng, Bình Thạnh, TP.HCM',5,120,'Khu vực Bình Thạnh'),('DD_M3','Điểm thi test Module 3','TP.HCM',2,48,NULL),('DD_M4','Điểm thi thực hành Module 4','Quận 1, TP.HCM',1,24,'Dữ liệu kiểm thử cập nhật điểm Module 4');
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
INSERT INTO `diem_thi` VALUES ('DT01','BT01',9.25,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT02','BT02',8.50,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT03','BT03',9.50,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT04','BT04',8.75,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT05','BT05',8.25,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT06','BT06',8.50,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT07','BT07',8.00,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT08','BT08',7.75,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT09','BT09',8.00,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT10','BT10',7.50,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT11','BT11',7.50,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT12','BT12',7.25,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT13','BT13',7.00,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT14','BT14',6.75,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT15','BT15',7.25,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT16','BT16',5.00,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT17','BT17',5.25,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05'),('DT18','BT18',4.75,'Đã chốt','ND_SO01','2026-12-03 16:15:05','2026-12-03 16:15:05');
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
INSERT INTO `ho_so_du_thi` VALUES ('HS01','TS01','KT2026','2026-05-10','Đã duyệt','2026-05-12',NULL),('HS02','TS02','KT2026','2026-05-10','Đã duyệt','2026-05-12',NULL),('HS03','TS03','KT2026','2026-05-11','Đã duyệt','2026-05-12',NULL),('HS04','TS04','KT2026','2026-05-11','Đã duyệt','2026-05-12',NULL),('HS05','TS05','KT2026','2026-05-11','Đã duyệt','2026-05-12',NULL),('HS06','TS06','KT2026','2026-05-11','Đã duyệt','2026-05-12',NULL),('HSM301','TSM301','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM302','TSM302','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM303','TSM303','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM304','TSM304','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM305','TSM305','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM306','TSM306','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM307','TSM307','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM308','TSM308','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM309','TSM309','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM310','TSM310','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM311','TSM311','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM312','TSM312','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM401','TSM401','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM402','TSM402','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM403','TSM403','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL),('HSM404','TSM404','KT_TEST3','2025-05-01','Đã duyệt',NULL,NULL);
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
INSERT INTO `ho_so_nhap_hoc` VALUES ('NH1992C11F','KQ8EB93399','Chưa nộp',NULL,'Khởi tạo tự động khi trường tiếp nhận danh sách'),('NH67732B4A','KQF0B9A2D1','Chưa nộp',NULL,'Khởi tạo tự động khi trường tiếp nhận danh sách');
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
  `maKyThi` varchar(20) DEFAULT NULL,
  `tenHoiDong` varchar(150) NOT NULL,
  `maMon` varchar(20) NOT NULL,
  `thoiGianThanhLap` date NOT NULL,
  `ghiChu` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maHoiDong`),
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
INSERT INTO `hoi_dong_ra_de_thi` VALUES ('HD01','KT2027','Hội đồng ra đề môn Toán 2027','MON_TOAN','2027-03-01','Phụ trách đề thi Toán tuyển sinh 10'),('HD02','KT2027','Hội đồng ra đề môn Ngữ văn 2027','MON_VAN','2027-03-02','Phụ trách đề thi Ngữ văn tuyển sinh 10'),('HD03','KT2027','Hội đồng ra đề môn Tiếng Anh 2027','MON_ANH','2027-03-03','Hội đồng dự kiến chưa phân công');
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
INSERT INTO `ke_hoach_tuyen_sinh` VALUES ('KH2026',2026,'Đã ban hành','Đang mở','Đang mở','2027-06-30 23:59:59'),('KH2027',2027,'Đã ban hành','Đang mở','Đang mở','2027-06-30 23:59:59');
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
INSERT INTO `ket_qua_xet_tuyen` VALUES ('KQ2F2FC388','HS04','THPT02','QT2026',22.25,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-12-03 17:27:02'),('KQ42BA8FD2','HS06',NULL,'QT2026',15.00,NULL,'Không trúng tuyển','Đã phê duyệt','ND_SO01','2026-12-03 17:27:02'),('KQ642E71CE','HS05','THPT03','QT2026',21.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-12-03 17:27:02'),('KQ8EB93399','HS01','THPT01','QT2026',27.25,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-12-03 17:27:02'),('KQD2498B1F','HS03','THPT02','QT2026',24.75,2,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-12-03 17:27:02'),('KQF0B9A2D1','HS02','THPT01','QT2026',27.00,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-12-03 17:27:02');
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
INSERT INTO `ky_thi` VALUES ('KT2026','Kỳ thi Tuyển sinh lớp 10 THPT năm học 2026–2027','2026-06-06','2026-06-07','Đang xét tuyển'),('KT2027','Kỳ thi Tuyển sinh lớp 10 THPT năm học 2027–2028','2027-06-05','2027-06-06','Đang chuẩn bị'),('KT_TEST3','Dữ liệu test chấm thi','2025-06-01','2025-06-02','Đã kết thúc');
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
INSERT INTO `nguoi_dung` VALUES ('ND_M301','m3_ts01','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Nguyễn Minh Anh','Hoạt động',0),('ND_M302','m3_ts02','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Trần Quốc Bình','Hoạt động',0),('ND_M303','m3_ts03','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Lê Thị Chi','Hoạt động',0),('ND_M304','m3_ts04','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Phạm Đức Dũng','Hoạt động',0),('ND_M305','m3_ts05','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Võ Ngọc Hà','Hoạt động',0),('ND_M306','m3_ts06','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Đặng Gia Khang','Hoạt động',0),('ND_M307','m3_ts07','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Bùi Thanh Lam','Hoạt động',0),('ND_M308','m3_ts08','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Hoàng Nhật Minh','Hoạt động',0),('ND_M309','m3_ts09','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Ngô Bảo Ngọc','Hoạt động',0),('ND_M310','m3_ts10','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Đỗ Tấn Phát','Hoạt động',0),('ND_M311','m3_ts11','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Huỳnh Như Quỳnh','Hoạt động',0),('ND_M312','m3_ts12','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Phan Văn Sơn','Hoạt động',0),('ND_M4HT01','m4_hoidongthi','$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq','Cán bộ Hội đồng thi','Hoạt động',0),('ND_M4PK01','m4_phuckhao','$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq','Cán bộ Hội đồng phúc khảo','Hoạt động',0),('ND_M4TS01','m4_ts01','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Trần Gia Bảo (M4)','Hoạt động',0),('ND_M4TS02','m4_ts02','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Lê Ngọc Minh (M4)','Hoạt động',0),('ND_M4TS03','m4_ts03','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Phạm Thảo Vy (M4)','Hoạt động',0),('ND_M4TS04','m4_ts04','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Nguyễn Hải Đăng (M4)','Hoạt động',0),('ND_SO01','canbo_so','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Trần Huỳnh Minh Nhật (Sở GD&ĐT)','Hoạt động',0),('ND_THCS01','canbo_thcs','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Cán bộ Hồ sơ THCS Ngô Sĩ Liên','Hoạt động',0),('ND_THCS02','thcs_lequydon','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Cán bộ Hồ sơ THCS Lê Quý Đôn','Hoạt động',0),('ND_THPT01','canbo_thpt','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Cán bộ Tuyển sinh THPT Nguyễn Thượng Hiền','Hoạt động',0),('ND_THPT02','thpt_giadinh','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Cán bộ Tuyển sinh THPT Gia Định','Hoạt động',0),('ND_TS01','ts001','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Lê Minh Khôi','Hoạt động',0),('ND_TS02','ts002','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Nguyễn Ngọc Bảo Trân','Hoạt động',0),('ND_TS03','ts003','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Phạm Gia Huy','Hoạt động',0),('ND_TS04','ts004','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Võ Hoàng Yến','Hoạt động',0),('ND_TS05','ts005','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Đặng Quốc Bảo','Hoạt động',0),('ND_TS06','ts006','$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC','Hoàng Thảo Vy','Hoạt động',0);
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
INSERT INTO `nguoi_dung_vai_tro` VALUES ('ND_M4HT01','VT_HDT'),('ND_M4PK01','VT_HDPK'),('ND_M4TS01','VT_TS'),('ND_M4TS02','VT_TS'),('ND_M4TS03','VT_TS'),('ND_M4TS04','VT_TS'),('ND_SO01','VT_SO'),('ND_THCS01','VT_THCS'),('ND_THCS02','VT_THCS'),('ND_THPT01','VT_THPT'),('ND_THPT02','VT_THPT'),('ND_TS01','VT_TS'),('ND_TS02','VT_TS'),('ND_TS03','VT_TS'),('ND_TS04','VT_TS'),('ND_TS05','VT_TS'),('ND_TS06','VT_TS');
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
INSERT INTO `nguyen_vong` VALUES ('NV01','HS01','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 08:30:00',NULL),('NV02','HS01','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 08:30:00',NULL),('NV03','HS02','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 09:00:00',NULL),('NV04','HS02','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 09:00:00',NULL),('NV05','HS03','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 09:15:00',NULL),('NV06','HS03','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 09:15:00',NULL),('NV07','HS04','THPT02','HE_THUONG',1,'Đã xác nhận','2026-05-15 10:00:00',NULL),('NV08','HS04','THPT03','HE_THUONG',2,'Đã xác nhận','2026-05-15 10:00:00',NULL),('NV09','HS05','THPT03','HE_THUONG',1,'Đã xác nhận','2026-05-15 10:20:00',NULL),('NV10','HS06','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 11:00:00',NULL);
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
INSERT INTO `nhan_su` VALUES ('NS01','Nguyễn Văn Minh','1985-03-15','0901234561','minh.nv@sgddt.edu.vn','Giám thị','Toán','Đã phân công'),('NS02','Trần Thị Hoa','1988-07-20','0901234562','hoa.tt@sgddt.edu.vn','Giám thị','Ngữ văn','Đã phân công'),('NS03','Lê Hoàng Nam','1982-11-10','0901234563','nam.lh@sgddt.edu.vn','Giám thị','Tiếng Anh','Đã phân công'),('NS04','Phạm Thị Lan','1990-05-25','0901234564','lan.pt@sgddt.edu.vn','Giám thị','Vật lý','Chưa phân công'),('NS05','Võ Quốc Huy','1987-09-12','0901234565','huy.vq@sgddt.edu.vn','Giám thị','Hóa học','Đã phân công'),('NS06','Đặng Thị Mai','1986-01-18','0901234566','mai.dt@sgddt.edu.vn','Giám thị','Sinh học','Đã phân công'),('NS07','Nguyễn Thị Ngọc','1989-04-22','0901234567','ngoc.nt@sgddt.edu.vn','Giám thị','Lịch sử','Đã phân công'),('NS08','Trần Quốc Bảo','1984-08-30','0901234568','bao.tq@sgddt.edu.vn','Giám thị','Địa lý','Chưa phân công'),('NS09','PGS.TS. Phạm Minh Tuấn','1978-02-14','0912345001','tuan.pm@sgddt.edu.vn','Cán bộ ra đề','Toán','Đang hoạt động'),('NS10','TS. Lê Thu Hà','1980-06-19','0912345002','ha.lt@sgddt.edu.vn','Cán bộ ra đề','Ngữ văn','Đang hoạt động'),('NS11','ThS. Huỳnh Thanh Phong','1983-09-08','0912345003','phong.ht@sgddt.edu.vn','Cán bộ ra đề','Tiếng Anh','Đang hoạt động'),('NS12','ThS. Nguyễn Thị Kim Chi','1981-12-11','0912345004','chi.ntk@sgddt.edu.vn','Cả hai','Toán','Chưa phân công');
/*!40000 ALTER TABLE `nhan_su` ENABLE KEYS */;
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
INSERT INTO `nhat_ky_he_thong` VALUES (1,'ND_SO01','2026-12-03 10:51:49','PHE_DUYET_CHI_TIEU','Phê duyệt chỉ tiêu tuyển sinh năm 2027 (KH2027) cho 3 trường THPT.','CHI_TIEU_TUYEN_SINH','KH2027'),(2,'ND_THCS01','2026-12-03 10:52:43','LAP_HO_SO_DU_THI','Lập 5 hồ sơ dự thi và cấp tài khoản thí sinh cho trường THCS01 (Kỳ KT2027).','HO_SO_DU_THI','THCS01'),(3,NULL,'2026-12-03 10:57:58','DANG_KY_NGUYEN_VONG','Thí sinh TS08 xác nhận chính thức 3 nguyện vọng.','NGUYEN_VONG','TS08'),(4,'ND_SO01','2026-12-03 16:58:44','THEM_DIA_DIEM_THI','Thêm địa điểm thi DD07 (4 phòng, sức chứa 96)','DIA_DIEM_THI','DD07'),(5,'ND_SO01','2026-12-03 16:58:44','THEM_DIA_DIEM_THI','Thêm địa điểm thi DD08 (5 phòng, sức chứa 120)','DIA_DIEM_THI','DD08'),(6,'ND_SO01','2026-12-03 16:59:08','CAP_NHAT_DIA_DIEM_THI','Cập nhật địa điểm thi DD08','DIA_DIEM_THI','DD08'),(7,'ND_SO01','2026-12-03 17:00:14','PHAN_CONG_RA_DE','Phân công NS11 (Cán bộ ra đề) vào hội đồng HD03','PHAN_CONG_RA_DE','PCRDBC606E05'),(8,'ND_SO01','2026-12-03 17:00:42','PHAN_CONG_COI_THI','Phân công GT1 NS03 và GT2 NS07 cho phòng P008 ca CA04','PHAN_CONG_COI_THI','P008'),(9,'ND_SO01','2026-12-03 17:00:42','PHAN_CONG_COI_THI','Phân công GT1 NS05 và GT2 NS01 cho phòng P009 ca CA04','PHAN_CONG_COI_THI','P009'),(10,'ND_SO01','2026-12-03 17:00:42','PHAN_CONG_COI_THI','Phân công GT1 NS02 và GT2 NS06 cho phòng P010 ca CA04','PHAN_CONG_COI_THI','P010'),(11,'ND_SO01','2026-12-03 17:01:21','PHAN_BO_THI_SINH','Phân bổ 17 thí sinh vào phòng thi và đánh SBD cho kỳ thi KT2027','PHAN_BO_THI_SINH','KT2027'),(12,'ND_SO01','2026-12-03 17:27:02','PHE_DUYET_KQTS','Phê duyệt 6 kết quả xét tuyển kỳ KT2026','KET_QUA_XET_TUYEN','KT2026'),(13,'ND_THPT01','2026-12-03 17:27:52','TIEP_NHAN_DSTT','Trường THPT01 xác nhận tiếp nhận danh sách trúng tuyển kỳ KT2026','DANH_SACH_TRUNG_TUYEN','DS06883681'),(14,'ND_THCS01','2026-12-03 13:21:29','LAP_HO_SO_DU_THI','Lập 5 hồ sơ dự thi và cấp tài khoản thí sinh cho trường THCS01 (Kỳ KT2027).','HO_SO_DU_THI','THCS01'),(15,'ND_THCS01','2026-12-03 13:29:32','LAP_HO_SO_DU_THI','Lập 5 hồ sơ dự thi và cấp tài khoản thí sinh cho trường THCS02 (Kỳ KT2027).','HO_SO_DU_THI','THCS02'),(16,'ND_THCS01','2026-12-03 13:30:26','LAP_HO_SO_DU_THI','Lập 5 hồ sơ dự thi và cấp tài khoản thí sinh cho trường THCS01 (Kỳ KT2027).','HO_SO_DU_THI','THCS01'),(17,NULL,'2026-12-03 15:12:08','DANG_KY_NGUYEN_VONG','Thí sinh TSBC92FF43 xác nhận chính thức 3 nguyện vọng.','NGUYEN_VONG','TSBC92FF43'),(18,NULL,'2026-12-03 16:08:38','DANG_KY_NGUYEN_VONG','Thí sinh TS9E48A7C4 xác nhận chính thức 3 nguyện vọng.','NGUYEN_VONG','TS9E48A7C4'),(19,'ND_SO01','2026-12-03 18:10:25','PHE_DUYET_CHI_TIEU','Phê duyệt chỉ tiêu tuyển sinh năm 2027 (KH2027) cho 4 trường THPT.','CHI_TIEU_TUYEN_SINH','KH2027');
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
INSERT INTO `phan_bo_thi_sinh` VALUES ('PB01','HS01','P001','020001','Đã phân bổ'),('PB02','HS02','P001','020002','Đã phân bổ'),('PB03','HS03','P001','020003','Đã phân bổ'),('PB04','HS04','P001','020004','Đã phân bổ'),('PB05','HS05','P001','020005','Đã phân bổ'),('PB06','HS06','P001','020006','Đã phân bổ'),('PBM301','HSM301','P_M3A','930001','Đã phân bổ'),('PBM302','HSM302','P_M3A','930002','Đã phân bổ'),('PBM303','HSM303','P_M3A','930003','Đã phân bổ'),('PBM304','HSM304','P_M3A','930004','Đã phân bổ'),('PBM305','HSM305','P_M3A','930005','Đã phân bổ'),('PBM306','HSM306','P_M3A','930006','Đã phân bổ'),('PBM307','HSM307','P_M3B','930007','Đã phân bổ'),('PBM308','HSM308','P_M3B','930008','Đã phân bổ'),('PBM309','HSM309','P_M3B','930009','Đã phân bổ'),('PBM310','HSM310','P_M3B','930010','Đã phân bổ'),('PBM311','HSM311','P_M3B','930011','Đã phân bổ'),('PBM312','HSM312','P_M3B','930012','Đã phân bổ'),('PBM401','HSM401','P_M4','940001','Đã phân bổ'),('PBM402','HSM402','P_M4','940002','Đã phân bổ'),('PBM403','HSM403','P_M4','940003','Đã phân bổ'),('PBM404','HSM404','P_M4','940004','Đã phân bổ');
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phan_cong_cham_thi`
--

LOCK TABLES `phan_cong_cham_thi` WRITE;
/*!40000 ALTER TABLE `phan_cong_cham_thi` DISABLE KEYS */;
INSERT INTO `phan_cong_cham_thi` VALUES (1,'TUI4_TOAN','CBM401','CBM402','Đã phân công',1,'ND_SO01','2026-12-03 16:15:05'),(2,'TUI4_VAN','CBM403','CBM404','Đã phân công',1,'ND_SO01','2026-12-03 16:15:05'),(3,'TUI4_ANH','CBM405','CBM406','Đã phân công',1,'ND_SO01','2026-12-03 16:15:05'),(7,'TUI8004FD69B','CB009','CB010','Đã phân công',1,'ND_SO01','2026-12-03 17:10:27'),(8,'TUI12514EC05','CB001','CB002','Đã phân công',1,'ND_SO01','2026-12-03 17:10:58'),(9,'TUI8856995AE','CB015','CB016','Đã phân công',1,'ND_SO01','2026-12-03 17:11:02');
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
  CONSTRAINT `fk_pcct_ca` FOREIGN KEY (`maCaThi`) REFERENCES `ca_thi` (`maCaThi`),
  CONSTRAINT `fk_pcct_dd` FOREIGN KEY (`maDiaDiem`) REFERENCES `dia_diem_thi` (`maDiaDiem`),
  CONSTRAINT `fk_pcct_kt` FOREIGN KEY (`maKyThi`) REFERENCES `ky_thi` (`maKyThi`),
  CONSTRAINT `fk_pcct_ns` FOREIGN KEY (`maNhanSu`) REFERENCES `nhan_su` (`maNhanSu`),
  CONSTRAINT `fk_pcct_pt` FOREIGN KEY (`maPhong`) REFERENCES `phong_thi` (`maPhong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phan_cong_coi_thi`
--

LOCK TABLES `phan_cong_coi_thi` WRITE;
/*!40000 ALTER TABLE `phan_cong_coi_thi` DISABLE KEYS */;
INSERT INTO `phan_cong_coi_thi` VALUES ('PC30516B00D4','KT2027','DD03','CA04','P010','NS06','Giám thị 2','Đã phân công'),('PC30E8AD8200','KT2027','DD03','CA04','P008','NS07','Giám thị 2','Đã phân công'),('PC649AD654A0','KT2027','DD03','CA04','P009','NS01','Giám thị 2','Đã phân công'),('PC916D52B2E1','KT2027','DD03','CA04','P010','NS02','Giám thị 1','Đã phân công'),('PCBF06B685C8','KT2027','DD03','CA04','P009','NS05','Giám thị 1','Đã phân công'),('PCC5FC129378','KT2027','DD03','CA04','P008','NS03','Giám thị 1','Đã phân công'),('PCCT01','KT2026','DD01','CA01','P001','NS01','Giám thị 1','Đã phân công'),('PCCT02','KT2026','DD01','CA01','P001','NS02','Giám thị 2','Đã phân công');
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
  `maNhanSu` varchar(20) NOT NULL,
  `vaiTro` varchar(50) NOT NULL,
  PRIMARY KEY (`maPhanCong`),
  UNIQUE KEY `uq_pcrd_hd_ns` (`maHoiDong`,`maNhanSu`),
  KEY `fk_pcrd_ns` (`maNhanSu`),
  CONSTRAINT `fk_pcrd_hd` FOREIGN KEY (`maHoiDong`) REFERENCES `hoi_dong_ra_de_thi` (`maHoiDong`),
  CONSTRAINT `fk_pcrd_ns` FOREIGN KEY (`maNhanSu`) REFERENCES `nhan_su` (`maNhanSu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phan_cong_ra_de`
--

LOCK TABLES `phan_cong_ra_de` WRITE;
/*!40000 ALTER TABLE `phan_cong_ra_de` DISABLE KEYS */;
INSERT INTO `phan_cong_ra_de` VALUES ('PCRD01','HD01','NS09','Chủ tịch hội đồng'),('PCRD02','HD01','NS12','Cán bộ ra đề'),('PCRD03','HD02','NS10','Chủ tịch hội đồng'),('PCRDBC606E05','HD03','NS11','Cán bộ ra đề');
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
INSERT INTO `phong_thi` VALUES ('P001','DD01','Phòng 01',24,'Sẵn sàng'),('P002','DD01','Phòng 02',24,'Sẵn sàng'),('P003','DD01','Phòng 03',24,'Sẵn sàng'),('P004','DD02','Phòng 01',24,'Sẵn sàng'),('P005','DD02','Phòng 02',24,'Sẵn sàng'),('P006','DD02','Phòng 03',24,'Sẵn sàng'),('P007','DD02','Phòng 04',24,'Sẵn sàng'),('P008','DD03','Phòng 01',24,'Sẵn sàng'),('P009','DD03','Phòng 02',24,'Sẵn sàng'),('P010','DD03','Phòng 03',24,'Sẵn sàng'),('P011','DD07','Phòng 01',24,'Sẵn sàng'),('P012','DD07','Phòng 02',24,'Sẵn sàng'),('P013','DD07','Phòng 03',24,'Sẵn sàng'),('P014','DD07','Phòng 04',24,'Sẵn sàng'),('P015','DD08','Phòng 01',24,'Sẵn sàng'),('P016','DD08','Phòng 02',24,'Sẵn sàng'),('P017','DD08','Phòng 03',24,'Sẵn sàng'),('P018','DD08','Phòng 04',24,'Sẵn sàng'),('P019','DD08','Phòng 05',24,'Sẵn sàng'),('P_M3A','DD_M3','Phòng 01',24,'Sẵn sàng'),('P_M3B','DD_M3','Phòng 02',24,'Sẵn sàng'),('P_M4','DD_M4','Phòng 01 (M4)',24,'Sẵn sàng');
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
  PRIMARY KEY (`maPhuongXa`),
  UNIQUE KEY `uq_phuong_xa_ten` (`tenPhuongXa`,`khuVuc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phuong_xa`
--

LOCK TABLES `phuong_xa` WRITE;
/*!40000 ALTER TABLE `phuong_xa` DISABLE KEYS */;
INSERT INTO `phuong_xa` VALUES ('DK_CON_DAO','Côn Đảo','Đặc khu','TP.HCM'),('PX_AN_DONG','An Đông','Phường','TP.HCM'),('PX_AN_HOI_DONG','An Hội Đông','Phường','TP.HCM'),('PX_AN_HOI_TAY','An Hội Tây','Phường','TP.HCM'),('PX_AN_KHANH','An Khánh','Phường','TP.HCM'),('PX_AN_LAC','An Lạc','Phường','TP.HCM'),('PX_AN_NHON','An Nhơn','Phường','TP.HCM'),('PX_AN_PHU','An Phú','Phường','TP.HCM'),('PX_AN_PHU_DONG','An Phú Đông','Phường','TP.HCM'),('PX_BAN_CO','Bàn Cờ','Phường','TP.HCM'),('PX_BAY_HIEN','Bảy Hiền','Phường','TP.HCM'),('PX_BA_RIA','Bà Rịa','Phường','TP.HCM'),('PX_BEN_CAT','Bến Cát','Phường','TP.HCM'),('PX_BEN_THANH','Bến Thành','Phường','TP.HCM'),('PX_BINH_CO','Bình Cơ','Phường','TP.HCM'),('PX_BINH_DONG','Bình Đông','Phường','TP.HCM'),('PX_BINH_DUONG','Bình Dương','Phường','TP.HCM'),('PX_BINH_HOA','Bình Hòa','Phường','TP.HCM'),('PX_BINH_HUNG_HOA','Bình Hưng Hòa','Phường','TP.HCM'),('PX_BINH_LOI_TRUNG','Bình Lợi Trung','Phường','TP.HCM'),('PX_BINH_PHU','Bình Phú','Phường','TP.HCM'),('PX_BINH_QUOI','Bình Quới','Phường','TP.HCM'),('PX_BINH_TAN','Bình Tân','Phường','TP.HCM'),('PX_BINH_TAY','Bình Tây','Phường','TP.HCM'),('PX_BINH_THANH','Bình Thạnh','Phường','TP.HCM'),('PX_BINH_THOI','Bình Thới','Phường','TP.HCM'),('PX_BINH_TIEN','Bình Tiên','Phường','TP.HCM'),('PX_BINH_TRI_DONG','Bình Trị Đông','Phường','TP.HCM'),('PX_BINH_TRUNG','Bình Trưng','Phường','TP.HCM'),('PX_CAT_LAI','Cát Lái','Phường','TP.HCM'),('PX_CAU_KIEU','Cầu Kiệu','Phường','TP.HCM'),('PX_CAU_ONG_LANH','Cầu Ông Lãnh','Phường','TP.HCM'),('PX_CHANH_HIEP','Chánh Hiệp','Phường','TP.HCM'),('PX_CHANH_HUNG','Chánh Hưng','Phường','TP.HCM'),('PX_CHANH_PHU_HOA','Chánh Phú Hòa','Phường','TP.HCM'),('PX_CHO_LON','Chợ Lớn','Phường','TP.HCM'),('PX_CHO_QUAN','Chợ Quán','Phường','TP.HCM'),('PX_DIEN_HONG','Diên Hồng','Phường','TP.HCM'),('PX_DI_AN','Dĩ An','Phường','TP.HCM'),('PX_DONG_HOA','Đông Hòa','Phường','TP.HCM'),('PX_DONG_HUNG_THUAN','Đông Hưng Thuận','Phường','TP.HCM'),('PX_DUC_NHUAN','Đức Nhuận','Phường','TP.HCM'),('PX_GIA_DINH','Gia Định','Phường','TP.HCM'),('PX_GO_VAP','Gò Vấp','Phường','TP.HCM'),('PX_HANH_THONG','Hạnh Thông','Phường','TP.HCM'),('PX_HIEP_BINH','Hiệp Bình','Phường','TP.HCM'),('PX_HOA_BINH','Hòa Bình','Phường','TP.HCM'),('PX_HOA_HUNG','Hòa Hưng','Phường','TP.HCM'),('PX_HOA_LOI','Hòa Lợi','Phường','TP.HCM'),('PX_KHANH_HOI','Khánh Hội','Phường','TP.HCM'),('PX_LAI_THIEU','Lái Thiêu','Phường','TP.HCM'),('PX_LINH_XUAN','Linh Xuân','Phường','TP.HCM'),('PX_LONG_BINH','Long Bình','Phường','TP.HCM'),('PX_LONG_HUONG','Long Hương','Phường','TP.HCM'),('PX_LONG_NGUYEN','Long Nguyên','Phường','TP.HCM'),('PX_LONG_PHUOC','Long Phước','Phường','TP.HCM'),('PX_LONG_TRUONG','Long Trường','Phường','TP.HCM'),('PX_MINH_PHUNG','Minh Phụng','Phường','TP.HCM'),('PX_NHIEU_LOC','Nhiêu Lộc','Phường','TP.HCM'),('PX_PHUOC_LONG','Phước Long','Phường','TP.HCM'),('PX_PHUOC_THANG','Phước Thắng','Phường','TP.HCM'),('PX_PHU_AN','Phú An','Phường','TP.HCM'),('PX_PHU_DINH','Phú Định','Phường','TP.HCM'),('PX_PHU_LAM','Phú Lâm','Phường','TP.HCM'),('PX_PHU_LOI','Phú Lợi','Phường','TP.HCM'),('PX_PHU_MY','Phú Mỹ','Phường','TP.HCM'),('PX_PHU_NHUAN','Phú Nhuận','Phường','TP.HCM'),('PX_PHU_THANH','Phú Thạnh','Phường','TP.HCM'),('PX_PHU_THO','Phú Thọ','Phường','TP.HCM'),('PX_PHU_THO_HOA','Phú Thọ Hòa','Phường','TP.HCM'),('PX_PHU_THUAN','Phú Thuận','Phường','TP.HCM'),('PX_RACH_DUA','Rạch Dừa','Phường','TP.HCM'),('PX_SAI_GON','Sài Gòn','Phường','TP.HCM'),('PX_TAM_BINH','Tam Bình','Phường','TP.HCM'),('PX_TAM_LONG','Tam Long','Phường','TP.HCM'),('PX_TAM_THANG','Tam Thắng','Phường','TP.HCM'),('PX_TANG_NHON_PHU','Tăng Nhơn Phú','Phường','TP.HCM'),('PX_TAN_BINH','Tân Bình','Phường','TP.HCM'),('PX_TAN_DINH','Tân Định','Phường','TP.HCM'),('PX_TAN_DONG_HIEP','Tân Đông Hiệp','Phường','TP.HCM'),('PX_TAN_HAI','Tân Hải','Phường','TP.HCM'),('PX_TAN_HIEP','Tân Hiệp','Phường','TP.HCM'),('PX_TAN_HOA','Tân Hòa','Phường','TP.HCM'),('PX_TAN_HUNG','Tân Hưng','Phường','TP.HCM'),('PX_TAN_KHANH','Tân Khánh','Phường','TP.HCM'),('PX_TAN_MY','Tân Mỹ','Phường','TP.HCM'),('PX_TAN_PHU','Tân Phú','Phường','TP.HCM'),('PX_TAN_PHUOC','Tân Phước','Phường','TP.HCM'),('PX_TAN_SON','Tân Sơn','Phường','TP.HCM'),('PX_TAN_SON_HOA','Tân Sơn Hòa','Phường','TP.HCM'),('PX_TAN_SON_NHAT','Tân Sơn Nhất','Phường','TP.HCM'),('PX_TAN_SON_NHI','Tân Sơn Nhì','Phường','TP.HCM'),('PX_TAN_TAO','Tân Tạo','Phường','TP.HCM'),('PX_TAN_THANH','Tân Thành','Phường','TP.HCM'),('PX_TAN_THOI_HIEP','Tân Thới Hiệp','Phường','TP.HCM'),('PX_TAN_THUAN','Tân Thuận','Phường','TP.HCM'),('PX_TAN_UYEN','Tân Uyên','Phường','TP.HCM'),('PX_TAY_NAM','Tây Nam','Phường','TP.HCM'),('PX_TAY_THANH','Tây Thạnh','Phường','TP.HCM'),('PX_THANH_MY_TAY','Thạnh Mỹ Tây','Phường','TP.HCM'),('PX_THOI_AN','Thới An','Phường','TP.HCM'),('PX_THOI_HOA','Thới Hòa','Phường','TP.HCM'),('PX_THONG_TAY_HOI','Thông Tây Hội','Phường','TP.HCM'),('PX_THUAN_AN','Thuận An','Phường','TP.HCM'),('PX_THUAN_GIAO','Thuận Giao','Phường','TP.HCM'),('PX_THU_DAU_MOT','Thủ Dầu Một','Phường','TP.HCM'),('PX_THU_DUC','Thủ Đức','Phường','TP.HCM'),('PX_TRUNG_MY_TAY','Trung Mỹ Tây','Phường','TP.HCM'),('PX_VINH_HOI','Vĩnh Hội','Phường','TP.HCM'),('PX_VINH_TAN','Vĩnh Tân','Phường','TP.HCM'),('PX_VUNG_TAU','Vũng Tàu','Phường','TP.HCM'),('PX_VUON_LAI','Vườn Lài','Phường','TP.HCM'),('PX_XOM_CHIEU','Xóm Chiếu','Phường','TP.HCM'),('PX_XUAN_HOA','Xuân Hòa','Phường','TP.HCM'),('XA_AN_LONG','An Long','Xã','TP.HCM'),('XA_AN_NHON_TAY','An Nhơn Tây','Xã','TP.HCM'),('XA_AN_THOI_DONG','An Thới Đông','Xã','TP.HCM'),('XA_BAC_TAN_UYEN','Bắc Tân Uyên','Xã','TP.HCM'),('XA_BAU_BANG','Bàu Bàng','Xã','TP.HCM'),('XA_BAU_LAM','Bàu Lâm','Xã','TP.HCM'),('XA_BA_DIEM','Bà Điểm','Xã','TP.HCM'),('XA_BINH_CHANH','Bình Chánh','Xã','TP.HCM'),('XA_BINH_CHAU','Bình Châu','Xã','TP.HCM'),('XA_BINH_GIA','Bình Giã','Xã','TP.HCM'),('XA_BINH_HUNG','Bình Hưng','Xã','TP.HCM'),('XA_BINH_KHANH','Bình Khánh','Xã','TP.HCM'),('XA_BINH_LOI','Bình Lợi','Xã','TP.HCM'),('XA_BINH_MY','Bình Mỹ','Xã','TP.HCM'),('XA_CAN_GIO','Cần Giờ','Xã','TP.HCM'),('XA_CHAU_DUC','Châu Đức','Xã','TP.HCM'),('XA_CHAU_PHA','Châu Pha','Xã','TP.HCM'),('XA_CU_CHI','Củ Chi','Xã','TP.HCM'),('XA_DAT_DO','Đất Đỏ','Xã','TP.HCM'),('XA_DAU_TIENG','Dầu Tiếng','Xã','TP.HCM'),('XA_DONG_THANH','Đông Thạnh','Xã','TP.HCM'),('XA_HIEP_PHUOC','Hiệp Phước','Xã','TP.HCM'),('XA_HOA_HIEP','Hòa Hiệp','Xã','TP.HCM'),('XA_HOA_HOI','Hòa Hội','Xã','TP.HCM'),('XA_HOC_MON','Hóc Môn','Xã','TP.HCM'),('XA_HO_TRAM','Hồ Tràm','Xã','TP.HCM'),('XA_HUNG_LONG','Hưng Long','Xã','TP.HCM'),('XA_KIM_LONG','Kim Long','Xã','TP.HCM'),('XA_LONG_DIEN','Long Điền','Xã','TP.HCM'),('XA_LONG_HAI','Long Hải','Xã','TP.HCM'),('XA_LONG_HOA','Long Hòa','Xã','TP.HCM'),('XA_LONG_SON','Long Sơn','Xã','TP.HCM'),('XA_MINH_THANH','Minh Thạnh','Xã','TP.HCM'),('XA_NGAI_GIAO','Ngãi Giao','Xã','TP.HCM'),('XA_NGHIA_THANH','Nghĩa Thành','Xã','TP.HCM'),('XA_NHA_BE','Nhà Bè','Xã','TP.HCM'),('XA_NHUAN_DUC','Nhuận Đức','Xã','TP.HCM'),('XA_PHUOC_HAI','Phước Hải','Xã','TP.HCM'),('XA_PHUOC_HOA','Phước Hòa','Xã','TP.HCM'),('XA_PHUOC_THANH','Phước Thành','Xã','TP.HCM'),('XA_PHU_GIAO','Phú Giáo','Xã','TP.HCM'),('XA_PHU_HOA_DONG','Phú Hòa Đông','Xã','TP.HCM'),('XA_TAN_AN_HOI','Tân An Hội','Xã','TP.HCM'),('XA_TAN_NHUT','Tân Nhựt','Xã','TP.HCM'),('XA_TAN_VINH_LOC','Tân Vĩnh Lộc','Xã','TP.HCM'),('XA_THAI_MY','Thái Mỹ','Xã','TP.HCM'),('XA_THANH_AN_CAN_GIO','Thanh An','Xã','TP.HCM'),('XA_THUONG_TAN','Thường Tân','Xã','TP.HCM'),('XA_TRU_VAN_THO','Trừ Văn Thố','Xã','TP.HCM'),('XA_VINH_LOC','Vĩnh Lộc','Xã','TP.HCM'),('XA_XUAN_SON','Xuân Sơn','Xã','TP.HCM'),('XA_XUAN_THOI_SON','Xuân Thới Sơn','Xã','TP.HCM'),('XA_XUYEN_MOC','Xuyên Mộc','Xã','TP.HCM');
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
INSERT INTO `quy_tac_xet_tuyen` VALUES ('QT2026','Quy tắc xét tuyển lớp 10 năm 2026','{\"congThuc\":\"Toan*heSoToan + Van*heSoVan + Anh*heSoAnh + MonChuyen*heSoMonChuyen + UuTien\",\"heSoToan\":1,\"heSoVan\":1,\"heSoAnh\":1,\"heSoMonChuyen\":2,\"diemUuTienToiDa\":2,\"diemLiet\":0,\"xetTheoThuTuNV\":true}','Đang áp dụng');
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
INSERT INTO `thi_sinh` VALUES ('TS01','079211000001','Lê Minh Khôi','2011-03-15','Nam','Tân Bình, TP.HCM','THCS01','ND_TS01'),('TS02','079311000002','Nguyễn Ngọc Bảo Trân','2011-07-22','Nữ','Quận 3, TP.HCM','THCS02','ND_TS02'),('TS03','079211000003','Phạm Gia Huy','2011-01-10','Nam','Tân Bình, TP.HCM','THCS01','ND_TS03'),('TS04','079311000004','Võ Hoàng Yến','2011-09-05','Nữ','Phú Nhuận, TP.HCM','THCS02','ND_TS04'),('TS05','079211000005','Đặng Quốc Bảo','2011-11-18','Nam','Bình Thạnh, TP.HCM','THCS01','ND_TS05'),('TS06','079311000006','Hoàng Thảo Vy','2011-05-30','Nữ','Gò Vấp, TP.HCM','THCS02','ND_TS06'),('TSM301','079333000001','Nguyễn Minh Anh','2011-04-12','Nam','TP.HCM','THCS01','ND_M301'),('TSM302','079333000002','Trần Quốc Bình','2011-04-12','Nữ','TP.HCM','THCS01','ND_M302'),('TSM303','079333000003','Lê Thị Chi','2011-04-12','Nam','TP.HCM','THCS01','ND_M303'),('TSM304','079333000004','Phạm Đức Dũng','2011-04-12','Nữ','TP.HCM','THCS01','ND_M304'),('TSM305','079333000005','Võ Ngọc Hà','2011-04-12','Nam','TP.HCM','THCS01','ND_M305'),('TSM306','079333000006','Đặng Gia Khang','2011-04-12','Nữ','TP.HCM','THCS01','ND_M306'),('TSM307','079333000007','Bùi Thanh Lam','2011-04-12','Nam','TP.HCM','THCS01','ND_M307'),('TSM308','079333000008','Hoàng Nhật Minh','2011-04-12','Nữ','TP.HCM','THCS01','ND_M308'),('TSM309','079333000009','Ngô Bảo Ngọc','2011-04-12','Nam','TP.HCM','THCS01','ND_M309'),('TSM310','079333000010','Đỗ Tấn Phát','2011-04-12','Nữ','TP.HCM','THCS01','ND_M310'),('TSM311','079333000011','Huỳnh Như Quỳnh','2011-04-12','Nam','TP.HCM','THCS01','ND_M311'),('TSM312','079333000012','Phan Văn Sơn','2011-04-12','Nữ','TP.HCM','THCS01','ND_M312'),('TSM401','079444000001','Trần Gia Bảo (M4)','2011-02-10','Nam','TP.HCM','THCS01','ND_M4TS01'),('TSM402','079444000002','Lê Ngọc Minh (M4)','2011-05-14','Nữ','TP.HCM','THCS01','ND_M4TS02'),('TSM403','079444000003','Phạm Thảo Vy (M4)','2011-08-22','Nữ','TP.HCM','THCS02','ND_M4TS03'),('TSM404','079444000004','Nguyễn Hải Đăng (M4)','2011-10-05','Nam','TP.HCM','THCS02','ND_M4TS04');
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
  `maKyThi` varchar(20) DEFAULT NULL,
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
INSERT INTO `tui_bai_thi` VALUES ('TUI12514EC05','KT2027','MON_TOAN','P001','BCA1','Chờ chấm'),('TUI3_AA','KT_TEST3','MON_ANH','P_M3A','','Chờ chấm'),('TUI3_AB','KT_TEST3','MON_ANH','P_M3B','','Chờ chấm'),('TUI3_TA','KT_TEST3','MON_TOAN','P_M3A','','Chờ chấm'),('TUI3_TB','KT_TEST3','MON_TOAN','P_M3B','','Chờ chấm'),('TUI3_VA','KT_TEST3','MON_VAN','P_M3A','','Chờ chấm'),('TUI3_VB','KT_TEST3','MON_VAN','P_M3B','','Chờ chấm'),('TUI4_ANH','KT_TEST3','MON_ANH','P_M4','BI_M4_A01','Chờ chấm'),('TUI4_TOAN','KT_TEST3','MON_TOAN','P_M4','BI_M4_T01','Chờ chấm'),('TUI4_VAN','KT_TEST3','MON_VAN','P_M4','BI_M4_V01','Chờ chấm'),('TUI8004FD69B','KT2027','MON_VAN','P001','','Chờ chấm'),('TUI8856995AE','KT2027','MON_ANH','P001','','Chờ chấm'),('TUI_ANH','KT2026','MON_ANH','P001','BI_A01','Đã chấm xong'),('TUI_TOAN','KT2026','MON_TOAN','P001','BI_T01','Đã chấm xong'),('TUI_VAN','KT2026','MON_VAN','P001','BI_V01','Đã chấm xong');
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
/*!40000 ALTER TABLE `xac_nhan_nhap_hoc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'tuyen_sinh_10'
--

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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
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

    -- Lấy điểm từng môn (ưu tiên điểm phúc khảo nếu đã cập nhật)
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

    -- Lấy tổng điểm ưu tiên của thí sinh
    SELECT COALESCE(SUM(dtut.mucUuTien), 0)
    INTO v_diemUuTien
    FROM HO_SO_DU_THI hs
    JOIN THI_SINH_UU_TIEN tsut ON tsut.maThiSinh = hs.maThiSinh
    JOIN DOI_TUONG_UU_TIEN dtut ON dtut.maDoiTuong = tsut.maDoiTuong
    WHERE hs.maHoSo = p_maHoSo;

    -- Trọng số và mức ưu tiên lấy từ quy tắc đang áp dụng, không ghi cứng trong thuật toán.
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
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
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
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

    -- Chuyển trạng thái Dự kiến -> Đã phê duyệt
    UPDATE KET_QUA_XET_TUYEN kq
    JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
    SET kq.trangThai = 'Đã phê duyệt',
        kq.nguoiPheDuyet = p_nguoiPheDuyet,
        kq.thoiGianPheDuyet = NOW()
    WHERE hs.maKyThi = p_maKyThi
      AND kq.trangThai = 'Dự kiến';

    SET p_soLuongPheDuyet = ROW_COUNT();

    -- Ghi nhật ký hệ thống
    INSERT INTO NHAT_KY_HE_THONG (maNguoiDung, thaoTac, noiDung, doiTuongTacDong, maBanGhi)
    VALUES (p_nguoiPheDuyet, 'PHE_DUYET_KQTS', CONCAT('Phê duyệt ', p_soLuongPheDuyet, ' kết quả xét tuyển kỳ ', p_maKyThi), 'KET_QUA_XET_TUYEN', p_maKyThi);

    -- Khởi tạo danh sách theo từng trường ngay trong cùng transaction phê duyệt.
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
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

    -- Tác vụ xác nhận đồng thời ghi trạng thái hồ sơ giấy để cùng rollback nếu thất bại.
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
-- Current Database: `tuyen_sinh_10`
--

USE `tuyen_sinh_10`;

--
-- Final view structure for view `vw_danhsachtrungtuyen`
--

/*!50001 DROP VIEW IF EXISTS `vw_danhsachtrungtuyen`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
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
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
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

-- Dump completed on 2026-12-04  0:25:48
