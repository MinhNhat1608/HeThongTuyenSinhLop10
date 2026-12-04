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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
CREATE FUNCTION `fn_DemNguyenVongTheoTruong`(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_thuTuUuTien INT) RETURNS int(11)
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
CREATE FUNCTION `fn_DemThiSinhTrungTuyen`(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci) RETURNS int(11)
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
CREATE FUNCTION `fn_TinhTongDiemXetTuyen`(p_maHoSo VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maHeXetTuyen VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci) RETURNS decimal(5,2)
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
CREATE FUNCTION `fn_TinhTyLeNhapHoc`(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci) RETURNS decimal(5,2)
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
CREATE PROCEDURE `sp_CapNhatDiemPhucKhao`(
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
CREATE PROCEDURE `sp_CapNhatDiemThi`(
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
CREATE PROCEDURE `sp_PheDuyetKetQuaTuyenSinh`(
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
CREATE PROCEDURE `sp_XacNhanNhapHoc`(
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
/*!50013 SQL SECURITY DEFINER */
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
/*!50013 SQL SECURITY DEFINER */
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

-- Dump completed on 2026-12-04 16:07:39

-- ============================================================================
-- DAT LIEU THAM CHIEU PRODUCTION (TRUONG TP.HCM, CHI TIEU 2026)
-- ============================================================================
-- Du lieu tham chieu production: vai tro, danh muc truong va chi tieu 2026 da ban hanh.

-- ===== production_reference_data.sql =====

USE tuyen_sinh_10;
SET NAMES utf8mb4;

INSERT IGNORE INTO `vai_tro` VALUES ('VT_HDPK','Hội đồng phúc khảo','Cập nhật điểm phúc khảo và biên bản giải trình'),('VT_HDT','Hội đồng thi','Cập nhật điểm thi theo túi bài và mã phách'),('VT_SO','Cán bộ Sở GD&ĐT','Phê duyệt chỉ tiêu, kết quả tuyển sinh và xuất báo cáo thống kê'),('VT_THCS','Cán bộ Trường THCS','Lập hồ sơ dự thi và cấp tài khoản cho học sinh lớp 9'),('VT_THPT','Cán bộ Trường THPT','Tiếp nhận danh sách trúng tuyển và xác nhận nhập học'),('VT_TS','Thí sinh','Đăng ký nguyện vọng và tra cứu kết quả');
INSERT IGNORE INTO `quyen` VALUES ('Q_BC_TK','Xuất báo cáo thống kê','Xem và tải báo cáo thống kê tuyển sinh'),('Q_CN_DIEM','Cập nhật điểm thi','Upload file điểm thi, kiểm tra mã phách và chốt điểm bài thi'),('Q_CN_NV','Cập nhật nguyện vọng','Điều chỉnh nguyện vọng trong thời hạn cổng mở'),('Q_CN_PK','Cập nhật điểm phúc khảo','Upload file điểm phúc khảo kèm biên bản giải trình'),('Q_DK_NV','Đăng ký nguyện vọng','Đăng ký và xác nhận nguyện vọng dự tuyển'),('Q_LAP_HS','Lập hồ sơ dự thi','Nhập danh sách học sinh từ Excel và lập hồ sơ dự thi'),('Q_PB_CT','Phân bổ chỉ tiêu tuyển sinh','Thiết lập và phê duyệt chỉ tiêu tuyển sinh cho trường THPT'),('Q_PD_KQTS','Phê duyệt kết quả tuyển sinh','Tạo và phê duyệt kết quả xét tuyển'),('Q_PQ_ND','Phân quyền người dùng','Quản lý vai trò và quyền hạn người dùng trong hệ thống'),('Q_TC_DIEM','Tra cứu điểm thi & kết quả','Xem bảng điểm chi tiết, kết quả trúng tuyển và tải phiếu báo điểm PDF'),('Q_TN_DSTT','Tiếp nhận danh sách trúng tuyển','Tiếp nhận và tải danh sách trúng tuyển của trường'),('Q_XN_NH','Xác nhận nhập học','Xác nhận nhập học cho thí sinh trúng tuyển');
INSERT IGNORE INTO `vai_tro_quyen` VALUES ('VT_HDPK','Q_CN_PK'),('VT_HDT','Q_CN_DIEM'),('VT_SO','Q_BC_TK'),('VT_SO','Q_CN_DIEM'),('VT_SO','Q_CN_PK'),('VT_SO','Q_PB_CT'),('VT_SO','Q_PD_KQTS'),('VT_SO','Q_PQ_ND'),('VT_THCS','Q_LAP_HS'),('VT_THPT','Q_TN_DSTT'),('VT_THPT','Q_XN_NH'),('VT_TS','Q_CN_NV'),('VT_TS','Q_DK_NV'),('VT_TS','Q_TC_DIEM');
INSERT IGNORE INTO `he_xet_tuyen` VALUES ('HE_CHUYEN','Hệ Chuyên','Xét tuyển lớp 10 chuyên (Toán + Văn + Anh + Môn chuyên x2 + Ưu tiên)'),('HE_THUONG','Hệ Thường','Xét tuyển lớp 10 công lập đại trà (Toán + Văn + Anh + Ưu tiên)'),('HE_TICHHOP','Hệ Tích Hợp','Xét tuyển lớp 10 chương trình tiếng Anh tích hợp');
INSERT IGNORE INTO `doi_tuong_uu_tien` VALUES ('UT00','Không ưu tiên',0.00),('UT01','Con thương binh, bệnh binh',1.50),('UT02','Dân tộc thiểu số / Vùng khó khăn',1.00);
INSERT IGNORE INTO `mon_thi` VALUES ('MON_ANH','Tiếng Anh'),('MON_TOAN','Toán'),('MON_VAN','Ngữ văn');


-- ===== production_hcm_school_catalog.sql =====

-- Chay mot lan tren database tuyen_sinh_10 dang su dung.
-- Migration idempotent: co the chay lai neu da tao bang/cot.
USE tuyen_sinh_10;
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS PHUONG_XA (
    maPhuongXa VARCHAR(20) PRIMARY KEY,
    tenPhuongXa VARCHAR(120) NOT NULL,
    loaiDonVi ENUM('Phường', 'Xã', 'Đặc khu') NOT NULL,
    khuVuc VARCHAR(80) NOT NULL DEFAULT 'TP.HCM'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Reassert the enum labels in case the table was first created through a
-- Windows console whose active code page altered Vietnamese characters.
ALTER TABLE PHUONG_XA MODIFY loaiDonVi ENUM('Phường', 'Xã', 'Đặc khu') NOT NULL;

INSERT IGNORE INTO PHUONG_XA (maPhuongXa, tenPhuongXa, loaiDonVi, khuVuc) VALUES
('PX_HIEP_BINH', 'Hiệp Bình', 'Phường', 'TP.HCM'),
('PX_TAM_BINH', 'Tam Bình', 'Phường', 'TP.HCM'),
('PX_THU_DUC', 'Thủ Đức', 'Phường', 'TP.HCM'),
('PX_LINH_XUAN', 'Linh Xuân', 'Phường', 'TP.HCM'),
('PX_LONG_BINH', 'Long Bình', 'Phường', 'TP.HCM'),
('PX_TANG_NHON_PHU', 'Tăng Nhơn Phú', 'Phường', 'TP.HCM'),
('PX_PHUOC_LONG', 'Phước Long', 'Phường', 'TP.HCM'),
('PX_LONG_PHUOC', 'Long Phước', 'Phường', 'TP.HCM'),
('PX_LONG_TRUONG', 'Long Trường', 'Phường', 'TP.HCM'),
('PX_AN_KHANH', 'An Khánh', 'Phường', 'TP.HCM'),
('PX_BINH_TRUNG', 'Bình Trưng', 'Phường', 'TP.HCM'),
('PX_CAT_LAI', 'Cát Lái', 'Phường', 'TP.HCM'),
('PX_TAN_DINH', 'Tân Định', 'Phường', 'TP.HCM'),
('PX_SAI_GON', 'Sài Gòn', 'Phường', 'TP.HCM'),
('PX_BEN_THANH', 'Bến Thành', 'Phường', 'TP.HCM'),
('PX_CAU_ONG_LANH', 'Cầu Ông Lãnh', 'Phường', 'TP.HCM'),
('PX_XUAN_HOA', 'Xuân Hòa', 'Phường', 'TP.HCM'),
('PX_BAN_CO', 'Bàn Cờ', 'Phường', 'TP.HCM'),
('PX_NHIEU_LOC', 'Nhiêu Lộc', 'Phường', 'TP.HCM'),
('PX_VINH_HOI', 'Vĩnh Hội', 'Phường', 'TP.HCM'),
('PX_KHANH_HOI', 'Khánh Hội', 'Phường', 'TP.HCM'),
('PX_XOM_CHIEU', 'Xóm Chiếu', 'Phường', 'TP.HCM'),
('PX_CHO_QUAN', 'Chợ Quán', 'Phường', 'TP.HCM'),
('PX_AN_DONG', 'An Đông', 'Phường', 'TP.HCM'),
('PX_CHO_LON', 'Chợ Lớn', 'Phường', 'TP.HCM'),
('PX_BINH_TIEN', 'Bình Tiên', 'Phường', 'TP.HCM'),
('PX_BINH_TAY', 'Bình Tây', 'Phường', 'TP.HCM'),
('PX_BINH_PHU', 'Bình Phú', 'Phường', 'TP.HCM'),
('PX_PHU_LAM', 'Phú Lâm', 'Phường', 'TP.HCM'),
('PX_TAN_MY', 'Tân Mỹ', 'Phường', 'TP.HCM'),
('PX_TAN_HUNG', 'Tân Hưng', 'Phường', 'TP.HCM'),
('PX_TAN_THUAN', 'Tân Thuận', 'Phường', 'TP.HCM'),
('PX_PHU_THUAN', 'Phú Thuận', 'Phường', 'TP.HCM'),
('PX_CHANH_HUNG', 'Chánh Hưng', 'Phường', 'TP.HCM'),
('PX_BINH_DONG', 'Bình Đông', 'Phường', 'TP.HCM'),
('PX_PHU_DINH', 'Phú Định', 'Phường', 'TP.HCM'),
('PX_VUON_LAI', 'Vườn Lài', 'Phường', 'TP.HCM'),
('PX_DIEN_HONG', 'Diên Hồng', 'Phường', 'TP.HCM'),
('PX_HOA_HUNG', 'Hòa Hưng', 'Phường', 'TP.HCM'),
('PX_HOA_BINH', 'Hòa Bình', 'Phường', 'TP.HCM'),
('PX_PHU_THO', 'Phú Thọ', 'Phường', 'TP.HCM'),
('PX_BINH_THOI', 'Bình Thới', 'Phường', 'TP.HCM'),
('PX_MINH_PHUNG', 'Minh Phụng', 'Phường', 'TP.HCM'),
('PX_DONG_HUNG_THUAN', 'Đông Hưng Thuận', 'Phường', 'TP.HCM'),
('PX_TRUNG_MY_TAY', 'Trung Mỹ Tây', 'Phường', 'TP.HCM'),
('PX_TAN_THOI_HIEP', 'Tân Thới Hiệp', 'Phường', 'TP.HCM'),
('PX_THOI_AN', 'Thới An', 'Phường', 'TP.HCM'),
('PX_AN_PHU_DONG', 'An Phú Đông', 'Phường', 'TP.HCM'),
('PX_BINH_TAN', 'Bình Tân', 'Phường', 'TP.HCM'),
('PX_BINH_HUNG_HOA', 'Bình Hưng Hòa', 'Phường', 'TP.HCM'),
('PX_BINH_TRI_DONG', 'Bình Trị Đông', 'Phường', 'TP.HCM'),
('PX_AN_LAC', 'An Lạc', 'Phường', 'TP.HCM'),
('PX_TAN_TAO', 'Tân Tạo', 'Phường', 'TP.HCM'),
('PX_GIA_DINH', 'Gia Định', 'Phường', 'TP.HCM'),
('PX_BINH_THANH', 'Bình Thạnh', 'Phường', 'TP.HCM'),
('PX_BINH_LOI_TRUNG', 'Bình Lợi Trung', 'Phường', 'TP.HCM'),
('PX_THANH_MY_TAY', 'Thạnh Mỹ Tây', 'Phường', 'TP.HCM'),
('PX_BINH_QUOI', 'Bình Quới', 'Phường', 'TP.HCM'),
('PX_HANH_THONG', 'Hạnh Thông', 'Phường', 'TP.HCM'),
('PX_AN_NHON', 'An Nhơn', 'Phường', 'TP.HCM'),
('PX_GO_VAP', 'Gò Vấp', 'Phường', 'TP.HCM'),
('PX_THONG_TAY_HOI', 'Thông Tây Hội', 'Phường', 'TP.HCM'),
('PX_AN_HOI_TAY', 'An Hội Tây', 'Phường', 'TP.HCM'),
('PX_AN_HOI_DONG', 'An Hội Đông', 'Phường', 'TP.HCM'),
('PX_DUC_NHUAN', 'Đức Nhuận', 'Phường', 'TP.HCM'),
('PX_CAU_KIEU', 'Cầu Kiệu', 'Phường', 'TP.HCM'),
('PX_PHU_NHUAN', 'Phú Nhuận', 'Phường', 'TP.HCM'),
('PX_TAN_SON_HOA', 'Tân Sơn Hòa', 'Phường', 'TP.HCM'),
('PX_TAN_SON_NHAT', 'Tân Sơn Nhất', 'Phường', 'TP.HCM'),
('PX_TAN_HOA', 'Tân Hòa', 'Phường', 'TP.HCM'),
('PX_BAY_HIEN', 'Bảy Hiền', 'Phường', 'TP.HCM'),
('PX_TAN_BINH', 'Tân Bình', 'Phường', 'TP.HCM'),
('PX_TAN_SON', 'Tân Sơn', 'Phường', 'TP.HCM'),
('PX_TAY_THANH', 'Tây Thạnh', 'Phường', 'TP.HCM'),
('PX_TAN_SON_NHI', 'Tân Sơn Nhì', 'Phường', 'TP.HCM'),
('PX_PHU_THO_HOA', 'Phú Thọ Hòa', 'Phường', 'TP.HCM'),
('PX_PHU_THANH', 'Phú Thạnh', 'Phường', 'TP.HCM'),
('PX_TAN_PHU', 'Tân Phú', 'Phường', 'TP.HCM'),
('PX_DONG_HOA', 'Đông Hòa', 'Phường', 'TP.HCM'),
('PX_DI_AN', 'Dĩ An', 'Phường', 'TP.HCM'),
('PX_TAN_DONG_HIEP', 'Tân Đông Hiệp', 'Phường', 'TP.HCM'),
('PX_THUAN_AN', 'Thuận An', 'Phường', 'TP.HCM'),
('PX_THUAN_GIAO', 'Thuận Giao', 'Phường', 'TP.HCM'),
('PX_BINH_HOA', 'Bình Hòa', 'Phường', 'TP.HCM'),
('PX_LAI_THIEU', 'Lái Thiêu', 'Phường', 'TP.HCM'),
('PX_AN_PHU', 'An Phú', 'Phường', 'TP.HCM'),
('PX_BINH_DUONG', 'Bình Dương', 'Phường', 'TP.HCM'),
('PX_CHANH_HIEP', 'Chánh Hiệp', 'Phường', 'TP.HCM'),
('PX_THU_DAU_MOT', 'Thủ Dầu Một', 'Phường', 'TP.HCM'),
('PX_PHU_LOI', 'Phú Lợi', 'Phường', 'TP.HCM'),
('PX_VINH_TAN', 'Vĩnh Tân', 'Phường', 'TP.HCM'),
('PX_BINH_CO', 'Bình Cơ', 'Phường', 'TP.HCM'),
('PX_TAN_UYEN', 'Tân Uyên', 'Phường', 'TP.HCM'),
('PX_TAN_HIEP', 'Tân Hiệp', 'Phường', 'TP.HCM'),
('PX_TAN_KHANH', 'Tân Khánh', 'Phường', 'TP.HCM'),
('PX_PHU_AN', 'Phú An', 'Phường', 'TP.HCM'),
('PX_TAY_NAM', 'Tây Nam', 'Phường', 'TP.HCM'),
('PX_LONG_NGUYEN', 'Long Nguyên', 'Phường', 'TP.HCM'),
('PX_BEN_CAT', 'Bến Cát', 'Phường', 'TP.HCM'),
('PX_CHANH_PHU_HOA', 'Chánh Phú Hòa', 'Phường', 'TP.HCM'),
('PX_THOI_HOA', 'Thới Hòa', 'Phường', 'TP.HCM'),
('PX_HOA_LOI', 'Hòa Lợi', 'Phường', 'TP.HCM'),
('PX_BA_RIA', 'Bà Rịa', 'Phường', 'TP.HCM'),
('PX_LONG_HUONG', 'Long Hương', 'Phường', 'TP.HCM'),
('PX_TAM_LONG', 'Tam Long', 'Phường', 'TP.HCM'),
('PX_VUNG_TAU', 'Vũng Tàu', 'Phường', 'TP.HCM'),
('PX_TAM_THANG', 'Tam Thắng', 'Phường', 'TP.HCM'),
('PX_RACH_DUA', 'Rạch Dừa', 'Phường', 'TP.HCM'),
('PX_PHUOC_THANG', 'Phước Thắng', 'Phường', 'TP.HCM'),
('PX_TAN_HAI', 'Tân Hải', 'Phường', 'TP.HCM'),
('PX_TAN_PHUOC', 'Tân Phước', 'Phường', 'TP.HCM'),
('PX_PHU_MY', 'Phú Mỹ', 'Phường', 'TP.HCM'),
('PX_TAN_THANH', 'Tân Thành', 'Phường', 'TP.HCM'),
('XA_VINH_LOC', 'Vĩnh Lộc', 'Xã', 'TP.HCM'),
('XA_TAN_VINH_LOC', 'Tân Vĩnh Lộc', 'Xã', 'TP.HCM'),
('XA_BINH_LOI', 'Bình Lợi', 'Xã', 'TP.HCM'),
('XA_TAN_NHUT', 'Tân Nhựt', 'Xã', 'TP.HCM'),
('XA_BINH_CHANH', 'Bình Chánh', 'Xã', 'TP.HCM'),
('XA_HUNG_LONG', 'Hưng Long', 'Xã', 'TP.HCM'),
('XA_BINH_HUNG', 'Bình Hưng', 'Xã', 'TP.HCM'),
('XA_CAN_GIO', 'Cần Giờ', 'Xã', 'TP.HCM'),
('XA_AN_THOI_DONG', 'An Thới Đông', 'Xã', 'TP.HCM'),
('XA_BINH_KHANH', 'Bình Khánh', 'Xã', 'TP.HCM'),
('XA_THANH_AN_CAN_GIO', 'Thạnh An', 'Xã', 'TP.HCM'),
('XA_AN_NHON_TAY', 'An Nhơn Tây', 'Xã', 'TP.HCM'),
('XA_THAI_MY', 'Thái Mỹ', 'Xã', 'TP.HCM'),
('XA_NHUAN_DUC', 'Nhuận Đức', 'Xã', 'TP.HCM'),
('XA_TAN_AN_HOI', 'Tân An Hội', 'Xã', 'TP.HCM'),
('XA_CU_CHI', 'Củ Chi', 'Xã', 'TP.HCM'),
('XA_PHU_HOA_DONG', 'Phú Hòa Đông', 'Xã', 'TP.HCM'),
('XA_BINH_MY', 'Bình Mỹ', 'Xã', 'TP.HCM'),
('XA_HOC_MON', 'Hóc Môn', 'Xã', 'TP.HCM'),
('XA_BA_DIEM', 'Bà Điểm', 'Xã', 'TP.HCM'),
('XA_XUAN_THOI_SON', 'Xuân Thới Sơn', 'Xã', 'TP.HCM'),
('XA_DONG_THANH', 'Đông Thạnh', 'Xã', 'TP.HCM'),
('XA_NHA_BE', 'Nhà Bè', 'Xã', 'TP.HCM'),
('XA_HIEP_PHUOC', 'Hiệp Phước', 'Xã', 'TP.HCM'),
('XA_THUONG_TAN', 'Thường Tân', 'Xã', 'TP.HCM'),
('XA_BAC_TAN_UYEN', 'Bắc Tân Uyên', 'Xã', 'TP.HCM'),
('XA_PHU_GIAO', 'Phú Giáo', 'Xã', 'TP.HCM'),
('XA_PHUOC_HOA', 'Phước Hòa', 'Xã', 'TP.HCM'),
('XA_PHUOC_THANH', 'Phước Thành', 'Xã', 'TP.HCM'),
('XA_AN_LONG', 'An Long', 'Xã', 'TP.HCM'),
('XA_TRU_VAN_THO', 'Trừ Văn Thố', 'Xã', 'TP.HCM'),
('XA_BAU_BANG', 'Bàu Bàng', 'Xã', 'TP.HCM'),
('XA_LONG_HOA', 'Long Hòa', 'Xã', 'TP.HCM'),
('XA_THANH_AN_DAU_TIEN', 'Thanh An', 'Xã', 'TP.HCM'),
('XA_DAU_TIENG', 'Dầu Tiếng', 'Xã', 'TP.HCM'),
('XA_MINH_THANH', 'Minh Thạnh', 'Xã', 'TP.HCM'),
('XA_CHAU_PHA', 'Châu Pha', 'Xã', 'TP.HCM'),
('XA_LONG_HAI', 'Long Hải', 'Xã', 'TP.HCM'),
('XA_LONG_DIEN', 'Long Điền', 'Xã', 'TP.HCM'),
('XA_PHUOC_HAI', 'Phước Hải', 'Xã', 'TP.HCM'),
('XA_DAT_DO', 'Đất Đỏ', 'Xã', 'TP.HCM'),
('XA_NGHIA_THANH', 'Nghĩa Thành', 'Xã', 'TP.HCM'),
('XA_NGAI_GIAO', 'Ngãi Giao', 'Xã', 'TP.HCM'),
('XA_KIM_LONG', 'Kim Long', 'Xã', 'TP.HCM'),
('XA_CHAU_DUC', 'Châu Đức', 'Xã', 'TP.HCM'),
('XA_BINH_GIA', 'Bình Giã', 'Xã', 'TP.HCM'),
('XA_XUAN_SON', 'Xuân Sơn', 'Xã', 'TP.HCM'),
('XA_HO_TRAM', 'Hồ Tràm', 'Xã', 'TP.HCM'),
('XA_XUYEN_MOC', 'Xuyên Mộc', 'Xã', 'TP.HCM'),
('XA_HOA_HOI', 'Hòa Hội', 'Xã', 'TP.HCM'),
('XA_BAU_LAM', 'Bàu Lâm', 'Xã', 'TP.HCM'),
('XA_LONG_SON', 'Long Sơn', 'Xã', 'TP.HCM'),
('XA_BINH_CHAU', 'Bình Châu', 'Xã', 'TP.HCM'),
('XA_HOA_HIEP', 'Hòa Hiệp', 'Xã', 'TP.HCM'),
('DK_CON_DAO', 'Côn Đảo', 'Đặc khu', 'TP.HCM');

SET @has_locality_column = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'TRUONG_THPT' AND COLUMN_NAME = 'maPhuongXa'
);
SET @ddl = IF(@has_locality_column = 0,
    'ALTER TABLE TRUONG_THPT ADD COLUMN maPhuongXa VARCHAR(20) NULL AFTER khaNangTiepNhan',
    'SELECT 1');
PREPARE migration_stmt FROM @ddl;
EXECUTE migration_stmt;
DEALLOCATE PREPARE migration_stmt;

SET @has_locality_fk = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'TRUONG_THPT'
      AND CONSTRAINT_NAME = 'fk_thpt_phuong_xa' AND CONSTRAINT_TYPE = 'FOREIGN KEY'
);
SET @ddl = IF(@has_locality_fk = 0,
    'ALTER TABLE TRUONG_THPT ADD CONSTRAINT fk_thpt_phuong_xa FOREIGN KEY (maPhuongXa) REFERENCES PHUONG_XA(maPhuongXa)',
    'SELECT 1');
PREPARE migration_stmt FROM @ddl;
EXECUTE migration_stmt;
DEALLOCATE PREPARE migration_stmt;

UPDATE TRUONG_THPT SET maPhuongXa = 'PX_TAN_SON_NHAT' WHERE maTruongTHPT = 'THPT01' AND maPhuongXa IS NULL;
UPDATE TRUONG_THPT SET maPhuongXa = 'PX_THANH_MY_TAY' WHERE maTruongTHPT = 'THPT02' AND maPhuongXa IS NULL;
UPDATE TRUONG_THPT SET maPhuongXa = 'PX_DUC_NHUAN' WHERE maTruongTHPT = 'THPT03' AND maPhuongXa IS NULL;

UPDATE TRUONG_THPT SET diaChi = '649 Hoàng Văn Thụ, phường Tân Sơn Nhất, TP.HCM'
WHERE maTruongTHPT = 'THPT01' AND diaChi = '649 Hoàng Văn Thụ, Tân Bình, TP.HCM';
UPDATE TRUONG_THPT SET diaChi = '44 Võ Oanh, phường Thạnh Mỹ Tây, TP.HCM'
WHERE maTruongTHPT = 'THPT02' AND diaChi = '44 Võ Oanh, Bình Thạnh, TP.HCM';
UPDATE TRUONG_THPT SET diaChi = '5 Hoàng Minh Giám, phường Đức Nhuận, TP.HCM'
WHERE maTruongTHPT = 'THPT03' AND diaChi = '5 Hoàng Minh Giám, Phú Nhuận, TP.HCM';

-- Danh mục trường THPT trong phạm vi TP.HCM sau sắp xếp.
-- Sức chứa mẫu 300-500 dùng để thử; chỉ tiêu thực tế cấu hình theo kỳ trong CHI_TIEU_TUYEN_SINH.
INSERT IGNORE INTO TRUONG_THPT (maTruongTHPT, tenTruong, diaChi, khaNangTiepNhan, maPhuongXa) VALUES
('HCM79_008', 'THPT Bùi Thị Xuân', 'Phường Bến Thành, TP.HCM', 0, 'PX_BEN_THANH'),
('HCM79_060', 'THPT Ten Lơ Man', 'Phường Bến Thành, TP.HCM', 0, 'PX_BEN_THANH'),
('HCM79_023', 'THPT Lương Thế Vinh', 'Phường Cầu Ông Lãnh, TP.HCM', 0, 'PX_CAU_ONG_LANH'),
('HCM79_062', 'THPT Thạnh Lộc', 'Phường An Phú Đông, TP.HCM', 0, 'PX_AN_PHU_DONG'),
('HCM79_223', 'THPT Đông Dương', 'Phường An Phú Đông, TP.HCM', 0, 'PX_AN_PHU_DONG'),
('HCM79_238', 'THPT Việt Âu', 'Phường Tân Thới Hiệp, TP.HCM', 0, 'PX_TAN_THOI_HIEP'),
('HCM79_075', 'THPT Võ Trường Toản', 'Phường Tân Thới Hiệp, TP.HCM', 0, 'PX_TAN_THOI_HIEP'),
('HCM79_205', 'THCS và THPT Lạc Hồng', 'Phường Trung Mỹ Tây, TP.HCM', 0, 'PX_TRUNG_MY_TAY'),
('HCM79_072', 'THPT Trường Chinh', 'Phường Đông Hưng Thuận, TP.HCM', 0, 'PX_DONG_HUNG_THUAN'),
('HCM79_193', 'THCS và THPT Bắc Sơn', 'Phường Đông Hưng Thuận, TP.HCM', 0, 'PX_DONG_HUNG_THUAN'),
('HCM79_009', 'THPT Đào Sơn Tây', 'Phường Linh Xuân, TP.HCM', 0, 'PX_LINH_XUAN'),
('HCM79_021', 'THPT Linh Trung', 'Phường Linh Xuân, TP.HCM', 0, 'PX_LINH_XUAN'),
('HCM79_004', 'THPT Bình Chiểu', 'Phường Tam Bình, TP.HCM', 0, 'PX_TAM_BINH'),
('HCM79_056', 'THPT Tam Phú', 'Phường Tam Bình, TP.HCM', 0, 'PX_TAM_BINH'),
('HCM79_015', 'THPT Hiệp Bình', 'Phường Hiệp Bình, TP.HCM', 0, 'PX_HIEP_BINH'),
('HCM79_220', 'THPT An Dương Vương', 'Phường Thủ Đức, TP.HCM', 0, 'PX_THU_DUC'),
('HCM79_039', 'THPT Nguyễn Hữu Huân', 'Phường Thủ Đức, TP.HCM', 0, 'PX_THU_DUC'),
('HCM79_063', 'THPT Thủ Đức', 'Phường Thủ Đức, TP.HCM', 0, 'PX_THU_DUC'),
('HCM79_037', 'THPT Nguyễn Huệ', 'Phường Long Bình, TP.HCM', 0, 'PX_LONG_BINH'),
('HCM79_050', 'THPT Nguyễn Văn Tăng', 'Phường Long Bình, TP.HCM', 0, 'PX_LONG_BINH'),
('HCM79_010', 'THPT Dương Văn Thì', 'Phường Tăng Nhơn Phú, TP.HCM', 0, 'PX_TANG_NHON_PHU'),
('HCM79_054', 'THPT Phước Long', 'Phường Phước Long, TP.HCM', 0, 'PX_PHUOC_LONG'),
('HCM79_227', 'THPT Lý Thái Tổ', 'Phường An Nhơn, TP.HCM', 0, 'PX_AN_NHON'),
('HCM79_065', 'THPT Trần Hưng Đạo', 'Phường An Nhơn, TP.HCM', 0, 'PX_AN_NHON'),
('HCM79_048', 'THPT Nguyễn Trung Trực', 'Phường An Hội Đông, TP.HCM', 0, 'PX_AN_HOI_DONG'),
('HCM79_172', 'THPT Nguyễn Tri Phương', 'Phường An Hội Tây, TP.HCM', 0, 'PX_AN_HOI_TAY'),
('HCM79_187', 'THPT Việt Anh', 'Phường An Hội Tây, TP.HCM', 0, 'PX_AN_HOI_TAY'),
('HCM79_215', 'THCS và THPT Hồng Hà', 'Phường Gò Vấp, TP.HCM', 0, 'PX_GO_VAP'),
('HCM79_013', 'THPT Gò Vấp', 'Phường Hạnh Thông, TP.HCM', 0, 'PX_HANH_THONG'),
('HCM79_236', 'THPT Việt Nhật', 'Phường Hạnh Thông, TP.HCM', 0, 'PX_HANH_THONG'),
('HCM79_034', 'THPT Nguyễn Công Trứ', 'Phường Thông Tây Hội, TP.HCM', 0, 'PX_THONG_TAY_HOI'),
('HCM79_052', 'THPT Phan Đăng Lưu', 'Phường Bình Lợi Trung, TP.HCM', 0, 'PX_BINH_LOI_TRUNG'),
('HCM79_070', 'THPT Trần Văn Giàu', 'Phường Bình Lợi Trung, TP.HCM', 0, 'PX_BINH_LOI_TRUNG'),
('HCM79_061', 'THPT Thanh Đa', 'Phường Bình Thạnh, TP.HCM', 0, 'PX_BINH_THANH'),
('HCM79_016', 'THPT Hoàng Hoa Thám', 'Phường Gia Định, TP.HCM', 0, 'PX_GIA_DINH'),
('HCM79_074', 'THPT Võ Thị Sáu', 'Phường Gia Định, TP.HCM', 0, 'PX_GIA_DINH'),
('HCM79_226', 'THPT Lam Sơn', 'Phường Thạnh Mỹ Tây, TP.HCM', 0, 'PX_THANH_MY_TAY'),
('HCM79_179', 'THPT Thái Bình Dương', 'Phường Tân Sơn Hòa, TP.HCM', 0, 'PX_TAN_SON_HOA'),
('HCM79_043', 'THPT Nguyễn Thái Bình', 'Phường Tân Hòa, TP.HCM', 0, 'PX_TAN_HOA'),
('HCM79_033', 'THPT Nguyễn Chí Thanh', 'Phường Tân Bình, TP.HCM', 0, 'PX_TAN_BINH'),
('HCM79_059', 'THPT Tây Thạnh', 'Phường Tây Thạnh, TP.HCM', 0, 'PX_TAY_THANH'),
('HCM79_233', 'THPT Thủ Khoa Huân', 'Phường Tây Thạnh, TP.HCM', 0, 'PX_TAY_THANH'),
('HCM79_166', 'THPT Lê Thánh Tông', 'Phường Tân Sơn Nhì, TP.HCM', 0, 'PX_TAN_SON_NHI'),
('HCM79_020', 'THPT Lê Trọng Tấn', 'Phường Tân Sơn Nhì, TP.HCM', 0, 'PX_TAN_SON_NHI'),
('HCM79_239', 'THPT Vĩnh Viễn', 'Phường Tân Sơn Nhì, TP.HCM', 0, 'PX_TAN_SON_NHI'),
('HCM79_228', 'THPT Minh Đức', 'Phường Phú Thọ Hòa, TP.HCM', 0, 'PX_PHU_THO_HOA'),
('HCM79_068', 'THPT Trần Phú', 'Phường Phú Thọ Hòa, TP.HCM', 0, 'PX_PHU_THO_HOA'),
('HCM79_181', 'THPT Trí Đức', 'Phường Tân Phú, TP.HCM', 0, 'PX_TAN_PHU'),
('HCM79_164', 'THPT Hòa Bình', 'Phường Tân Phú, TP.HCM', 0, 'PX_TAN_PHU'),
('HCM79_177', 'THPT Tân Phú', 'Phường Tân Phú, TP.HCM', 0, 'PX_TAN_PHU'),
('HCM79_225', 'THPT Hưng Đạo', 'Phường Đức Nhuận, TP.HCM', 0, 'PX_DUC_NHUAN'),
('HCM79_014', 'THPT Hàn Thuyên', 'Phường Phú Nhuận, TP.HCM', 0, 'PX_PHU_NHUAN'),
('HCM79_002', 'THPT chuyên Trần Đại Nghĩa', 'Phường An Khánh, TP.HCM', 0, 'PX_AN_KHANH'),
('HCM79_012', 'THPT Giồng Ông Tố', 'Phường Bình Trưng, TP.HCM', 0, 'PX_BINH_TRUNG'),
('HCM79_064', 'THPT Thủ Thiêm', 'Phường Bình Trưng, TP.HCM', 0, 'PX_BINH_TRUNG'),
('HCM79_018', 'THPT Lê Quý Đôn', 'Phường Xuân Hòa, TP.HCM', 0, 'PX_XUAN_HOA'),
('HCM79_026', 'THPT Marie Curie', 'Phường Xuân Hòa, TP.HCM', 0, 'PX_XUAN_HOA'),
('HCM79_044', 'THPT Nguyễn Thị Diệu', 'Phường Xuân Hòa, TP.HCM', 0, 'PX_XUAN_HOA'),
('HCM79_045', 'THPT Nguyễn Thị Minh Khai', 'Phường Xuân Hòa, TP.HCM', 0, 'PX_XUAN_HOA'),
('HCM79_035', 'THPT Nguyễn Du', 'Phường Hòa Hưng, TP.HCM', 0, 'PX_HOA_HUNG'),
('HCM79_041', 'THPT Nguyễn Khuyến', 'Phường Hòa Hưng, TP.HCM', 0, 'PX_HOA_HUNG'),
('HCM79_082', 'THCS và THPT Diên Hồng', 'Phường Diên Hồng, TP.HCM', 0, 'PX_DIEN_HONG'),
('HCM79_067', 'THPT Trần Khai Nguyên', 'Phường An Đông, TP.HCM', 0, 'PX_AN_DONG'),
('HCM79_017', 'THPT Hùng Vương', 'Phường Chợ Lớn, TP.HCM', 0, 'PX_CHO_LON'),
('HCM79_249', 'THPT Thăng Long', 'Phường Chợ Lớn, TP.HCM', 0, 'PX_CHO_LON'),
('HCM79_025', 'THPT Mạc Đĩnh Chi', 'Phường Phú Lâm, TP.HCM', 0, 'PX_PHU_LAM'),
('HCM79_230', 'THPT Quốc Trí', 'Phường Phú Lâm, TP.HCM', 0, 'PX_PHU_LAM'),
('HCM79_006', 'THPT Bình Phú', 'Phường Bình Phú, TP.HCM', 0, 'PX_BINH_PHU'),
('HCM79_191', 'THCS và THPT Phan Bội Châu', 'Phường Bình Tây, TP.HCM', 0, 'PX_BINH_TAY'),
('HCM79_051', 'THPT Phạm Phú Thứ', 'Phường Bình Tiên, TP.HCM', 0, 'PX_BINH_TIEN'),
('HCM79_024', 'THPT Lương Văn Can', 'Phường Chánh Hưng, TP.HCM', 0, 'PX_CHANH_HUNG'),
('HCM79_049', 'THPT Nguyễn Văn Linh', 'Phường Bình Đông, TP.HCM', 0, 'PX_BINH_DONG'),
('HCM79_055', 'THPT Tạ Quang Bửu', 'Phường Bình Đông, TP.HCM', 0, 'PX_BINH_DONG'),
('HCM79_030', 'THPT Ngô Gia Tự', 'Phường Phú Định, TP.HCM', 0, 'PX_PHU_DINH'),
('HCM79_076', 'THPT Võ Văn Kiệt', 'Phường Phú Định, TP.HCM', 0, 'PX_PHU_DINH'),
('HCM79_419', 'THPT Võ Minh Đức', 'Phường Thủ Dầu Một, TP.HCM', 0, 'PX_THU_DAU_MOT'),
('HCM79_401', 'THPT An Mỹ', 'Phường Bình Dương, TP.HCM', 0, 'PX_BINH_DUONG'),
('HCM79_415', 'THPT Tây Nam', 'Phường Phú An, TP.HCM', 0, 'PX_PHU_AN'),
('HCM79_402', 'THPT Bến Cát', 'Phường Bến Cát, TP.HCM', 0, 'PX_BEN_CAT'),
('HCM79_434', 'THPT Bàu Bàng', 'Xã Bàu Bàng, TP.HCM', 0, 'XA_BAU_BANG'),
('HCM79_440', 'THPT Thanh Tuyền', 'Phường Tây Nam, TP.HCM', 0, 'PX_TAY_NAM'),
('HCM79_439', 'THPT Phước Vĩnh', 'Xã Phú Giáo, TP.HCM', 0, 'XA_PHU_GIAO'),
('HCM79_438', 'THPT Phước Hòa', 'Xã Phước Hòa, TP.HCM', 0, 'XA_PHUOC_HOA'),
('HCM79_407', 'THPT Huỳnh Văn Nghệ', 'Phường Tân Uyên, TP.HCM', 0, 'PX_TAN_UYEN'),
('HCM79_414', 'THPT Tân Phước Khánh', 'Phường Tân Khánh, TP.HCM', 0, 'PX_TAN_KHANH'),
('HCM79_416', 'THPT Thái Hòa', 'Phường Tân Khánh, TP.HCM', 0, 'PX_TAN_KHANH'),
('HCM79_436', 'THPT Lê Lợi', 'Xã Bắc Tân Uyên, TP.HCM', 0, 'XA_BAC_TAN_UYEN'),
('HCM79_441', 'THPT Thường Tân', 'Xã Thường Tân, TP.HCM', 0, 'XA_THUONG_TAN'),
('HCM79_405', 'THPT chuyên Hùng Vương', 'Phường Thủ Dầu Một, TP.HCM', 0, 'PX_THU_DAU_MOT'),
('HCM79_701', 'THPT chuyên Lê Quý Đôn', 'Phường Phước Thắng, TP.HCM', 0, 'PX_PHUOC_THANG'),
('HCM79_702', 'THPT Bà Rịa', 'Phường Bà Rịa, TP.HCM', 0, 'PX_BA_RIA'),
('HCM79_703', 'THPT Châu Thành', 'Phường Bà Rịa, TP.HCM', 0, 'PX_BA_RIA'),
('HCM79_709', 'THPT Phú Mỹ', 'Phường Phú Mỹ, TP.HCM', 0, 'PX_PHU_MY'),
('HCM79_710', 'THPT Trần Hưng Đạo - Bà Rịa - Vũng Tàu', 'Phường Tân Hải, TP.HCM', 0, 'PX_TAN_HAI'),
('HCM79_705', 'THPT Hắc Dịch', 'Phường Tân Thành, TP.HCM', 0, 'PX_TAN_THANH'),
('HCM79_740', 'THPT Phước Bửu', 'Xã Hồ Tràm, TP.HCM', 0, 'XA_HO_TRAM'),
('HCM79_745', 'THPT Xuyên Mộc', 'Xã Hồ Tràm, TP.HCM', 0, 'XA_HO_TRAM'),
('HCM79_730', 'THPT Bưng Riềng', 'Xã Xuyên Mộc, TP.HCM', 0, 'XA_XUYEN_MOC'),
('HCM79_732', 'THPT Hòa Bình', 'Xã Hòa Hội, TP.HCM', 0, 'XA_HOA_HOI'),
('HCM79_733', 'THPT Hòa Hội', 'Xã Hòa Hội, TP.HCM', 0, 'XA_HOA_HOI'),
('HCM79_734', 'THPT Long Hải - Phước Tỉnh', 'Xã Long Hải, TP.HCM', 0, 'XA_LONG_HAI'),
('HCM79_735', 'THPT Minh Đạm', 'Xã Long Hải, TP.HCM', 0, 'XA_LONG_HAI'),
('HCM79_731', 'THPT Dương Bạch Mai', 'Xã Phước Hải, TP.HCM', 0, 'XA_PHUOC_HAI'),
('HCM79_707', 'THPT Nguyễn Huệ - Bà Rịa - Vũng Tàu', 'Phường Rạch Dừa, TP.HCM', 0, 'PX_RACH_DUA'),
('HCM79_760', 'THPT Võ Thị Sáu - Côn Đảo', 'Đặc khu Côn Đảo, TP.HCM', 0, 'DK_CON_DAO'),
('HCM79_073', 'THPT Vĩnh Lộc', 'Phường Bình Tân, TP.HCM', 0, 'PX_BINH_TAN'),
('HCM79_X_BINH_CHANH', 'THPT Bình Chánh', 'Xã Bình Chánh, TP.HCM', 0, 'XA_BINH_CHANH'),
('HCM79_X_DA_PHUOC', 'THPT Đa Phước', 'Xã Bình Chánh, TP.HCM', 0, 'XA_BINH_CHANH'),
('HCM79_X_LE_MINH_XUAN', 'THPT Lê Minh Xuân', 'Xã Tân Nhựt, TP.HCM', 0, 'XA_TAN_NHUT'),
('HCM79_X_TAN_TUC', 'THPT Tân Túc', 'Xã Tân Nhựt, TP.HCM', 0, 'XA_TAN_NHUT'),
('HCM79_X_PHONG_PHU', 'THPT Phong Phú', 'Xã Bình Hưng, TP.HCM', 0, 'XA_BINH_HUNG'),
('HCM79_X_CAN_THANH', 'THPT Cần Thạnh', 'Xã Cần Giờ, TP.HCM', 0, 'XA_CAN_GIO'),
('HCM79_X_AN_NGHIA', 'THPT An Nghĩa', 'Xã An Thới Đông, TP.HCM', 0, 'XA_AN_THOI_DONG'),
('HCM79_X_THANH_AN', 'THCS và THPT Thạnh An', 'Xã Thạnh An, TP.HCM', 0, 'XA_THANH_AN_CAN_GIO'),
('HCM79_X_LONG_THOI', 'THPT Long Thới', 'Xã Hiệp Phước, TP.HCM', 0, 'XA_HIEP_PHUOC'),
('HCM79_X_PHUOC_KIEN', 'THPT Phước Kiển', 'Xã Nhà Bè, TP.HCM', 0, 'XA_NHA_BE'),
('HCM79_X_DUONG_VAN_DUONG', 'THPT Dương Văn Dương', 'Xã Nhà Bè, TP.HCM', 0, 'XA_NHA_BE'),
('HCM79_X_TRUNG_PHU', 'THPT Trung Phú', 'Xã Củ Chi, TP.HCM', 0, 'XA_CU_CHI'),
('HCM79_X_CU_CHI', 'THPT Củ Chi', 'Xã Củ Chi, TP.HCM', 0, 'XA_CU_CHI'),
('HCM79_X_AN_NHON_TAY', 'THPT An Nhơn Tây', 'Xã An Nhơn Tây, TP.HCM', 0, 'XA_AN_NHON_TAY'),
('HCM79_X_QUANG_TRUNG', 'THPT Quang Trung', 'Xã Củ Chi, TP.HCM', 0, 'XA_CU_CHI'),
('HCM79_X_TAN_THONG_HOI', 'THPT Tân Thông Hội', 'Xã Tân An Hội, TP.HCM', 0, 'XA_TAN_AN_HOI'),
('HCM79_X_TRUNG_LAP', 'THPT Trung Lập', 'Xã An Nhơn Tây, TP.HCM', 0, 'XA_AN_NHON_TAY'),
('HCM79_X_NGUYEN_HUU_T', 'THPT Nguyễn Hữu Tiến', 'Xã Bà Điểm, TP.HCM', 0, 'XA_BA_DIEM'),
('HCM79_X_PHAM_VAN_SANG', 'THPT Phạm Văn Sáng', 'Xã Xuân Thới Sơn, TP.HCM', 0, 'XA_XUAN_THOI_SON'),
('HCM79_X_HO_THI_BI', 'THPT Hồ Thị Bi', 'Xã Hóc Môn, TP.HCM', 0, 'XA_HOC_MON'),
('HCM79_X_NGUYEN_HUU_CAU', 'THPT Nguyễn Hữu Cầu', 'Xã Hóc Môn, TP.HCM', 0, 'XA_HOC_MON'),
('HCM79_X_BA_DIEM', 'THPT Bà Điểm', 'Xã Bà Điểm, TP.HCM', 0, 'XA_BA_DIEM'),
('HCM79_X_NGUYEN_VAN_CU', 'THPT Nguyễn Văn Cừ', 'Xã Hóc Môn, TP.HCM', 0, 'XA_HOC_MON'),
('HCM79_X_NGUYEN_DINH_CHIEU_BD', 'THPT Nguyễn Đình Chiểu', 'Phường Phú Lợi, TP.HCM', 0, 'PX_PHU_LOI'),
('HCM79_X_NGUYEN_TRAI_BD', 'THPT Nguyễn Trãi - Bình Dương', 'Phường Bình Dương, TP.HCM', 0, 'PX_BINH_DUONG'),
('HCM79_X_TRAN_VAN_ON', 'THPT Trần Văn Ơn', 'Phường Thuận An, TP.HCM', 0, 'PX_THUAN_AN'),
('HCM79_X_TRINH_HOAI_DUC', 'THPT Trịnh Hoài Đức', 'Phường Thuận An, TP.HCM', 0, 'PX_THUAN_AN'),
('HCM79_X_NGUYEN_KHUYEN_BD', 'THPT Nguyễn Khuyến - Bình Dương', 'Phường Bình Dương, TP.HCM', 0, 'PX_BINH_DUONG'),
('HCM79_X_BINH_AN', 'THPT Bình An', 'Phường Đông Hòa, TP.HCM', 0, 'PX_DONG_HOA'),
('HCM79_X_DI_AN', 'THPT Dĩ An', 'Phường Dĩ An, TP.HCM', 0, 'PX_DI_AN'),
('HCM79_X_NGUYEN_AN_NINH_BD', 'THPT Nguyễn An Ninh - Bình Dương', 'Phường Dĩ An, TP.HCM', 0, 'PX_DI_AN'),
('HCM79_X_NGUYEN_THI_MINH_KHAI_BD', 'THPT Nguyễn Thị Minh Khai - Bình Dương', 'Phường Bình Dương, TP.HCM', 0, 'PX_BINH_DUONG'),
('HCM79_X_LE_QUY_DON_BR', 'THPT chuyên Lê Quý Đôn', 'Phường Phước Thắng, TP.HCM', 0, 'PX_PHUOC_THANG'),
('HCM79_X_NGUYEN_VAN_CU_BR', 'THPT Nguyễn Văn Cừ - Bà Rịa - Vũng Tàu', 'Xã Xuân Sơn, TP.HCM', 0, 'XA_XUAN_SON'),
('HCM79_X_NGUYEN_DU_BR', 'THPT Nguyễn Du - Bà Rịa - Vũng Tàu', 'Xã Ngãi Giao, TP.HCM', 0, 'XA_NGAI_GIAO'),
('HCM79_X_NGUYEN_TRAI_BR', 'THPT Nguyễn Trãi - Bà Rịa - Vũng Tàu', 'Xã Ngãi Giao, TP.HCM', 0, 'XA_NGAI_GIAO'),
('HCM79_X_TRAN_PHU_BR', 'THPT Trần Phú - Bà Rịa - Vũng Tàu', 'Xã Kim Long, TP.HCM', 0, 'XA_KIM_LONG'),
('HCM79_X_NGO_QUYEN_BR', 'THPT Ngô Quyền - Bà Rịa - Vũng Tàu', 'Xã Nghĩa Thành, TP.HCM', 0, 'XA_NGHIA_THANH'),
('HCM79_X_NGUYEN_BINH_KHIEM', 'THPT Nguyễn Bỉnh Khiêm', 'Phường Tam Long, TP.HCM', 0, 'PX_TAM_LONG'),
('HCM79_X_HOA_HOI', 'THPT Hòa Hội', 'Xã Hòa Hội, TP.HCM', 0, 'XA_HOA_HOI'),
('HCM79_036', 'THPT Nguyễn Hiền', 'Phường Bình Thới, TP.HCM', 0, 'PX_BINH_THOI'),
('HCM79_235', 'THPT Trần Quốc Tuấn', 'Phường Bình Thới, TP.HCM', 0, 'PX_BINH_THOI'),
('HCM79_237', 'THPT Việt Mỹ Anh', 'Phường Bình Thới, TP.HCM', 0, 'PX_BINH_THOI'),
('HCM79_027', 'THPT Nam Kỳ Khởi Nghĩa', 'Phường Minh Phụng, TP.HCM', 0, 'PX_MINH_PHUNG'),
('HCM79_040', 'THPT Nguyễn Hữu Thọ', 'Phường Xóm Chiếu, TP.HCM', 0, 'PX_XOM_CHIEU'),
('HCM79_047', 'THPT Nguyễn Trãi', 'Phường Xóm Chiếu, TP.HCM', 0, 'PX_XOM_CHIEU'),
('HCM79_001', 'THPT chuyên Lê Hồng Phong', 'Phường Chợ Quán, TP.HCM', 0, 'PX_CHO_QUAN');


INSERT IGNORE INTO TRUONG_THPT (maTruongTHPT, tenTruong, diaChi, khaNangTiepNhan, maPhuongXa) VALUES
('THPT01', 'THPT Nguyễn Thượng Hiền', '649 Hoàng Văn Thụ, phường Tân Sơn Nhất, TP.HCM', 0, 'PX_TAN_SON_NHAT'),
('THPT02', 'THPT Gia Định', '44 Võ Oanh, phường Thạnh Mỹ Tây, TP.HCM', 0, 'PX_THANH_MY_TAY'),
('THPT03', 'THPT Phú Nhuận', '5 Hoàng Minh Giám, phường Đức Nhuận, TP.HCM', 0, 'PX_DUC_NHUAN');
UPDATE TRUONG_THPT SET khaNangTiepNhan=0;


-- ===== production_2026_approved_quotas.sql =====

-- Approved 2026-2027 quotas and intake capacity for schools present in this DB.
-- Source: HCMC Department of Education and Training Decisions 1269/QD-SGDDT
-- (public schools, 2026-04-29) and 1883/QD-SGDDT (private schools, 2026-06-11).
-- Only schools that can be matched to a published quota are included. No result
-- records are fabricated; this script configures approved capacity/quota only.
-- Safe to re-run: deterministic IDs and ON DUPLICATE KEY UPDATE are used.

SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
START TRANSACTION;

-- The extra X_LE_QUY_DON_B catalog row is a duplicate alias of HCM79_701.
-- Keep the 2026 quota only on the official catalog record to avoid double-counting.
DELETE FROM chi_tieu_tuyen_sinh
WHERE maKeHoach='KH2026' AND maTruongTHPT='HCM79_X_LE_QUY_DON_B';
UPDATE truong_thpt SET khaNangTiepNhan=0
WHERE maTruongTHPT='HCM79_X_LE_QUY_DON_B';

CREATE TEMPORARY TABLE tmp_quota_2026 (
    maTruongTHPT VARCHAR(20) NOT NULL PRIMARY KEY,
    thuong INT NOT NULL DEFAULT 0,
    tichHop INT NOT NULL DEFAULT 0,
    chuyen INT NOT NULL DEFAULT 0
) ENGINE=MEMORY DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO tmp_quota_2026 (maTruongTHPT, thuong, tichHop, chuyen) VALUES
('HCM79_001',0,0,805),('HCM79_002',0,0,525),
('HCM79_004',900,0,0),('HCM79_006',720,0,0),('HCM79_008',630,70,0),
('HCM79_009',855,0,0),('HCM79_010',765,0,0),('HCM79_012',675,0,0),
('HCM79_013',675,0,0),('HCM79_014',765,0,0),('HCM79_015',675,0,0),
('HCM79_016',855,0,0),('HCM79_017',1035,0,0),('HCM79_018',560,0,0),
('HCM79_020',675,0,0),('HCM79_021',990,0,0),('HCM79_023',225,105,0),
('HCM79_024',675,0,0),('HCM79_025',990,70,0),('HCM79_026',1000,0,0),
('HCM79_027',765,0,0),('HCM79_030',765,0,0),('HCM79_033',810,0,0),
('HCM79_034',855,0,0),('HCM79_035',595,0,0),('HCM79_036',595,0,0),
('HCM79_037',675,0,0),('HCM79_039',765,70,0),('HCM79_040',765,0,0),
('HCM79_041',855,0,0),('HCM79_043',720,0,0),('HCM79_044',765,0,0),
('HCM79_045',810,35,0),('HCM79_047',675,0,0),('HCM79_048',900,0,0),
('HCM79_049',675,0,0),('HCM79_050',1125,0,0),('HCM79_051',675,0,0),
('HCM79_052',810,0,0),('HCM79_054',675,0,0),('HCM79_055',720,0,0),
('HCM79_056',765,0,0),('HCM79_059',1035,0,0),('HCM79_060',585,0,0),
('HCM79_061',720,0,0),('HCM79_062',810,0,0),('HCM79_063',900,0,0),
('HCM79_064',810,0,0),('HCM79_065',990,0,0),('HCM79_067',720,0,0),
('HCM79_068',945,0,0),('HCM79_070',900,0,0),('HCM79_072',900,0,0),
('HCM79_073',720,0,0),('HCM79_074',855,0,0),('HCM79_075',765,0,0),
('HCM79_076',720,0,0),('HCM79_082',450,0,0),
-- Private campuses with a published 2026-2027 quota (Decision 1883/QD-SGDDT).
('HCM79_164',80,0,0),('HCM79_166',810,0,0),('HCM79_177',315,0,0),
('HCM79_179',16,0,0),('HCM79_181',468,0,0),('HCM79_187',150,0,0),
('HCM79_191',105,0,0),('HCM79_193',80,0,0),('HCM79_205',270,0,0),
('HCM79_215',700,0,0),('HCM79_220',252,0,0),('HCM79_223',180,0,0),
('HCM79_225',115,0,0),('HCM79_228',350,0,0),('HCM79_230',218,0,0),
('HCM79_233',180,0,0),('HCM79_236',200,0,0),('HCM79_237',100,0,0),
('HCM79_238',450,0,0),('HCM79_239',284,0,0),('HCM79_249',150,0,0),
-- Public schools in the former Binh Duong and Ba Ria - Vung Tau areas.
('HCM79_401',810,0,0),('HCM79_402',810,0,0),('HCM79_405',0,0,455),
('HCM79_407',675,0,0),('HCM79_414',495,0,0),('HCM79_415',675,0,0),
('HCM79_416',765,0,0),('HCM79_419',810,0,0),('HCM79_434',585,0,0),
('HCM79_436',315,0,0),('HCM79_438',270,0,0),('HCM79_439',630,0,0),
('HCM79_440',225,0,0),('HCM79_441',240,0,0),('HCM79_701',0,0,525),
('HCM79_702',540,0,0),('HCM79_703',540,0,0),('HCM79_705',630,0,0),
('HCM79_707',900,0,0),('HCM79_709',900,0,0),('HCM79_710',585,0,0),
('HCM79_730',450,0,0),('HCM79_731',450,0,0),('HCM79_732',450,0,0),
('HCM79_733',405,0,0),('HCM79_734',495,0,0),('HCM79_735',495,0,0),
('HCM79_740',450,0,0),('HCM79_745',450,0,0),('HCM79_760',185,0,0),
-- Additional listed public campuses in the post-merger school catalog.
('HCM79_X_AN_NGHIA',360,0,0),('HCM79_X_AN_NHON_TAY',810,0,0),
('HCM79_X_BA_DIEM',810,0,0),('HCM79_X_BINH_AN',470,0,0),
('HCM79_X_BINH_CHANH',900,0,0),('HCM79_X_CAN_THANH',320,0,0),
('HCM79_X_CU_CHI',810,0,0),('HCM79_X_DA_PHUOC',720,0,0),
('HCM79_X_DI_AN',540,0,0),('HCM79_X_DUONG_VAN_DU',765,0,0),
('HCM79_X_HO_THI_BI',855,0,0),('HCM79_X_LE_MINH_XUAN',900,0,0),
('HCM79_X_LONG_THOI',450,0,0),
('HCM79_X_NGO_QUYEN_BR',405,0,0),('HCM79_X_NGUYEN_AN_NI',540,0,0),
('HCM79_X_NGUYEN_BINH_',585,0,0),('HCM79_X_NGUYEN_DINH_',585,0,0),
('HCM79_X_NGUYEN_DU_BR',405,0,0),('HCM79_X_NGUYEN_HUU_C',765,0,0),
('HCM79_X_NGUYEN_HUU_T',675,0,0),('HCM79_X_NGUYEN_KHUYE',960,0,0),
('HCM79_X_NGUYEN_THI_M',855,0,0),('HCM79_X_NGUYEN_TRAI_',630,0,0),
('HCM79_X_NGUYEN_VAN_C',675,0,0),('HCM79_X_PHAM_VAN_SAN',810,0,0),
('HCM79_X_PHONG_PHU',855,0,0),('HCM79_X_PHUOC_KIEN',855,0,0),
('HCM79_X_QUANG_TRUNG',810,0,0),('HCM79_X_TAN_THONG_HO',720,0,0),
('HCM79_X_TAN_TUC',855,0,0),('HCM79_X_THANH_AN',60,0,0),
('HCM79_X_TRAN_PHU_BR',450,0,0),('HCM79_X_TRAN_VAN_ON',540,0,0),
('HCM79_X_TRINH_HOAI_D',765,0,0),('HCM79_X_TRUNG_LAP',585,0,0),
('HCM79_X_TRUNG_PHU',765,0,0),
-- Three single-row seed records with official matching names.
('THPT01',675,105,0),('THPT02',855,105,0),('THPT03',855,70,0);

UPDATE truong_thpt t
JOIN tmp_quota_2026 q ON q.maTruongTHPT = t.maTruongTHPT
SET t.khaNangTiepNhan = q.thuong + q.tichHop + q.chuyen;

INSERT INTO chi_tieu_tuyen_sinh
    (maChiTieu, maTruongTHPT, maKeHoach, maHeXetTuyen, soLuongChiTieu, trangThaiPheDuyet)
SELECT CONCAT('CT26_', LEFT(MD5(q.maTruongTHPT), 14)), q.maTruongTHPT, 'KH2026', 'HE_THUONG', q.thuong, 'Đã phê duyệt'
FROM tmp_quota_2026 q WHERE q.thuong > 0
UNION ALL
SELECT CONCAT('CT26_', LEFT(MD5(q.maTruongTHPT), 12), 'IH'), q.maTruongTHPT, 'KH2026', 'HE_TICHHOP', q.tichHop, 'Đã phê duyệt'
FROM tmp_quota_2026 q WHERE q.tichHop > 0
UNION ALL
SELECT CONCAT('CT26_', LEFT(MD5(q.maTruongTHPT), 12), 'CH'), q.maTruongTHPT, 'KH2026', 'HE_CHUYEN', q.chuyen, 'Đã phê duyệt'
FROM tmp_quota_2026 q WHERE q.chuyen > 0
ON DUPLICATE KEY UPDATE
    maTruongTHPT = VALUES(maTruongTHPT),
    maKeHoach = VALUES(maKeHoach),
    maHeXetTuyen = VALUES(maHeXetTuyen),
    soLuongChiTieu = VALUES(soLuongChiTieu),
    trangThaiPheDuyet = VALUES(trangThaiPheDuyet);

DROP TEMPORARY TABLE tmp_quota_2026;
COMMIT;

-- Validation: every configured school's approved quota total equals its capacity.
SELECT COUNT(*) AS soTruongDaNap, SUM(x.khaNangTiepNhan) AS tongKhaNangTiepNhan
FROM (
    SELECT t.maTruongTHPT, t.khaNangTiepNhan
    FROM truong_thpt t
    JOIN chi_tieu_tuyen_sinh c ON c.maTruongTHPT=t.maTruongTHPT
    WHERE c.maKeHoach='KH2026' AND c.trangThaiPheDuyet='Đã phê duyệt'
    GROUP BY t.maTruongTHPT, t.khaNangTiepNhan
) x;

-- ============================================================================
-- DU LIEU DEMO KIEM THU CAC MODULE 1-5 (TUY CHON, DA GOM DE IMPORT MOT LAN)
-- ============================================================================
-- Du lieu demo tuy chon cho kiem thu; chay sau schema va production_data.sql.

-- ===== demo_full.sql =====

-- DATABASE CHUAN DUNG CHUNG CHO MODULE 1-5 - tuyen_sinh_10
-- Import duy nhat file nay tren phpMyAdmin de tao database va du lieu kiem thu.
-- Tat ca module ket noi MySQL qua includes/config.php.


-- ============================================================================
-- HỆ THỐNG QUẢN LÝ TUYỂN SINH LỚP 10 - CSDL CHUẨN THEO ĐẶC TẢ MỤC 6
-- Tương thích MySQL 8.0+ / MariaDB 10.4+ (XAMPP)
-- ============================================================================
CREATE DATABASE IF NOT EXISTS tuyen_sinh_10 CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE tuyen_sinh_10;

SET FOREIGN_KEY_CHECKS = 0;

-- 1.1 - 1.5: PHÂN QUYỀN & NGƯỜI DÙNG
CREATE TABLE IF NOT EXISTS VAI_TRO (
    maVaiTro VARCHAR(20) PRIMARY KEY,
    tenVaiTro VARCHAR(100) NOT NULL UNIQUE,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS QUYEN (
    maQuyen VARCHAR(20) PRIMARY KEY,
    tenQuyen VARCHAR(100) NOT NULL UNIQUE,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS VAI_TRO_QUYEN (
    maVaiTro VARCHAR(20) NOT NULL,
    maQuyen VARCHAR(20) NOT NULL,
    PRIMARY KEY (maVaiTro, maQuyen),
    CONSTRAINT fk_vtq_vaitro FOREIGN KEY (maVaiTro) REFERENCES VAI_TRO(maVaiTro),
    CONSTRAINT fk_vtq_quyen FOREIGN KEY (maQuyen) REFERENCES QUYEN(maQuyen)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS NGUOI_DUNG (
    maNguoiDung VARCHAR(20) PRIMARY KEY,
    tenDangNhap VARCHAR(100) NOT NULL UNIQUE,
    matKhauHash VARCHAR(255) NOT NULL,
    hoTen VARCHAR(100) NOT NULL,
    trangThaiTaiKhoan VARCHAR(30) NOT NULL DEFAULT 'Hoạt động',
    soLanDangNhapSai INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_nd_solansai CHECK (soLanDangNhapSai >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS NGUOI_DUNG_VAI_TRO (
    maNguoiDung VARCHAR(20) NOT NULL,
    maVaiTro VARCHAR(20) NOT NULL,
    PRIMARY KEY (maNguoiDung, maVaiTro),
    CONSTRAINT fk_ndvt_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_ndvt_vt FOREIGN KEY (maVaiTro) REFERENCES VAI_TRO(maVaiTro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Địa bàn hành chính hiện hành dùng chung cho danh mục trường toàn TP.HCM.
CREATE TABLE IF NOT EXISTS PHUONG_XA (
    maPhuongXa VARCHAR(20) PRIMARY KEY,
    tenPhuongXa VARCHAR(120) NOT NULL,
    loaiDonVi ENUM('Phường', 'Xã', 'Đặc khu') NOT NULL,
    khuVuc VARCHAR(80) NOT NULL DEFAULT 'TP.HCM',
    UNIQUE KEY uq_phuong_xa_ten (tenPhuongXa, khuVuc)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 1.6 - 1.7: TRƯỜNG THCS & THPT
CREATE TABLE IF NOT EXISTS TRUONG_THCS (
    maTruongTHCS VARCHAR(20) PRIMARY KEY,
    tenTruong VARCHAR(150) NOT NULL,
    diaChi VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS TRUONG_THPT (
    maTruongTHPT VARCHAR(20) PRIMARY KEY,
    tenTruong VARCHAR(150) NOT NULL,
    diaChi VARCHAR(255) NOT NULL,
    khaNangTiepNhan INT NOT NULL,
    maPhuongXa VARCHAR(20) NULL,
    CONSTRAINT fk_thpt_phuong_xa FOREIGN KEY (maPhuongXa) REFERENCES PHUONG_XA(maPhuongXa),
    CONSTRAINT chk_thpt_khanang CHECK (khaNangTiepNhan >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Gán cán bộ tuyển sinh vào trường THPT phụ trách để giới hạn dữ liệu theo đơn vị.
CREATE TABLE IF NOT EXISTS NGUOI_DUNG_TRUONG_THPT (
    maNguoiDung VARCHAR(20) PRIMARY KEY,
    maTruongTHPT VARCHAR(20) NOT NULL,
    CONSTRAINT fk_ndtt_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_ndtt_thpt FOREIGN KEY (maTruongTHPT) REFERENCES TRUONG_THPT(maTruongTHPT)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 1.17: KỲ THI
CREATE TABLE IF NOT EXISTS KY_THI (
    maKyThi VARCHAR(20) PRIMARY KEY,
    tenKyThi VARCHAR(150) NOT NULL,
    ngayBatDau DATE NOT NULL,
    ngayKetThuc DATE NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT chk_kt_ngay CHECK (ngayKetThuc >= ngayBatDau)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 1.8 - 1.12: THÍ SINH, HỒ SƠ, KẾT QUẢ HỌC TẬP, ƯU TIÊN
CREATE TABLE IF NOT EXISTS THI_SINH (
    maThiSinh VARCHAR(20) PRIMARY KEY,
    cccdMaDinhDanh VARCHAR(20) NOT NULL UNIQUE,
    hoTen VARCHAR(100) NOT NULL,
    ngaySinh DATE NOT NULL,
    gioiTinh VARCHAR(20) NOT NULL,
    diaChi VARCHAR(255) NULL,
    maTruongTHCS VARCHAR(20) COLLATE utf8mb4_general_ci NOT NULL,
    maNguoiDung VARCHAR(20) NOT NULL UNIQUE,
    CONSTRAINT fk_ts_thcs FOREIGN KEY (maTruongTHCS) REFERENCES TRUONG_THCS(maTruongTHCS),
    CONSTRAINT fk_ts_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS HO_SO_DU_THI (
    maHoSo VARCHAR(20) PRIMARY KEY,
    maThiSinh VARCHAR(20) NOT NULL,
    maKyThi VARCHAR(20) NOT NULL,
    ngayLap DATE NOT NULL DEFAULT (CURRENT_DATE),
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Chờ duyệt',
    ngayDuyet DATE NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT uq_hs_ts_kt UNIQUE (maThiSinh, maKyThi),
    CONSTRAINT fk_hs_ts FOREIGN KEY (maThiSinh) REFERENCES THI_SINH(maThiSinh),
    CONSTRAINT fk_hs_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS KET_QUA_HOC_TAP (
    maKetQuaHocTap VARCHAR(20) PRIMARY KEY,
    maThiSinh VARCHAR(20) NOT NULL,
    namHoc VARCHAR(9) NOT NULL,
    diemHocTap DECIMAL(5,2) NULL,
    xepLoai VARCHAR(30) NULL,
    CONSTRAINT fk_kqht_ts FOREIGN KEY (maThiSinh) REFERENCES THI_SINH(maThiSinh)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS DOI_TUONG_UU_TIEN (
    maDoiTuong VARCHAR(20) PRIMARY KEY,
    tenDoiTuong VARCHAR(150) NOT NULL,
    mucUuTien DECIMAL(4,2) NOT NULL DEFAULT 0,
    CONSTRAINT chk_dtut_muc CHECK (mucUuTien >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS THI_SINH_UU_TIEN (
    maThiSinh VARCHAR(20) NOT NULL,
    maDoiTuong VARCHAR(20) NOT NULL,
    PRIMARY KEY (maThiSinh, maDoiTuong),
    CONSTRAINT fk_tsut_ts FOREIGN KEY (maThiSinh) REFERENCES THI_SINH(maThiSinh),
    CONSTRAINT fk_tsut_dt FOREIGN KEY (maDoiTuong) REFERENCES DOI_TUONG_UU_TIEN(maDoiTuong)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 1.13 - 1.16: HỆ XÉT TUYỂN, KẾ HOẠCH, CHỈ TIÊU, NGUYỆN VỌNG
CREATE TABLE IF NOT EXISTS HE_XET_TUYEN (
    maHeXetTuyen VARCHAR(20) PRIMARY KEY,
    tenHeXetTuyen VARCHAR(100) NOT NULL,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS KE_HOACH_TUYEN_SINH (
    maKeHoach VARCHAR(20) PRIMARY KEY,
    namTuyenSinh INT NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Dự kiến'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS CHI_TIEU_TUYEN_SINH (
    maChiTieu VARCHAR(20) PRIMARY KEY,
    maTruongTHPT VARCHAR(20) NOT NULL,
    maKeHoach VARCHAR(20) NOT NULL,
    maHeXetTuyen VARCHAR(20) NOT NULL,
    soLuongChiTieu INT NOT NULL,
    trangThaiPheDuyet VARCHAR(30) NOT NULL DEFAULT 'Dự kiến',
    CONSTRAINT chk_ctts_sl CHECK (soLuongChiTieu >= 0),
    CONSTRAINT fk_ctts_thpt FOREIGN KEY (maTruongTHPT) REFERENCES TRUONG_THPT(maTruongTHPT),
    CONSTRAINT fk_ctts_kh FOREIGN KEY (maKeHoach) REFERENCES KE_HOACH_TUYEN_SINH(maKeHoach),
    CONSTRAINT fk_ctts_he FOREIGN KEY (maHeXetTuyen) REFERENCES HE_XET_TUYEN(maHeXetTuyen)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS NGUYEN_VONG (
    maNguyenVong VARCHAR(20) PRIMARY KEY,
    maHoSo VARCHAR(20) NOT NULL,
    maTruongTHPT VARCHAR(20) NOT NULL,
    maHeXetTuyen VARCHAR(20) NOT NULL,
    thuTuUuTien INT NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Chưa xác nhận',
    thoiGianXacNhan DATETIME NULL,
    thoiGianCapNhat DATETIME NULL,
    CONSTRAINT chk_nv_thutu CHECK (thuTuUuTien BETWEEN 1 AND 3),
    CONSTRAINT fk_nv_hs FOREIGN KEY (maHoSo) REFERENCES HO_SO_DU_THI(maHoSo),
    CONSTRAINT fk_nv_thpt FOREIGN KEY (maTruongTHPT) REFERENCES TRUONG_THPT(maTruongTHPT),
    CONSTRAINT fk_nv_he FOREIGN KEY (maHeXetTuyen) REFERENCES HE_XET_TUYEN(maHeXetTuyen)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 1.18 - 1.31: ĐỊA ĐIỂM, PHÒNG THI, PHÂN BỔ, BÀI THI, ĐIỂM THI & PHÚC KHẢO
CREATE TABLE IF NOT EXISTS DIA_DIEM_THI (
    maDiaDiem VARCHAR(20) PRIMARY KEY,
    tenDiaDiem VARCHAR(150) NOT NULL,
    diaChi VARCHAR(255) NOT NULL,
    soPhongThi INT NOT NULL,
    sucChua INT NOT NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT chk_ddt_phong CHECK (soPhongThi >= 0),
    CONSTRAINT chk_ddt_succhua CHECK (sucChua >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS PHONG_THI (
    maPhong VARCHAR(20) PRIMARY KEY,
    maDiaDiem VARCHAR(20) NOT NULL,
    tenPhong VARCHAR(50) NOT NULL,
    sucChua INT NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT chk_pt_succhua CHECK (sucChua BETWEEN 1 AND 24),
    CONSTRAINT fk_pt_ddt FOREIGN KEY (maDiaDiem) REFERENCES DIA_DIEM_THI(maDiaDiem)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS MON_THI (
    maMon VARCHAR(20) PRIMARY KEY,
    tenMon VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS PHAN_BO_THI_SINH (
    maPhanBo VARCHAR(20) PRIMARY KEY,
    maHoSo VARCHAR(20) NOT NULL UNIQUE,
    maPhong VARCHAR(20) NOT NULL,
    soBaoDanh VARCHAR(20) NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT fk_pbts_hs FOREIGN KEY (maHoSo) REFERENCES HO_SO_DU_THI(maHoSo),
    CONSTRAINT fk_pbts_pt FOREIGN KEY (maPhong) REFERENCES PHONG_THI(maPhong)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS TUI_BAI_THI (
    maTuiBaiThi VARCHAR(20) PRIMARY KEY,
    maKyThi VARCHAR(20) NULL,
    maMon VARCHAR(20) NOT NULL,
    maPhong VARCHAR(20) NOT NULL,
    maBi VARCHAR(30) NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT fk_tbt_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi),
    CONSTRAINT fk_tbt_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon),
    CONSTRAINT fk_tbt_pt FOREIGN KEY (maPhong) REFERENCES PHONG_THI(maPhong)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS BAI_THI (
    maBaiThi VARCHAR(20) PRIMARY KEY,
    maPhanBo VARCHAR(20) NOT NULL,
    maMon VARCHAR(20) NOT NULL,
    maTuiBaiThi VARCHAR(20) NOT NULL,
    maPhach VARCHAR(30) NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT fk_bt_pb FOREIGN KEY (maPhanBo) REFERENCES PHAN_BO_THI_SINH(maPhanBo),
    CONSTRAINT fk_bt_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon),
    CONSTRAINT fk_bt_tbt FOREIGN KEY (maTuiBaiThi) REFERENCES TUI_BAI_THI(maTuiBaiThi)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS DIEM_THI (
    maDiemThi VARCHAR(20) PRIMARY KEY,
    maBaiThi VARCHAR(20) NOT NULL UNIQUE,
    diem DECIMAL(4,2) NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Chưa chốt',
    nguoiCapNhat VARCHAR(20) NOT NULL,
    thoiGianCapNhat DATETIME NOT NULL,
    thoiGianChot DATETIME NULL,
    CONSTRAINT chk_dt_diem CHECK (diem BETWEEN 0 AND 10),
    CONSTRAINT fk_dt_bt FOREIGN KEY (maBaiThi) REFERENCES BAI_THI(maBaiThi),
    CONSTRAINT fk_dt_nd FOREIGN KEY (nguoiCapNhat) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS DIEM_PHUC_KHAO (
    maDiemPhucKhao VARCHAR(20) PRIMARY KEY,
    maDiemThi VARCHAR(20) NOT NULL UNIQUE,
    diemBanDau DECIMAL(4,2) NOT NULL,
    diemPhucKhao DECIMAL(4,2) NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    nguoiThucHien VARCHAR(20) NOT NULL,
    thoiGianCapNhat DATETIME NOT NULL,
    bienBanGiaiTrinh VARCHAR(255) NULL,
    CONSTRAINT chk_dpk_bd CHECK (diemBanDau BETWEEN 0 AND 10),
    CONSTRAINT chk_dpk_pk CHECK (diemPhucKhao BETWEEN 0 AND 10),
    CONSTRAINT fk_dpk_dt FOREIGN KEY (maDiemThi) REFERENCES DIEM_THI(maDiemThi),
    CONSTRAINT fk_dpk_nd FOREIGN KEY (nguoiThucHien) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 1.32 - 1.40: MODULE 5 - XÉT TUYỂN, TRÚNG TUYỂN, NHẬP HỌC, NHẬT KÝ & BÁO CÁO
CREATE TABLE IF NOT EXISTS QUY_TAC_XET_TUYEN (
    maQuyTac VARCHAR(20) PRIMARY KEY,
    tenQuyTac VARCHAR(150) NOT NULL,
    noiDungQuyTac TEXT NOT NULL,
    trangThaiApDung VARCHAR(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS KET_QUA_XET_TUYEN (
    maKetQua VARCHAR(20) PRIMARY KEY,
    maHoSo VARCHAR(20) NOT NULL UNIQUE,
    maTruongTrungTuyen VARCHAR(20) NULL,
    maQuyTac VARCHAR(20) NOT NULL,
    tongDiemXetTuyen DECIMAL(5,2) NOT NULL,
    nguyenVongTrungTuyen INT NULL,
    ketQua VARCHAR(30) NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Dự kiến',
    nguoiPheDuyet VARCHAR(20) NULL,
    thoiGianPheDuyet DATETIME NULL,
    CONSTRAINT chk_kqxt_nv CHECK (nguyenVongTrungTuyen BETWEEN 1 AND 3 OR nguyenVongTrungTuyen IS NULL),
    CONSTRAINT fk_kqxt_hs FOREIGN KEY (maHoSo) REFERENCES HO_SO_DU_THI(maHoSo),
    CONSTRAINT fk_kqxt_thpt FOREIGN KEY (maTruongTrungTuyen) REFERENCES TRUONG_THPT(maTruongTHPT),
    CONSTRAINT fk_kqxt_qt FOREIGN KEY (maQuyTac) REFERENCES QUY_TAC_XET_TUYEN(maQuyTac),
    CONSTRAINT fk_kqxt_nd FOREIGN KEY (nguoiPheDuyet) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS DANH_SACH_TRUNG_TUYEN (
    maDanhSach VARCHAR(20) PRIMARY KEY,
    maTruongTHPT VARCHAR(20) NOT NULL,
    maKyThi VARCHAR(20) NOT NULL,
    trangThaiTiepNhan VARCHAR(30) NOT NULL DEFAULT 'Chưa tiếp nhận',
    nguoiTiepNhan VARCHAR(20) NULL,
    thoiGianTiepNhan DATETIME NULL,
    CONSTRAINT uq_dstt_truong_ky UNIQUE (maTruongTHPT, maKyThi),
    CONSTRAINT fk_dstt_thpt FOREIGN KEY (maTruongTHPT) REFERENCES TRUONG_THPT(maTruongTHPT),
    CONSTRAINT fk_dstt_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi),
    CONSTRAINT fk_dstt_nd FOREIGN KEY (nguoiTiepNhan) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS CHI_TIET_DS_TRUNG_TUYEN (
    maDanhSach VARCHAR(20) NOT NULL,
    maKetQua VARCHAR(20) NOT NULL,
    PRIMARY KEY (maDanhSach, maKetQua),
    CONSTRAINT fk_ctds_ds FOREIGN KEY (maDanhSach) REFERENCES DANH_SACH_TRUNG_TUYEN(maDanhSach),
    CONSTRAINT fk_ctds_kq FOREIGN KEY (maKetQua) REFERENCES KET_QUA_XET_TUYEN(maKetQua)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS HO_SO_NHAP_HOC (
    maHoSoNhapHoc VARCHAR(20) PRIMARY KEY,
    maKetQua VARCHAR(20) NOT NULL UNIQUE,
    tinhTrangHoSo VARCHAR(30) NOT NULL,
    ngayNop DATE NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_hsnh_kq FOREIGN KEY (maKetQua) REFERENCES KET_QUA_XET_TUYEN(maKetQua)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS XAC_NHAN_NHAP_HOC (
    maXacNhan VARCHAR(20) PRIMARY KEY,
    maHoSoNhapHoc VARCHAR(20) NOT NULL UNIQUE,
    trangThaiNhapHoc VARCHAR(30) NOT NULL,
    maCanBo VARCHAR(20) NOT NULL,
    thoiGianXacNhan DATETIME NOT NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_xnnh_hsnh FOREIGN KEY (maHoSoNhapHoc) REFERENCES HO_SO_NHAP_HOC(maHoSoNhapHoc),
    CONSTRAINT fk_xnnh_nd FOREIGN KEY (maCanBo) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS NHAT_KY_HE_THONG (
    maNhatKy BIGINT AUTO_INCREMENT PRIMARY KEY,
    maNguoiDung VARCHAR(20) NULL,
    thoiGian DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    thaoTac VARCHAR(100) NOT NULL,
    noiDung TEXT NULL,
    doiTuongTacDong VARCHAR(100) NULL,
    maBanGhi VARCHAR(50) NULL,
    CONSTRAINT fk_nk_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS BAO_CAO_THONG_KE (
    maBaoCao VARCHAR(20) PRIMARY KEY,
    loaiBaoCao VARCHAR(100) NOT NULL,
    tieuChiLoc TEXT NULL,
    thoiGianTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    maNguoiTao VARCHAR(20) NOT NULL,
    tenTep VARCHAR(255) NULL,
    duongDanTep VARCHAR(500) NULL,
    CONSTRAINT fk_bctk_nd FOREIGN KEY (maNguoiTao) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS TEP_DANH_SACH (
    maTep VARCHAR(20) PRIMARY KEY,
    maDanhSach VARCHAR(20) NOT NULL,
    tenTep VARCHAR(255) NOT NULL,
    dinhDangTep VARCHAR(20) NOT NULL,
    duongDanTep VARCHAR(500) NOT NULL,
    thoiGianTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tds_ds FOREIGN KEY (maDanhSach) REFERENCES DANH_SACH_TRUNG_TUYEN(maDanhSach)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- 2. THIẾT KẾ VIEW (MỤC 2.1 & 2.2 TRONG ĐẶC TẢ)
-- ============================================================================
CREATE OR REPLACE VIEW vw_DanhSachTrungTuyen AS
SELECT
    ts.maThiSinh,
    pb.soBaoDanh,
    ts.hoTen,
    hs.maKyThi,
    thpt.maTruongTHPT,
    thpt.tenTruong AS tenTruongTHPT,
    kq.tongDiemXetTuyen,
    kq.nguyenVongTrungTuyen,
    kq.ketQua,
    kq.trangThai
FROM KET_QUA_XET_TUYEN kq
JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
JOIN THI_SINH ts ON hs.maThiSinh = ts.maThiSinh
JOIN PHAN_BO_THI_SINH pb ON hs.maHoSo = pb.maHoSo
JOIN TRUONG_THPT thpt ON kq.maTruongTrungTuyen = thpt.maTruongTHPT
WHERE kq.ketQua = 'Trúng tuyển'
  AND kq.trangThai = 'Đã phê duyệt';

CREATE OR REPLACE VIEW vw_ThongKeTuyenSinhTheoTruong AS
SELECT
    hs.maKyThi,
    thpt.maTruongTHPT,
    thpt.tenTruong AS tenTruongTHPT,
    COUNT(kq.maKetQua) AS soThiSinhTrungTuyen
FROM TRUONG_THPT thpt
CROSS JOIN KY_THI kt
LEFT JOIN HO_SO_DU_THI hs ON hs.maKyThi = kt.maKyThi
LEFT JOIN KET_QUA_XET_TUYEN kq
       ON kq.maHoSo = hs.maHoSo
      AND kq.maTruongTrungTuyen = thpt.maTruongTHPT
      AND kq.ketQua = 'Trúng tuyển'
      AND kq.trangThai = 'Đã phê duyệt'
GROUP BY kt.maKyThi, hs.maKyThi, thpt.maTruongTHPT, thpt.tenTruong;

-- ============================================================================
-- 4. THIẾT KẾ FUNCTION (MỤC 4.1 - 4.5 TRONG ĐẶC TẢ)
-- ============================================================================
DROP FUNCTION IF EXISTS fn_TinhTongDiemXetTuyen;
DROP FUNCTION IF EXISTS fn_DemThiSinhTrungTuyen;
DROP FUNCTION IF EXISTS fn_DemNguyenVongTheoTruong;
DROP FUNCTION IF EXISTS fn_TinhTyLeNhapHoc;
DROP PROCEDURE IF EXISTS sp_PheDuyetKetQuaTuyenSinh;
DROP PROCEDURE IF EXISTS sp_XacNhanNhapHoc;
DELIMITER //

CREATE FUNCTION fn_TinhTongDiemXetTuyen(p_maHoSo VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maHeXetTuyen VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci)
RETURNS DECIMAL(5,2)
DETERMINISTIC
READS SQL DATA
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
END //

CREATE FUNCTION fn_DemThiSinhTrungTuyen(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci)
RETURNS INT
DETERMINISTIC
READS SQL DATA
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
END //

CREATE FUNCTION fn_DemNguyenVongTheoTruong(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_thuTuUuTien INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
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
END //

CREATE FUNCTION fn_TinhTyLeNhapHoc(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci)
RETURNS DECIMAL(5,2)
DETERMINISTIC
READS SQL DATA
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
END //

-- ============================================================================
-- 3. THIẾT KẾ PROCEDURE (MỤC 3.9 & 3.10 TRONG ĐẶC TẢ)
-- ============================================================================
CREATE PROCEDURE sp_PheDuyetKetQuaTuyenSinh(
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
END //

CREATE PROCEDURE sp_XacNhanNhapHoc(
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
END //

DELIMITER ;

-- ============================================================================
-- 5. DỮ LIỆU MẪU (SEED DATA) ĐỂ CHẠY TEST NGAY MODULE 5
-- ============================================================================
INSERT IGNORE INTO VAI_TRO (maVaiTro, tenVaiTro, moTa) VALUES
('VT_SO', 'Cán bộ Sở GD&ĐT', 'Phê duyệt chỉ tiêu, kết quả tuyển sinh và xuất báo cáo thống kê'),
('VT_THPT', 'Cán bộ Trường THPT', 'Tiếp nhận danh sách trúng tuyển và xác nhận nhập học'),
('VT_TS', 'Thí sinh', 'Đăng ký nguyện vọng và tra cứu kết quả');

INSERT IGNORE INTO QUYEN (maQuyen, tenQuyen, moTa) VALUES
('Q_PD_KQTS', 'Phê duyệt kết quả tuyển sinh', 'Tạo và phê duyệt kết quả xét tuyển'),
('Q_TN_DSTT', 'Tiếp nhận danh sách trúng tuyển', 'Tiếp nhận và tải danh sách trúng tuyển của trường'),
('Q_XN_NH',   'Xác nhận nhập học', 'Xác nhận nhập học cho thí sinh trúng tuyển'),
('Q_BC_TK',   'Xuất báo cáo thống kê', 'Xem và tải báo cáo thống kê tuyển sinh');

INSERT IGNORE INTO VAI_TRO_QUYEN (maVaiTro, maQuyen) VALUES
('VT_SO', 'Q_PD_KQTS'), ('VT_SO', 'Q_BC_TK'),
('VT_THPT', 'Q_TN_DSTT'), ('VT_THPT', 'Q_XN_NH');

-- Tài khoản mẫu dùng mật khẩu Demo@2027; đổi mật khẩu ngay khi triển khai thật.
INSERT IGNORE INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_SO01', 'canbo_so', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trần Huỳnh Minh Nhật (Sở GD&ĐT)', 'Hoạt động', 0),
('ND_THPT01', 'canbo_thpt', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Tuyển sinh THPT Nguyễn Thượng Hiền', 'Hoạt động', 0),
('ND_THPT02', 'thpt_giadinh', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Tuyển sinh THPT Gia Định', 'Hoạt động', 0),
('ND_TS01', 'ts001', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Lê Minh Khôi', 'Hoạt động', 0),
('ND_TS02', 'ts002', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Nguyễn Ngọc Bảo Trân', 'Hoạt động', 0),
('ND_TS03', 'ts003', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phạm Gia Huy', 'Hoạt động', 0),
('ND_TS04', 'ts004', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Võ Hoàng Yến', 'Hoạt động', 0),
('ND_TS05', 'ts005', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Đặng Quốc Bảo', 'Hoạt động', 0),
('ND_TS06', 'ts006', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Hoàng Thảo Vy', 'Hoạt động', 0);

INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_SO01', 'VT_SO'), ('ND_THPT01', 'VT_THPT'), ('ND_THPT02', 'VT_THPT'),
('ND_TS01', 'VT_TS'), ('ND_TS02', 'VT_TS'), ('ND_TS03', 'VT_TS'),
('ND_TS04', 'VT_TS'), ('ND_TS05', 'VT_TS'), ('ND_TS06', 'VT_TS');

INSERT IGNORE INTO TRUONG_THCS (maTruongTHCS, tenTruong, diaChi) VALUES
('THCS01', 'THCS Ngô Sĩ Liên', 'Quận Tân Bình, TP.HCM'),
('THCS02', 'THCS Lê Quý Đôn', 'Quận 3, TP.HCM');

INSERT IGNORE INTO PHUONG_XA (maPhuongXa, tenPhuongXa, loaiDonVi, khuVuc) VALUES
('PX_HIEP_BINH', 'Hiệp Bình', 'Phường', 'TP.HCM'),
('PX_TAM_BINH', 'Tam Bình', 'Phường', 'TP.HCM'),
('PX_THU_DUC', 'Thủ Đức', 'Phường', 'TP.HCM'),
('PX_LINH_XUAN', 'Linh Xuân', 'Phường', 'TP.HCM'),
('PX_LONG_BINH', 'Long Bình', 'Phường', 'TP.HCM'),
('PX_TANG_NHON_PHU', 'Tăng Nhơn Phú', 'Phường', 'TP.HCM'),
('PX_PHUOC_LONG', 'Phước Long', 'Phường', 'TP.HCM'),
('PX_LONG_PHUOC', 'Long Phước', 'Phường', 'TP.HCM'),
('PX_LONG_TRUONG', 'Long Trường', 'Phường', 'TP.HCM'),
('PX_AN_KHANH', 'An Khánh', 'Phường', 'TP.HCM'),
('PX_BINH_TRUNG', 'Bình Trưng', 'Phường', 'TP.HCM'),
('PX_CAT_LAI', 'Cát Lái', 'Phường', 'TP.HCM'),
('PX_TAN_DINH', 'Tân Định', 'Phường', 'TP.HCM'),
('PX_SAI_GON', 'Sài Gòn', 'Phường', 'TP.HCM'),
('PX_BEN_THANH', 'Bến Thành', 'Phường', 'TP.HCM'),
('PX_CAU_ONG_LANH', 'Cầu Ông Lãnh', 'Phường', 'TP.HCM'),
('PX_XUAN_HOA', 'Xuân Hòa', 'Phường', 'TP.HCM'),
('PX_BAN_CO', 'Bàn Cờ', 'Phường', 'TP.HCM'),
('PX_NHIEU_LOC', 'Nhiêu Lộc', 'Phường', 'TP.HCM'),
('PX_VINH_HOI', 'Vĩnh Hội', 'Phường', 'TP.HCM'),
('PX_KHANH_HOI', 'Khánh Hội', 'Phường', 'TP.HCM'),
('PX_XOM_CHIEU', 'Xóm Chiếu', 'Phường', 'TP.HCM'),
('PX_CHO_QUAN', 'Chợ Quán', 'Phường', 'TP.HCM'),
('PX_AN_DONG', 'An Đông', 'Phường', 'TP.HCM'),
('PX_CHO_LON', 'Chợ Lớn', 'Phường', 'TP.HCM'),
('PX_BINH_TIEN', 'Bình Tiên', 'Phường', 'TP.HCM'),
('PX_BINH_TAY', 'Bình Tây', 'Phường', 'TP.HCM'),
('PX_BINH_PHU', 'Bình Phú', 'Phường', 'TP.HCM'),
('PX_PHU_LAM', 'Phú Lâm', 'Phường', 'TP.HCM'),
('PX_TAN_MY', 'Tân Mỹ', 'Phường', 'TP.HCM'),
('PX_TAN_HUNG', 'Tân Hưng', 'Phường', 'TP.HCM'),
('PX_TAN_THUAN', 'Tân Thuận', 'Phường', 'TP.HCM'),
('PX_PHU_THUAN', 'Phú Thuận', 'Phường', 'TP.HCM'),
('PX_CHANH_HUNG', 'Chánh Hưng', 'Phường', 'TP.HCM'),
('PX_BINH_DONG', 'Bình Đông', 'Phường', 'TP.HCM'),
('PX_PHU_DINH', 'Phú Định', 'Phường', 'TP.HCM'),
('PX_VUON_LAI', 'Vườn Lài', 'Phường', 'TP.HCM'),
('PX_DIEN_HONG', 'Diên Hồng', 'Phường', 'TP.HCM'),
('PX_HOA_HUNG', 'Hòa Hưng', 'Phường', 'TP.HCM'),
('PX_HOA_BINH', 'Hòa Bình', 'Phường', 'TP.HCM'),
('PX_PHU_THO', 'Phú Thọ', 'Phường', 'TP.HCM'),
('PX_BINH_THOI', 'Bình Thới', 'Phường', 'TP.HCM'),
('PX_MINH_PHUNG', 'Minh Phụng', 'Phường', 'TP.HCM'),
('PX_DONG_HUNG_THUAN', 'Đông Hưng Thuận', 'Phường', 'TP.HCM'),
('PX_TRUNG_MY_TAY', 'Trung Mỹ Tây', 'Phường', 'TP.HCM'),
('PX_TAN_THOI_HIEP', 'Tân Thới Hiệp', 'Phường', 'TP.HCM'),
('PX_THOI_AN', 'Thới An', 'Phường', 'TP.HCM'),
('PX_AN_PHU_DONG', 'An Phú Đông', 'Phường', 'TP.HCM'),
('PX_BINH_TAN', 'Bình Tân', 'Phường', 'TP.HCM'),
('PX_BINH_HUNG_HOA', 'Bình Hưng Hòa', 'Phường', 'TP.HCM'),
('PX_BINH_TRI_DONG', 'Bình Trị Đông', 'Phường', 'TP.HCM'),
('PX_AN_LAC', 'An Lạc', 'Phường', 'TP.HCM'),
('PX_TAN_TAO', 'Tân Tạo', 'Phường', 'TP.HCM'),
('PX_GIA_DINH', 'Gia Định', 'Phường', 'TP.HCM'),
('PX_BINH_THANH', 'Bình Thạnh', 'Phường', 'TP.HCM'),
('PX_BINH_LOI_TRUNG', 'Bình Lợi Trung', 'Phường', 'TP.HCM'),
('PX_THANH_MY_TAY', 'Thạnh Mỹ Tây', 'Phường', 'TP.HCM'),
('PX_BINH_QUOI', 'Bình Quới', 'Phường', 'TP.HCM'),
('PX_HANH_THONG', 'Hạnh Thông', 'Phường', 'TP.HCM'),
('PX_AN_NHON', 'An Nhơn', 'Phường', 'TP.HCM'),
('PX_GO_VAP', 'Gò Vấp', 'Phường', 'TP.HCM'),
('PX_THONG_TAY_HOI', 'Thông Tây Hội', 'Phường', 'TP.HCM'),
('PX_AN_HOI_TAY', 'An Hội Tây', 'Phường', 'TP.HCM'),
('PX_AN_HOI_DONG', 'An Hội Đông', 'Phường', 'TP.HCM'),
('PX_DUC_NHUAN', 'Đức Nhuận', 'Phường', 'TP.HCM'),
('PX_CAU_KIEU', 'Cầu Kiệu', 'Phường', 'TP.HCM'),
('PX_PHU_NHUAN', 'Phú Nhuận', 'Phường', 'TP.HCM'),
('PX_TAN_SON_HOA', 'Tân Sơn Hòa', 'Phường', 'TP.HCM'),
('PX_TAN_SON_NHAT', 'Tân Sơn Nhất', 'Phường', 'TP.HCM'),
('PX_TAN_HOA', 'Tân Hòa', 'Phường', 'TP.HCM'),
('PX_BAY_HIEN', 'Bảy Hiền', 'Phường', 'TP.HCM'),
('PX_TAN_BINH', 'Tân Bình', 'Phường', 'TP.HCM'),
('PX_TAN_SON', 'Tân Sơn', 'Phường', 'TP.HCM'),
('PX_TAY_THANH', 'Tây Thạnh', 'Phường', 'TP.HCM'),
('PX_TAN_SON_NHI', 'Tân Sơn Nhì', 'Phường', 'TP.HCM'),
('PX_PHU_THO_HOA', 'Phú Thọ Hòa', 'Phường', 'TP.HCM'),
('PX_PHU_THANH', 'Phú Thạnh', 'Phường', 'TP.HCM'),
('PX_TAN_PHU', 'Tân Phú', 'Phường', 'TP.HCM'),
('PX_DONG_HOA', 'Đông Hòa', 'Phường', 'TP.HCM'),
('PX_DI_AN', 'Dĩ An', 'Phường', 'TP.HCM'),
('PX_TAN_DONG_HIEP', 'Tân Đông Hiệp', 'Phường', 'TP.HCM'),
('PX_THUAN_AN', 'Thuận An', 'Phường', 'TP.HCM'),
('PX_THUAN_GIAO', 'Thuận Giao', 'Phường', 'TP.HCM'),
('PX_BINH_HOA', 'Bình Hòa', 'Phường', 'TP.HCM'),
('PX_LAI_THIEU', 'Lái Thiêu', 'Phường', 'TP.HCM'),
('PX_AN_PHU', 'An Phú', 'Phường', 'TP.HCM'),
('PX_BINH_DUONG', 'Bình Dương', 'Phường', 'TP.HCM'),
('PX_CHANH_HIEP', 'Chánh Hiệp', 'Phường', 'TP.HCM'),
('PX_THU_DAU_MOT', 'Thủ Dầu Một', 'Phường', 'TP.HCM'),
('PX_PHU_LOI', 'Phú Lợi', 'Phường', 'TP.HCM'),
('PX_VINH_TAN', 'Vĩnh Tân', 'Phường', 'TP.HCM'),
('PX_BINH_CO', 'Bình Cơ', 'Phường', 'TP.HCM'),
('PX_TAN_UYEN', 'Tân Uyên', 'Phường', 'TP.HCM'),
('PX_TAN_HIEP', 'Tân Hiệp', 'Phường', 'TP.HCM'),
('PX_TAN_KHANH', 'Tân Khánh', 'Phường', 'TP.HCM'),
('PX_PHU_AN', 'Phú An', 'Phường', 'TP.HCM'),
('PX_TAY_NAM', 'Tây Nam', 'Phường', 'TP.HCM'),
('PX_LONG_NGUYEN', 'Long Nguyên', 'Phường', 'TP.HCM'),
('PX_BEN_CAT', 'Bến Cát', 'Phường', 'TP.HCM'),
('PX_CHANH_PHU_HOA', 'Chánh Phú Hòa', 'Phường', 'TP.HCM'),
('PX_THOI_HOA', 'Thới Hòa', 'Phường', 'TP.HCM'),
('PX_HOA_LOI', 'Hòa Lợi', 'Phường', 'TP.HCM'),
('PX_BA_RIA', 'Bà Rịa', 'Phường', 'TP.HCM'),
('PX_LONG_HUONG', 'Long Hương', 'Phường', 'TP.HCM'),
('PX_TAM_LONG', 'Tam Long', 'Phường', 'TP.HCM'),
('PX_VUNG_TAU', 'Vũng Tàu', 'Phường', 'TP.HCM'),
('PX_TAM_THANG', 'Tam Thắng', 'Phường', 'TP.HCM'),
('PX_RACH_DUA', 'Rạch Dừa', 'Phường', 'TP.HCM'),
('PX_PHUOC_THANG', 'Phước Thắng', 'Phường', 'TP.HCM'),
('PX_TAN_HAI', 'Tân Hải', 'Phường', 'TP.HCM'),
('PX_TAN_PHUOC', 'Tân Phước', 'Phường', 'TP.HCM'),
('PX_PHU_MY', 'Phú Mỹ', 'Phường', 'TP.HCM'),
('PX_TAN_THANH', 'Tân Thành', 'Phường', 'TP.HCM'),
('XA_VINH_LOC', 'Vĩnh Lộc', 'Xã', 'TP.HCM'),
('XA_TAN_VINH_LOC', 'Tân Vĩnh Lộc', 'Xã', 'TP.HCM'),
('XA_BINH_LOI', 'Bình Lợi', 'Xã', 'TP.HCM'),
('XA_TAN_NHUT', 'Tân Nhựt', 'Xã', 'TP.HCM'),
('XA_BINH_CHANH', 'Bình Chánh', 'Xã', 'TP.HCM'),
('XA_HUNG_LONG', 'Hưng Long', 'Xã', 'TP.HCM'),
('XA_BINH_HUNG', 'Bình Hưng', 'Xã', 'TP.HCM'),
('XA_CAN_GIO', 'Cần Giờ', 'Xã', 'TP.HCM'),
('XA_AN_THOI_DONG', 'An Thới Đông', 'Xã', 'TP.HCM'),
('XA_BINH_KHANH', 'Bình Khánh', 'Xã', 'TP.HCM'),
('XA_THANH_AN_CAN_GIO', 'Thạnh An', 'Xã', 'TP.HCM'),
('XA_AN_NHON_TAY', 'An Nhơn Tây', 'Xã', 'TP.HCM'),
('XA_THAI_MY', 'Thái Mỹ', 'Xã', 'TP.HCM'),
('XA_NHUAN_DUC', 'Nhuận Đức', 'Xã', 'TP.HCM'),
('XA_TAN_AN_HOI', 'Tân An Hội', 'Xã', 'TP.HCM'),
('XA_CU_CHI', 'Củ Chi', 'Xã', 'TP.HCM'),
('XA_PHU_HOA_DONG', 'Phú Hòa Đông', 'Xã', 'TP.HCM'),
('XA_BINH_MY', 'Bình Mỹ', 'Xã', 'TP.HCM'),
('XA_HOC_MON', 'Hóc Môn', 'Xã', 'TP.HCM'),
('XA_BA_DIEM', 'Bà Điểm', 'Xã', 'TP.HCM'),
('XA_XUAN_THOI_SON', 'Xuân Thới Sơn', 'Xã', 'TP.HCM'),
('XA_DONG_THANH', 'Đông Thạnh', 'Xã', 'TP.HCM'),
('XA_NHA_BE', 'Nhà Bè', 'Xã', 'TP.HCM'),
('XA_HIEP_PHUOC', 'Hiệp Phước', 'Xã', 'TP.HCM'),
('XA_THUONG_TAN', 'Thường Tân', 'Xã', 'TP.HCM'),
('XA_BAC_TAN_UYEN', 'Bắc Tân Uyên', 'Xã', 'TP.HCM'),
('XA_PHU_GIAO', 'Phú Giáo', 'Xã', 'TP.HCM'),
('XA_PHUOC_HOA', 'Phước Hòa', 'Xã', 'TP.HCM'),
('XA_PHUOC_THANH', 'Phước Thành', 'Xã', 'TP.HCM'),
('XA_AN_LONG', 'An Long', 'Xã', 'TP.HCM'),
('XA_TRU_VAN_THO', 'Trừ Văn Thố', 'Xã', 'TP.HCM'),
('XA_BAU_BANG', 'Bàu Bàng', 'Xã', 'TP.HCM'),
('XA_LONG_HOA', 'Long Hòa', 'Xã', 'TP.HCM'),
('XA_THANH_AN_DAU_TIEN', 'Thanh An', 'Xã', 'TP.HCM'),
('XA_DAU_TIENG', 'Dầu Tiếng', 'Xã', 'TP.HCM'),
('XA_MINH_THANH', 'Minh Thạnh', 'Xã', 'TP.HCM'),
('XA_CHAU_PHA', 'Châu Pha', 'Xã', 'TP.HCM'),
('XA_LONG_HAI', 'Long Hải', 'Xã', 'TP.HCM'),
('XA_LONG_DIEN', 'Long Điền', 'Xã', 'TP.HCM'),
('XA_PHUOC_HAI', 'Phước Hải', 'Xã', 'TP.HCM'),
('XA_DAT_DO', 'Đất Đỏ', 'Xã', 'TP.HCM'),
('XA_NGHIA_THANH', 'Nghĩa Thành', 'Xã', 'TP.HCM'),
('XA_NGAI_GIAO', 'Ngãi Giao', 'Xã', 'TP.HCM'),
('XA_KIM_LONG', 'Kim Long', 'Xã', 'TP.HCM'),
('XA_CHAU_DUC', 'Châu Đức', 'Xã', 'TP.HCM'),
('XA_BINH_GIA', 'Bình Giã', 'Xã', 'TP.HCM'),
('XA_XUAN_SON', 'Xuân Sơn', 'Xã', 'TP.HCM'),
('XA_HO_TRAM', 'Hồ Tràm', 'Xã', 'TP.HCM'),
('XA_XUYEN_MOC', 'Xuyên Mộc', 'Xã', 'TP.HCM'),
('XA_HOA_HOI', 'Hòa Hội', 'Xã', 'TP.HCM'),
('XA_BAU_LAM', 'Bàu Lâm', 'Xã', 'TP.HCM'),
('XA_LONG_SON', 'Long Sơn', 'Xã', 'TP.HCM'),
('XA_BINH_CHAU', 'Bình Châu', 'Xã', 'TP.HCM'),
('XA_HOA_HIEP', 'Hòa Hiệp', 'Xã', 'TP.HCM'),
('DK_CON_DAO', 'Côn Đảo', 'Đặc khu', 'TP.HCM');

INSERT IGNORE INTO TRUONG_THPT (maTruongTHPT, tenTruong, diaChi, khaNangTiepNhan, maPhuongXa) VALUES
('THPT01', 'THPT Nguyễn Thượng Hiền', '649 Hoàng Văn Thụ, phường Tân Sơn Nhất, TP.HCM', 500, 'PX_TAN_SON_NHAT'),
('THPT02', 'THPT Gia Định', '44 Võ Oanh, phường Thạnh Mỹ Tây, TP.HCM', 600, 'PX_THANH_MY_TAY'),
('THPT03', 'THPT Phú Nhuận', '5 Hoàng Minh Giám, phường Đức Nhuận, TP.HCM', 550, 'PX_DUC_NHUAN');

-- Danh mục trường THPT trong phạm vi TP.HCM sau sắp xếp.
-- Sức chứa mẫu 300-500 dùng để thử; chỉ tiêu thực tế cấu hình theo kỳ trong CHI_TIEU_TUYEN_SINH.
INSERT IGNORE INTO TRUONG_THPT (maTruongTHPT, tenTruong, diaChi, khaNangTiepNhan, maPhuongXa) VALUES
('HCM79_008', 'THPT Bùi Thị Xuân', 'Phường Bến Thành, TP.HCM', 300, 'PX_BEN_THANH'),
('HCM79_060', 'THPT Ten Lơ Man', 'Phường Bến Thành, TP.HCM', 301, 'PX_BEN_THANH'),
('HCM79_023', 'THPT Lương Thế Vinh', 'Phường Cầu Ông Lãnh, TP.HCM', 302, 'PX_CAU_ONG_LANH'),
('HCM79_062', 'THPT Thạnh Lộc', 'Phường An Phú Đông, TP.HCM', 303, 'PX_AN_PHU_DONG'),
('HCM79_223', 'THPT Đông Dương', 'Phường An Phú Đông, TP.HCM', 304, 'PX_AN_PHU_DONG'),
('HCM79_238', 'THPT Việt Âu', 'Phường Tân Thới Hiệp, TP.HCM', 305, 'PX_TAN_THOI_HIEP'),
('HCM79_075', 'THPT Võ Trường Toản', 'Phường Tân Thới Hiệp, TP.HCM', 306, 'PX_TAN_THOI_HIEP'),
('HCM79_205', 'THCS và THPT Lạc Hồng', 'Phường Trung Mỹ Tây, TP.HCM', 307, 'PX_TRUNG_MY_TAY'),
('HCM79_072', 'THPT Trường Chinh', 'Phường Đông Hưng Thuận, TP.HCM', 308, 'PX_DONG_HUNG_THUAN'),
('HCM79_193', 'THCS và THPT Bắc Sơn', 'Phường Đông Hưng Thuận, TP.HCM', 309, 'PX_DONG_HUNG_THUAN'),
('HCM79_009', 'THPT Đào Sơn Tây', 'Phường Linh Xuân, TP.HCM', 310, 'PX_LINH_XUAN'),
('HCM79_021', 'THPT Linh Trung', 'Phường Linh Xuân, TP.HCM', 311, 'PX_LINH_XUAN'),
('HCM79_004', 'THPT Bình Chiểu', 'Phường Tam Bình, TP.HCM', 312, 'PX_TAM_BINH'),
('HCM79_056', 'THPT Tam Phú', 'Phường Tam Bình, TP.HCM', 313, 'PX_TAM_BINH'),
('HCM79_015', 'THPT Hiệp Bình', 'Phường Hiệp Bình, TP.HCM', 314, 'PX_HIEP_BINH'),
('HCM79_220', 'THPT An Dương Vương', 'Phường Thủ Đức, TP.HCM', 315, 'PX_THU_DUC'),
('HCM79_039', 'THPT Nguyễn Hữu Huân', 'Phường Thủ Đức, TP.HCM', 316, 'PX_THU_DUC'),
('HCM79_063', 'THPT Thủ Đức', 'Phường Thủ Đức, TP.HCM', 317, 'PX_THU_DUC'),
('HCM79_037', 'THPT Nguyễn Huệ', 'Phường Long Bình, TP.HCM', 318, 'PX_LONG_BINH'),
('HCM79_050', 'THPT Nguyễn Văn Tăng', 'Phường Long Bình, TP.HCM', 319, 'PX_LONG_BINH'),
('HCM79_010', 'THPT Dương Văn Thì', 'Phường Tăng Nhơn Phú, TP.HCM', 320, 'PX_TANG_NHON_PHU'),
('HCM79_054', 'THPT Phước Long', 'Phường Phước Long, TP.HCM', 321, 'PX_PHUOC_LONG'),
('HCM79_227', 'THPT Lý Thái Tổ', 'Phường An Nhơn, TP.HCM', 322, 'PX_AN_NHON'),
('HCM79_065', 'THPT Trần Hưng Đạo', 'Phường An Nhơn, TP.HCM', 323, 'PX_AN_NHON'),
('HCM79_048', 'THPT Nguyễn Trung Trực', 'Phường An Hội Đông, TP.HCM', 324, 'PX_AN_HOI_DONG'),
('HCM79_172', 'THPT Nguyễn Tri Phương', 'Phường An Hội Tây, TP.HCM', 325, 'PX_AN_HOI_TAY'),
('HCM79_187', 'THPT Việt Anh', 'Phường An Hội Tây, TP.HCM', 326, 'PX_AN_HOI_TAY'),
('HCM79_215', 'THCS và THPT Hồng Hà', 'Phường Gò Vấp, TP.HCM', 327, 'PX_GO_VAP'),
('HCM79_013', 'THPT Gò Vấp', 'Phường Hạnh Thông, TP.HCM', 328, 'PX_HANH_THONG'),
('HCM79_236', 'THPT Việt Nhật', 'Phường Hạnh Thông, TP.HCM', 329, 'PX_HANH_THONG'),
('HCM79_034', 'THPT Nguyễn Công Trứ', 'Phường Thông Tây Hội, TP.HCM', 330, 'PX_THONG_TAY_HOI'),
('HCM79_052', 'THPT Phan Đăng Lưu', 'Phường Bình Lợi Trung, TP.HCM', 331, 'PX_BINH_LOI_TRUNG'),
('HCM79_070', 'THPT Trần Văn Giàu', 'Phường Bình Lợi Trung, TP.HCM', 332, 'PX_BINH_LOI_TRUNG'),
('HCM79_061', 'THPT Thanh Đa', 'Phường Bình Thạnh, TP.HCM', 333, 'PX_BINH_THANH'),
('HCM79_016', 'THPT Hoàng Hoa Thám', 'Phường Gia Định, TP.HCM', 334, 'PX_GIA_DINH'),
('HCM79_074', 'THPT Võ Thị Sáu', 'Phường Gia Định, TP.HCM', 335, 'PX_GIA_DINH'),
('HCM79_226', 'THPT Lam Sơn', 'Phường Thạnh Mỹ Tây, TP.HCM', 336, 'PX_THANH_MY_TAY'),
('HCM79_179', 'THPT Thái Bình Dương', 'Phường Tân Sơn Hòa, TP.HCM', 337, 'PX_TAN_SON_HOA'),
('HCM79_043', 'THPT Nguyễn Thái Bình', 'Phường Tân Hòa, TP.HCM', 338, 'PX_TAN_HOA'),
('HCM79_033', 'THPT Nguyễn Chí Thanh', 'Phường Tân Bình, TP.HCM', 339, 'PX_TAN_BINH'),
('HCM79_059', 'THPT Tây Thạnh', 'Phường Tây Thạnh, TP.HCM', 340, 'PX_TAY_THANH'),
('HCM79_233', 'THPT Thủ Khoa Huân', 'Phường Tây Thạnh, TP.HCM', 341, 'PX_TAY_THANH'),
('HCM79_166', 'THPT Lê Thánh Tông', 'Phường Tân Sơn Nhì, TP.HCM', 342, 'PX_TAN_SON_NHI'),
('HCM79_020', 'THPT Lê Trọng Tấn', 'Phường Tân Sơn Nhì, TP.HCM', 343, 'PX_TAN_SON_NHI'),
('HCM79_239', 'THPT Vĩnh Viễn', 'Phường Tân Sơn Nhì, TP.HCM', 344, 'PX_TAN_SON_NHI'),
('HCM79_228', 'THPT Minh Đức', 'Phường Phú Thọ Hòa, TP.HCM', 345, 'PX_PHU_THO_HOA'),
('HCM79_068', 'THPT Trần Phú', 'Phường Phú Thọ Hòa, TP.HCM', 346, 'PX_PHU_THO_HOA'),
('HCM79_181', 'THPT Trí Đức', 'Phường Tân Phú, TP.HCM', 347, 'PX_TAN_PHU'),
('HCM79_164', 'THPT Hòa Bình', 'Phường Tân Phú, TP.HCM', 348, 'PX_TAN_PHU'),
('HCM79_177', 'THPT Tân Phú', 'Phường Tân Phú, TP.HCM', 349, 'PX_TAN_PHU'),
('HCM79_225', 'THPT Hưng Đạo', 'Phường Đức Nhuận, TP.HCM', 350, 'PX_DUC_NHUAN'),
('HCM79_014', 'THPT Hàn Thuyên', 'Phường Phú Nhuận, TP.HCM', 351, 'PX_PHU_NHUAN'),
('HCM79_002', 'THPT chuyên Trần Đại Nghĩa', 'Phường An Khánh, TP.HCM', 352, 'PX_AN_KHANH'),
('HCM79_012', 'THPT Giồng Ông Tố', 'Phường Bình Trưng, TP.HCM', 353, 'PX_BINH_TRUNG'),
('HCM79_064', 'THPT Thủ Thiêm', 'Phường Bình Trưng, TP.HCM', 354, 'PX_BINH_TRUNG'),
('HCM79_018', 'THPT Lê Quý Đôn', 'Phường Xuân Hòa, TP.HCM', 355, 'PX_XUAN_HOA'),
('HCM79_026', 'THPT Marie Curie', 'Phường Xuân Hòa, TP.HCM', 356, 'PX_XUAN_HOA'),
('HCM79_044', 'THPT Nguyễn Thị Diệu', 'Phường Xuân Hòa, TP.HCM', 357, 'PX_XUAN_HOA'),
('HCM79_045', 'THPT Nguyễn Thị Minh Khai', 'Phường Xuân Hòa, TP.HCM', 358, 'PX_XUAN_HOA'),
('HCM79_035', 'THPT Nguyễn Du', 'Phường Hòa Hưng, TP.HCM', 359, 'PX_HOA_HUNG'),
('HCM79_041', 'THPT Nguyễn Khuyến', 'Phường Hòa Hưng, TP.HCM', 360, 'PX_HOA_HUNG'),
('HCM79_082', 'THCS và THPT Diên Hồng', 'Phường Diên Hồng, TP.HCM', 361, 'PX_DIEN_HONG'),
('HCM79_067', 'THPT Trần Khai Nguyên', 'Phường An Đông, TP.HCM', 362, 'PX_AN_DONG'),
('HCM79_017', 'THPT Hùng Vương', 'Phường Chợ Lớn, TP.HCM', 363, 'PX_CHO_LON'),
('HCM79_249', 'THPT Thăng Long', 'Phường Chợ Lớn, TP.HCM', 364, 'PX_CHO_LON'),
('HCM79_025', 'THPT Mạc Đĩnh Chi', 'Phường Phú Lâm, TP.HCM', 365, 'PX_PHU_LAM'),
('HCM79_230', 'THPT Quốc Trí', 'Phường Phú Lâm, TP.HCM', 366, 'PX_PHU_LAM'),
('HCM79_006', 'THPT Bình Phú', 'Phường Bình Phú, TP.HCM', 367, 'PX_BINH_PHU'),
('HCM79_191', 'THCS và THPT Phan Bội Châu', 'Phường Bình Tây, TP.HCM', 368, 'PX_BINH_TAY'),
('HCM79_051', 'THPT Phạm Phú Thứ', 'Phường Bình Tiên, TP.HCM', 369, 'PX_BINH_TIEN'),
('HCM79_024', 'THPT Lương Văn Can', 'Phường Chánh Hưng, TP.HCM', 370, 'PX_CHANH_HUNG'),
('HCM79_049', 'THPT Nguyễn Văn Linh', 'Phường Bình Đông, TP.HCM', 371, 'PX_BINH_DONG'),
('HCM79_055', 'THPT Tạ Quang Bửu', 'Phường Bình Đông, TP.HCM', 372, 'PX_BINH_DONG'),
('HCM79_030', 'THPT Ngô Gia Tự', 'Phường Phú Định, TP.HCM', 373, 'PX_PHU_DINH'),
('HCM79_076', 'THPT Võ Văn Kiệt', 'Phường Phú Định, TP.HCM', 374, 'PX_PHU_DINH'),
('HCM79_419', 'THPT Võ Minh Đức', 'Phường Thủ Dầu Một, TP.HCM', 375, 'PX_THU_DAU_MOT'),
('HCM79_401', 'THPT An Mỹ', 'Phường Bình Dương, TP.HCM', 376, 'PX_BINH_DUONG'),
('HCM79_415', 'THPT Tây Nam', 'Phường Phú An, TP.HCM', 377, 'PX_PHU_AN'),
('HCM79_402', 'THPT Bến Cát', 'Phường Bến Cát, TP.HCM', 378, 'PX_BEN_CAT'),
('HCM79_434', 'THPT Bàu Bàng', 'Xã Bàu Bàng, TP.HCM', 379, 'XA_BAU_BANG'),
('HCM79_440', 'THPT Thanh Tuyền', 'Phường Tây Nam, TP.HCM', 380, 'PX_TAY_NAM'),
('HCM79_439', 'THPT Phước Vĩnh', 'Xã Phú Giáo, TP.HCM', 381, 'XA_PHU_GIAO'),
('HCM79_438', 'THPT Phước Hòa', 'Xã Phước Hòa, TP.HCM', 382, 'XA_PHUOC_HOA'),
('HCM79_407', 'THPT Huỳnh Văn Nghệ', 'Phường Tân Uyên, TP.HCM', 383, 'PX_TAN_UYEN'),
('HCM79_414', 'THPT Tân Phước Khánh', 'Phường Tân Khánh, TP.HCM', 384, 'PX_TAN_KHANH'),
('HCM79_416', 'THPT Thái Hòa', 'Phường Tân Khánh, TP.HCM', 385, 'PX_TAN_KHANH'),
('HCM79_436', 'THPT Lê Lợi', 'Xã Bắc Tân Uyên, TP.HCM', 386, 'XA_BAC_TAN_UYEN'),
('HCM79_441', 'THPT Thường Tân', 'Xã Thường Tân, TP.HCM', 387, 'XA_THUONG_TAN'),
('HCM79_405', 'THPT chuyên Hùng Vương', 'Phường Thủ Dầu Một, TP.HCM', 388, 'PX_THU_DAU_MOT'),
('HCM79_701', 'THPT chuyên Lê Quý Đôn', 'Phường Phước Thắng, TP.HCM', 389, 'PX_PHUOC_THANG'),
('HCM79_702', 'THPT Bà Rịa', 'Phường Bà Rịa, TP.HCM', 390, 'PX_BA_RIA'),
('HCM79_703', 'THPT Châu Thành', 'Phường Bà Rịa, TP.HCM', 391, 'PX_BA_RIA'),
('HCM79_709', 'THPT Phú Mỹ', 'Phường Phú Mỹ, TP.HCM', 392, 'PX_PHU_MY'),
('HCM79_710', 'THPT Trần Hưng Đạo - Bà Rịa - Vũng Tàu', 'Phường Tân Hải, TP.HCM', 393, 'PX_TAN_HAI'),
('HCM79_705', 'THPT Hắc Dịch', 'Phường Tân Thành, TP.HCM', 394, 'PX_TAN_THANH'),
('HCM79_740', 'THPT Phước Bửu', 'Xã Hồ Tràm, TP.HCM', 395, 'XA_HO_TRAM'),
('HCM79_745', 'THPT Xuyên Mộc', 'Xã Hồ Tràm, TP.HCM', 396, 'XA_HO_TRAM'),
('HCM79_730', 'THPT Bưng Riềng', 'Xã Xuyên Mộc, TP.HCM', 397, 'XA_XUYEN_MOC'),
('HCM79_732', 'THPT Hòa Bình', 'Xã Hòa Hội, TP.HCM', 398, 'XA_HOA_HOI'),
('HCM79_733', 'THPT Hòa Hội', 'Xã Hòa Hội, TP.HCM', 399, 'XA_HOA_HOI'),
('HCM79_734', 'THPT Long Hải - Phước Tỉnh', 'Xã Long Hải, TP.HCM', 400, 'XA_LONG_HAI'),
('HCM79_735', 'THPT Minh Đạm', 'Xã Long Hải, TP.HCM', 401, 'XA_LONG_HAI'),
('HCM79_731', 'THPT Dương Bạch Mai', 'Xã Phước Hải, TP.HCM', 402, 'XA_PHUOC_HAI'),
('HCM79_707', 'THPT Nguyễn Huệ - Bà Rịa - Vũng Tàu', 'Phường Rạch Dừa, TP.HCM', 403, 'PX_RACH_DUA'),
('HCM79_760', 'THPT Võ Thị Sáu - Côn Đảo', 'Đặc khu Côn Đảo, TP.HCM', 404, 'DK_CON_DAO'),
('HCM79_073', 'THPT Vĩnh Lộc', 'Phường Bình Tân, TP.HCM', 405, 'PX_BINH_TAN'),
('HCM79_X_BINH_CHANH', 'THPT Bình Chánh', 'Xã Bình Chánh, TP.HCM', 406, 'XA_BINH_CHANH'),
('HCM79_X_DA_PHUOC', 'THPT Đa Phước', 'Xã Bình Chánh, TP.HCM', 407, 'XA_BINH_CHANH'),
('HCM79_X_LE_MINH_XUAN', 'THPT Lê Minh Xuân', 'Xã Tân Nhựt, TP.HCM', 408, 'XA_TAN_NHUT'),
('HCM79_X_TAN_TUC', 'THPT Tân Túc', 'Xã Tân Nhựt, TP.HCM', 409, 'XA_TAN_NHUT'),
('HCM79_X_PHONG_PHU', 'THPT Phong Phú', 'Xã Bình Hưng, TP.HCM', 410, 'XA_BINH_HUNG'),
('HCM79_X_CAN_THANH', 'THPT Cần Thạnh', 'Xã Cần Giờ, TP.HCM', 411, 'XA_CAN_GIO'),
('HCM79_X_AN_NGHIA', 'THPT An Nghĩa', 'Xã An Thới Đông, TP.HCM', 412, 'XA_AN_THOI_DONG'),
('HCM79_X_THANH_AN', 'THCS và THPT Thạnh An', 'Xã Thạnh An, TP.HCM', 413, 'XA_THANH_AN_CAN_GIO'),
('HCM79_X_LONG_THOI', 'THPT Long Thới', 'Xã Hiệp Phước, TP.HCM', 414, 'XA_HIEP_PHUOC'),
('HCM79_X_PHUOC_KIEN', 'THPT Phước Kiển', 'Xã Nhà Bè, TP.HCM', 415, 'XA_NHA_BE'),
('HCM79_X_DUONG_VAN_DUONG', 'THPT Dương Văn Dương', 'Xã Nhà Bè, TP.HCM', 416, 'XA_NHA_BE'),
('HCM79_X_TRUNG_PHU', 'THPT Trung Phú', 'Xã Củ Chi, TP.HCM', 417, 'XA_CU_CHI'),
('HCM79_X_CU_CHI', 'THPT Củ Chi', 'Xã Củ Chi, TP.HCM', 418, 'XA_CU_CHI'),
('HCM79_X_AN_NHON_TAY', 'THPT An Nhơn Tây', 'Xã An Nhơn Tây, TP.HCM', 419, 'XA_AN_NHON_TAY'),
('HCM79_X_QUANG_TRUNG', 'THPT Quang Trung', 'Xã Củ Chi, TP.HCM', 420, 'XA_CU_CHI'),
('HCM79_X_TAN_THONG_HOI', 'THPT Tân Thông Hội', 'Xã Tân An Hội, TP.HCM', 421, 'XA_TAN_AN_HOI'),
('HCM79_X_TRUNG_LAP', 'THPT Trung Lập', 'Xã An Nhơn Tây, TP.HCM', 422, 'XA_AN_NHON_TAY'),
('HCM79_X_NGUYEN_HUU_TIEN', 'THPT Nguyễn Hữu Tiến', 'Xã Bà Điểm, TP.HCM', 423, 'XA_BA_DIEM'),
('HCM79_X_PHAM_VAN_SANG', 'THPT Phạm Văn Sáng', 'Xã Xuân Thới Sơn, TP.HCM', 424, 'XA_XUAN_THOI_SON'),
('HCM79_X_HO_THI_BI', 'THPT Hồ Thị Bi', 'Xã Hóc Môn, TP.HCM', 425, 'XA_HOC_MON'),
('HCM79_X_NGUYEN_HUU_CAU', 'THPT Nguyễn Hữu Cầu', 'Xã Hóc Môn, TP.HCM', 426, 'XA_HOC_MON'),
('HCM79_X_BA_DIEM', 'THPT Bà Điểm', 'Xã Bà Điểm, TP.HCM', 427, 'XA_BA_DIEM'),
('HCM79_X_NGUYEN_VAN_CU', 'THPT Nguyễn Văn Cừ', 'Xã Hóc Môn, TP.HCM', 428, 'XA_HOC_MON'),
('HCM79_X_NGUYEN_DINH_CHIEU_BD', 'THPT Nguyễn Đình Chiểu', 'Phường Phú Lợi, TP.HCM', 429, 'PX_PHU_LOI'),
('HCM79_X_NGUYEN_TRAI_BD', 'THPT Nguyễn Trãi - Bình Dương', 'Phường Bình Dương, TP.HCM', 430, 'PX_BINH_DUONG'),
('HCM79_X_TRAN_VAN_ON', 'THPT Trần Văn Ơn', 'Phường Thuận An, TP.HCM', 431, 'PX_THUAN_AN'),
('HCM79_X_TRINH_HOAI_DUC', 'THPT Trịnh Hoài Đức', 'Phường Thuận An, TP.HCM', 432, 'PX_THUAN_AN'),
('HCM79_X_NGUYEN_KHUYEN_BD', 'THPT Nguyễn Khuyến - Bình Dương', 'Phường Bình Dương, TP.HCM', 433, 'PX_BINH_DUONG'),
('HCM79_X_BINH_AN', 'THPT Bình An', 'Phường Đông Hòa, TP.HCM', 434, 'PX_DONG_HOA'),
('HCM79_X_DI_AN', 'THPT Dĩ An', 'Phường Dĩ An, TP.HCM', 435, 'PX_DI_AN'),
('HCM79_X_NGUYEN_AN_NINH_BD', 'THPT Nguyễn An Ninh - Bình Dương', 'Phường Dĩ An, TP.HCM', 436, 'PX_DI_AN'),
('HCM79_X_NGUYEN_THI_MINH_KHAI_BD', 'THPT Nguyễn Thị Minh Khai - Bình Dương', 'Phường Bình Dương, TP.HCM', 437, 'PX_BINH_DUONG'),
('HCM79_X_LE_QUY_DON_BR', 'THPT chuyên Lê Quý Đôn', 'Phường Phước Thắng, TP.HCM', 438, 'PX_PHUOC_THANG'),
('HCM79_X_NGUYEN_VAN_CU_BR', 'THPT Nguyễn Văn Cừ - Bà Rịa - Vũng Tàu', 'Xã Xuân Sơn, TP.HCM', 439, 'XA_XUAN_SON'),
('HCM79_X_NGUYEN_DU_BR', 'THPT Nguyễn Du - Bà Rịa - Vũng Tàu', 'Xã Ngãi Giao, TP.HCM', 440, 'XA_NGAI_GIAO'),
('HCM79_X_NGUYEN_TRAI_BR', 'THPT Nguyễn Trãi - Bà Rịa - Vũng Tàu', 'Xã Ngãi Giao, TP.HCM', 441, 'XA_NGAI_GIAO'),
('HCM79_X_TRAN_PHU_BR', 'THPT Trần Phú - Bà Rịa - Vũng Tàu', 'Xã Kim Long, TP.HCM', 442, 'XA_KIM_LONG'),
('HCM79_X_NGO_QUYEN_BR', 'THPT Ngô Quyền - Bà Rịa - Vũng Tàu', 'Xã Nghĩa Thành, TP.HCM', 443, 'XA_NGHIA_THANH'),
('HCM79_X_NGUYEN_BINH_KHIEM', 'THPT Nguyễn Bỉnh Khiêm', 'Phường Tam Long, TP.HCM', 444, 'PX_TAM_LONG'),
('HCM79_X_HOA_HOI', 'THPT Hòa Hội', 'Xã Hòa Hội, TP.HCM', 445, 'XA_HOA_HOI'),
('HCM79_036', 'THPT Nguyễn Hiền', 'Phường Bình Thới, TP.HCM', 446, 'PX_BINH_THOI'),
('HCM79_235', 'THPT Trần Quốc Tuấn', 'Phường Bình Thới, TP.HCM', 447, 'PX_BINH_THOI'),
('HCM79_237', 'THPT Việt Mỹ Anh', 'Phường Bình Thới, TP.HCM', 448, 'PX_BINH_THOI'),
('HCM79_027', 'THPT Nam Kỳ Khởi Nghĩa', 'Phường Minh Phụng, TP.HCM', 449, 'PX_MINH_PHUNG'),
('HCM79_040', 'THPT Nguyễn Hữu Thọ', 'Phường Xóm Chiếu, TP.HCM', 450, 'PX_XOM_CHIEU'),
('HCM79_047', 'THPT Nguyễn Trãi', 'Phường Xóm Chiếu, TP.HCM', 451, 'PX_XOM_CHIEU'),
('HCM79_001', 'THPT chuyên Lê Hồng Phong', 'Phường Chợ Quán, TP.HCM', 452, 'PX_CHO_QUAN');

-- Chuẩn hóa sức chứa mẫu cho kiểm thử; không thay chỉ tiêu theo kỳ tuyển sinh.
UPDATE TRUONG_THPT
SET khaNangTiepNhan = 300 + MOD(CRC32(maTruongTHPT), 201)
WHERE LEFT(maTruongTHPT, 6) = 'HCM79_';
UPDATE TRUONG_THPT SET khaNangTiepNhan = 300 WHERE maTruongTHPT = 'THPT01';
UPDATE TRUONG_THPT SET khaNangTiepNhan = 350 WHERE maTruongTHPT = 'THPT02';
UPDATE TRUONG_THPT SET khaNangTiepNhan = 400 WHERE maTruongTHPT = 'THPT03';
UPDATE TRUONG_THPT SET khaNangTiepNhan = 450 WHERE maTruongTHPT = 'HCM79_227';

INSERT IGNORE INTO NGUOI_DUNG_TRUONG_THPT (maNguoiDung, maTruongTHPT) VALUES
('ND_THPT01', 'THPT01'), ('ND_THPT02', 'THPT02');

INSERT IGNORE INTO KY_THI (maKyThi, tenKyThi, ngayBatDau, ngayKetThuc, trangThai) VALUES
('KT2026', 'Kỳ thi Tuyển sinh lớp 10 THPT năm học 2026–2027', '2026-06-06', '2026-06-07', 'Đang xét tuyển');

INSERT IGNORE INTO KE_HOACH_TUYEN_SINH (maKeHoach, namTuyenSinh, trangThai) VALUES
('KH2026', 2026, 'Đã ban hành');

INSERT IGNORE INTO HE_XET_TUYEN (maHeXetTuyen, tenHeXetTuyen, moTa) VALUES
('HE_THUONG', 'Hệ Thường', 'Xét tuyển lớp 10 công lập đại trà (Toán + Văn + Anh + Ưu tiên)'),
('HE_CHUYEN', 'Hệ Chuyên', 'Xét tuyển lớp 10 chuyên (Toán + Văn + Anh + Môn chuyên x2 + Ưu tiên)');

-- Chỉ tiêu đã phê duyệt (mỗi trường nhận tối đa 2 thí sinh trong bộ dữ liệu mẫu để test kịch bản rớt NV1 -> đậu NV2/NV3)
INSERT IGNORE INTO CHI_TIEU_TUYEN_SINH (maChiTieu, maTruongTHPT, maKeHoach, maHeXetTuyen, soLuongChiTieu, trangThaiPheDuyet) VALUES
('CT01', 'THPT01', 'KH2026', 'HE_THUONG', 2, 'Đã phê duyệt'),
('CT02', 'THPT02', 'KH2026', 'HE_THUONG', 2, 'Đã phê duyệt'),
('CT03', 'THPT03', 'KH2026', 'HE_THUONG', 2, 'Đã phê duyệt');

INSERT IGNORE INTO QUY_TAC_XET_TUYEN (maQuyTac, tenQuyTac, noiDungQuyTac, trangThaiApDung) VALUES
('QT2026', 'Quy tắc xét tuyển lớp 10 năm 2026', '{"congThuc":"Toan*heSoToan + Van*heSoVan + Anh*heSoAnh + MonChuyen*heSoMonChuyen + UuTien","heSoToan":1,"heSoVan":1,"heSoAnh":1,"heSoMonChuyen":2,"diemUuTienToiDa":2,"diemLiet":0,"xetTheoThuTuNV":true}', 'Đang áp dụng');

INSERT IGNORE INTO DOI_TUONG_UU_TIEN (maDoiTuong, tenDoiTuong, mucUuTien) VALUES
('UT00', 'Không ưu tiên', 0.00),
('UT01', 'Con thương binh, bệnh binh', 1.50),
('UT02', 'Dân tộc thiểu số / Vùng khó khăn', 1.00);

INSERT IGNORE INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung) VALUES
('TS01', '079211000001', 'Lê Minh Khôi', '2011-03-15', 'Nam', 'Tân Bình, TP.HCM', 'THCS01', 'ND_TS01'),
('TS02', '079311000002', 'Nguyễn Ngọc Bảo Trân', '2011-07-22', 'Nữ', 'Quận 3, TP.HCM', 'THCS02', 'ND_TS02'),
('TS03', '079211000003', 'Phạm Gia Huy', '2011-01-10', 'Nam', 'Tân Bình, TP.HCM', 'THCS01', 'ND_TS03'),
('TS04', '079311000004', 'Võ Hoàng Yến', '2011-09-05', 'Nữ', 'Phú Nhuận, TP.HCM', 'THCS02', 'ND_TS04'),
('TS05', '079211000005', 'Đặng Quốc Bảo', '2011-11-18', 'Nam', 'Bình Thạnh, TP.HCM', 'THCS01', 'ND_TS05'),
('TS06', '079311000006', 'Hoàng Thảo Vy', '2011-05-30', 'Nữ', 'Gò Vấp, TP.HCM', 'THCS02', 'ND_TS06');

INSERT IGNORE INTO THI_SINH_UU_TIEN (maThiSinh, maDoiTuong) VALUES
('TS01', 'UT00'), ('TS02', 'UT01'), ('TS03', 'UT02'), ('TS04', 'UT00'), ('TS05', 'UT00'), ('TS06', 'UT00');

INSERT IGNORE INTO HO_SO_DU_THI (maHoSo, maThiSinh, maKyThi, ngayLap, trangThai, ngayDuyet, ghiChu) VALUES
('HS01', 'TS01', 'KT2026', '2026-05-10', 'Đã duyệt', '2026-05-12', NULL),
('HS02', 'TS02', 'KT2026', '2026-05-10', 'Đã duyệt', '2026-05-12', NULL),
('HS03', 'TS03', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12', NULL),
('HS04', 'TS04', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12', NULL),
('HS05', 'TS05', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12', NULL),
('HS06', 'TS06', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12', NULL);

-- Nguyện vọng đã xác nhận (TS01, TS02, TS03 cùng đăng ký NV1 THPT01 -> chỉ 2 bạn điểm cao nhất đậu THPT01, bạn thứ 3 rớt xuống NV2 THPT02!)
INSERT IGNORE INTO NGUYEN_VONG (maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan, thoiGianCapNhat) VALUES
('NV01', 'HS01', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 08:30:00', NULL),
('NV02', 'HS01', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 08:30:00', NULL),
('NV03', 'HS02', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 09:00:00', NULL),
('NV04', 'HS02', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 09:00:00', NULL),
('NV05', 'HS03', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 09:15:00', NULL),
('NV06', 'HS03', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 09:15:00', NULL),
('NV07', 'HS04', 'THPT02', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 10:00:00', NULL),
('NV08', 'HS04', 'THPT03', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 10:00:00', NULL),
('NV09', 'HS05', 'THPT03', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 10:20:00', NULL),
('NV10', 'HS06', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 11:00:00', NULL);

INSERT IGNORE INTO DIA_DIEM_THI (maDiaDiem, tenDiaDiem, diaChi, soPhongThi, sucChua, ghiChu) VALUES ('DD01', 'Điểm thi THCS Ngô Sĩ Liên', 'Tân Bình, TP.HCM', 10, 240, NULL);
INSERT IGNORE INTO PHONG_THI (maPhong, maDiaDiem, tenPhong, sucChua, trangThai) VALUES ('P001', 'DD01', 'Phòng 01', 24, 'Sẵn sàng');
INSERT IGNORE INTO MON_THI (maMon, tenMon) VALUES ('MON_TOAN', 'Toán'), ('MON_VAN', 'Ngữ văn'), ('MON_ANH', 'Tiếng Anh');

INSERT IGNORE INTO PHAN_BO_THI_SINH (maPhanBo, maHoSo, maPhong, soBaoDanh, trangThai) VALUES
('PB01', 'HS01', 'P001', '020001', 'Đã phân bổ'),
('PB02', 'HS02', 'P001', '020002', 'Đã phân bổ'),
('PB03', 'HS03', 'P001', '020003', 'Đã phân bổ'),
('PB04', 'HS04', 'P001', '020004', 'Đã phân bổ'),
('PB05', 'HS05', 'P001', '020005', 'Đã phân bổ'),
('PB06', 'HS06', 'P001', '020006', 'Đã phân bổ');

INSERT IGNORE INTO TUI_BAI_THI (maTuiBaiThi, maMon, maPhong, maBi, trangThai) VALUES
('TUI_TOAN', 'MON_TOAN', 'P001', 'BI_T01', 'Đã chấm xong'),
('TUI_VAN',  'MON_VAN',  'P001', 'BI_V01', 'Đã chấm xong'),
('TUI_ANH',  'MON_ANH',  'P001', 'BI_A01', 'Đã chấm xong');

INSERT IGNORE INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai) VALUES
('BT01', 'PB01', 'MON_TOAN', 'TUI_TOAN', 'PH01', 'Đã chấm'), ('BT02', 'PB01', 'MON_VAN', 'TUI_VAN', 'PH02', 'Đã chấm'), ('BT03', 'PB01', 'MON_ANH', 'TUI_ANH', 'PH03', 'Đã chấm'),
('BT04', 'PB02', 'MON_TOAN', 'TUI_TOAN', 'PH04', 'Đã chấm'), ('BT05', 'PB02', 'MON_VAN', 'TUI_VAN', 'PH05', 'Đã chấm'), ('BT06', 'PB02', 'MON_ANH', 'TUI_ANH', 'PH06', 'Đã chấm'),
('BT07', 'PB03', 'MON_TOAN', 'TUI_TOAN', 'PH07', 'Đã chấm'), ('BT08', 'PB03', 'MON_VAN', 'TUI_VAN', 'PH08', 'Đã chấm'), ('BT09', 'PB03', 'MON_ANH', 'TUI_ANH', 'PH09', 'Đã chấm'),
('BT10', 'PB04', 'MON_TOAN', 'TUI_TOAN', 'PH10', 'Đã chấm'), ('BT11', 'PB04', 'MON_VAN', 'TUI_VAN', 'PH11', 'Đã chấm'), ('BT12', 'PB04', 'MON_ANH', 'TUI_ANH', 'PH12', 'Đã chấm'),
('BT13', 'PB05', 'MON_TOAN', 'TUI_TOAN', 'PH13', 'Đã chấm'), ('BT14', 'PB05', 'MON_VAN', 'TUI_VAN', 'PH14', 'Đã chấm'), ('BT15', 'PB05', 'MON_ANH', 'TUI_ANH', 'PH15', 'Đã chấm'),
('BT16', 'PB06', 'MON_TOAN', 'TUI_TOAN', 'PH16', 'Đã chấm'), ('BT17', 'PB06', 'MON_VAN', 'TUI_VAN', 'PH17', 'Đã chấm'), ('BT18', 'PB06', 'MON_ANH', 'TUI_ANH', 'PH18', 'Đã chấm');

INSERT IGNORE INTO DIEM_THI (maDiemThi, maBaiThi, diem, trangThai, nguoiCapNhat, thoiGianCapNhat, thoiGianChot) VALUES
('DT01', 'BT01', 9.25, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT02', 'BT02', 8.50, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT03', 'BT03', 9.50, 'Đã chốt', 'ND_SO01', NOW(), NOW()),
('DT04', 'BT04', 8.75, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT05', 'BT05', 8.25, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT06', 'BT06', 8.50, 'Đã chốt', 'ND_SO01', NOW(), NOW()),
('DT07', 'BT07', 8.00, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT08', 'BT08', 7.75, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT09', 'BT09', 8.00, 'Đã chốt', 'ND_SO01', NOW(), NOW()),
('DT10', 'BT10', 7.50, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT11', 'BT11', 7.50, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT12', 'BT12', 7.25, 'Đã chốt', 'ND_SO01', NOW(), NOW()),
('DT13', 'BT13', 7.00, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT14', 'BT14', 6.75, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT15', 'BT15', 7.25, 'Đã chốt', 'ND_SO01', NOW(), NOW()),
('DT16', 'BT16', 5.00, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT17', 'BT17', 5.25, 'Đã chốt', 'ND_SO01', NOW(), NOW()), ('DT18', 'BT18', 4.75, 'Đã chốt', 'ND_SO01', NOW(), NOW());

-- Bù danh sách trường còn thiếu khi đồng bộ CSDL đã có kết quả duyệt từ trước.
INSERT IGNORE INTO DANH_SACH_TRUNG_TUYEN (maDanhSach, maTruongTHPT, maKyThi, trangThaiTiepNhan)
SELECT CONCAT('DS', LPAD(FLOOR(RAND() * 100000000), 8, '0')),
       kq.maTruongTrungTuyen, hs.maKyThi, 'Chưa tiếp nhận'
FROM KET_QUA_XET_TUYEN kq
JOIN HO_SO_DU_THI hs ON hs.maHoSo=kq.maHoSo
WHERE kq.ketQua='Trúng tuyển' AND kq.trangThai='Đã phê duyệt'
GROUP BY kq.maTruongTrungTuyen, hs.maKyThi;

INSERT IGNORE INTO CHI_TIET_DS_TRUNG_TUYEN (maDanhSach, maKetQua)
SELECT ds.maDanhSach, kq.maKetQua
FROM DANH_SACH_TRUNG_TUYEN ds
JOIN HO_SO_DU_THI hs ON hs.maKyThi=ds.maKyThi
JOIN KET_QUA_XET_TUYEN kq ON kq.maHoSo=hs.maHoSo AND kq.maTruongTrungTuyen=ds.maTruongTHPT
WHERE kq.ketQua='Trúng tuyển' AND kq.trangThai='Đã phê duyệt';
-- ============================================================================
-- MODULE 1: HỒ SƠ & NGUYỆN VỌNG - BỔ SUNG SCHEMA & DỮ LIỆU MẪU
-- Phần này được cài cùng các module khác qua database/tuyen_sinh_10.sql.
-- ============================================================================
USE tuyen_sinh_10;

-- 1. Bổ sung vai trò Trường THCS và quyền hạn Module 1
INSERT IGNORE INTO VAI_TRO (maVaiTro, tenVaiTro, moTa) VALUES
('VT_THCS', 'Cán bộ Trường THCS', 'Lập hồ sơ dự thi và cấp tài khoản cho học sinh lớp 9');

INSERT IGNORE INTO QUYEN (maQuyen, tenQuyen, moTa) VALUES
('Q_PB_CT',  'Phân bổ chỉ tiêu tuyển sinh', 'Thiết lập và phê duyệt chỉ tiêu tuyển sinh cho trường THPT'),
('Q_LAP_HS', 'Lập hồ sơ dự thi',           'Nhập danh sách học sinh từ Excel và lập hồ sơ dự thi'),
('Q_DK_NV',  'Đăng ký nguyện vọng',         'Đăng ký và xác nhận nguyện vọng dự tuyển'),
('Q_CN_NV',  'Cập nhật nguyện vọng',        'Điều chỉnh nguyện vọng trong thời hạn cổng mở');

INSERT IGNORE INTO VAI_TRO_QUYEN (maVaiTro, maQuyen) VALUES
('VT_SO',   'Q_PB_CT'),
('VT_THCS', 'Q_LAP_HS'),
('VT_TS',   'Q_DK_NV'),
('VT_TS',   'Q_CN_NV');

-- 2. Gán cán bộ Trường THCS vào trường phụ trách
CREATE TABLE IF NOT EXISTS NGUOI_DUNG_TRUONG_THCS (
    maNguoiDung VARCHAR(20) PRIMARY KEY,
    maTruongTHCS VARCHAR(20) COLLATE utf8mb4_general_ci NOT NULL,
    CONSTRAINT fk_ndthcs_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_ndthcs_thcs FOREIGN KEY (maTruongTHCS) REFERENCES TRUONG_THCS(maTruongTHCS)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 3. Bổ sung Hệ Tích Hợp vào HE_XET_TUYEN (đủ 3 loại hình: Thường, Chuyên, Tích hợp)
INSERT IGNORE INTO HE_XET_TUYEN (maHeXetTuyen, tenHeXetTuyen, moTa) VALUES
('HE_TICHHOP', 'Hệ Tích Hợp', 'Xét tuyển lớp 10 chương trình tiếng Anh tích hợp');

-- 4. Bổ sung cấu hình trạng thái cổng & thời hạn cho KE_HOACH_TUYEN_SINH (tương thích MariaDB 10.4+)
ALTER TABLE KE_HOACH_TUYEN_SINH
    ADD COLUMN IF NOT EXISTS trangThaiCongHoSo VARCHAR(30) NOT NULL DEFAULT 'Đang mở',
    ADD COLUMN IF NOT EXISTS trangThaiCongNguyenVong VARCHAR(30) NOT NULL DEFAULT 'Đang mở',
    ADD COLUMN IF NOT EXISTS hanChotNguyenVong DATETIME NULL;

UPDATE KE_HOACH_TUYEN_SINH
SET trangThaiCongHoSo = COALESCE(NULLIF(trangThaiCongHoSo, ''), 'Đang mở'),
    trangThaiCongNguyenVong = COALESCE(NULLIF(trangThaiCongNguyenVong, ''), 'Đang mở'),
    hanChotNguyenVong = COALESCE(hanChotNguyenVong, '2027-06-30 23:59:59')
WHERE maKeHoach = 'KH2026';

INSERT IGNORE INTO KE_HOACH_TUYEN_SINH (maKeHoach, namTuyenSinh, trangThai, trangThaiCongHoSo, trangThaiCongNguyenVong, hanChotNguyenVong) VALUES
('KH2027', 2027, 'Dự kiến', 'Đang mở', 'Đang mở', '2027-06-30 23:59:59');

-- Chỉ tiêu KH2027 mẫu cho mọi trường trừ bốn trường để người dùng tự cấu hình.
DELETE FROM CHI_TIEU_TUYEN_SINH
WHERE maKeHoach = 'KH2027'
  AND maTruongTHPT IN ('THPT01', 'THPT02', 'THPT03', 'HCM79_227');

UPDATE CHI_TIEU_TUYEN_SINH ct
JOIN TRUONG_THPT thpt ON thpt.maTruongTHPT = ct.maTruongTHPT
SET ct.soLuongChiTieu = thpt.khaNangTiepNhan,
    ct.trangThaiPheDuyet = 'Đã phê duyệt'
WHERE ct.maKeHoach = 'KH2027'
  AND ct.maHeXetTuyen = 'HE_THUONG'
  AND ct.maTruongTHPT NOT IN ('THPT01', 'THPT02', 'THPT03', 'HCM79_227');

INSERT INTO CHI_TIEU_TUYEN_SINH (maChiTieu, maTruongTHPT, maKeHoach, maHeXetTuyen, soLuongChiTieu, trangThaiPheDuyet)
SELECT CONCAT('CT27_', LEFT(MD5(thpt.maTruongTHPT), 12)), thpt.maTruongTHPT, 'KH2027', 'HE_THUONG', thpt.khaNangTiepNhan, 'Đã phê duyệt'
FROM TRUONG_THPT thpt
WHERE thpt.maTruongTHPT NOT IN ('THPT01', 'THPT02', 'THPT03', 'HCM79_227')
  AND NOT EXISTS (
      SELECT 1 FROM CHI_TIEU_TUYEN_SINH ct
      WHERE ct.maKeHoach = 'KH2027'
        AND ct.maTruongTHPT = thpt.maTruongTHPT
        AND ct.maHeXetTuyen = 'HE_THUONG'
  );

-- 5. Tài khoản mẫu Cán bộ Trường THCS (mật khẩu mặc định: Demo@2027)
INSERT IGNORE INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_THCS01', 'canbo_thcs', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Hồ sơ THCS Ngô Sĩ Liên', 'Hoạt động', 0),
('ND_THCS02', 'thcs_lequydon', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Hồ sơ THCS Lê Quý Đôn', 'Hoạt động', 0);

INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_THCS01', 'VT_THCS'),
('ND_THCS02', 'VT_THCS');

INSERT IGNORE INTO NGUOI_DUNG_TRUONG_THCS (maNguoiDung, maTruongTHCS) VALUES
('ND_THCS01', 'THCS01'),
('ND_THCS02', 'THCS02');

-- 6. Bổ sung kết quả học tập THCS mẫu cho các thí sinh hiện có
INSERT IGNORE INTO KET_QUA_HOC_TAP (maKetQuaHocTap, maThiSinh, namHoc, diemHocTap, xepLoai) VALUES
('KQHT01', 'TS01', '2025-2026', 9.10, 'Giỏi'),
('KQHT02', 'TS02', '2025-2026', 8.85, 'Giỏi'),
('KQHT03', 'TS03', '2025-2026', 8.40, 'Giỏi'),
('KQHT04', 'TS04', '2025-2026', 7.90, 'Khá'),
('KQHT05', 'TS05', '2025-2026', 7.50, 'Khá'),
('KQHT06', 'TS06', '2025-2026', 6.80, 'Khá');
-- ============================================================================
-- MODULE 2: TỔ CHỨC KỲ THI - BỔ SUNG SCHEMA & DỮ LIỆU MẪU
-- Phần này được cài cùng các module khác qua database/tuyen_sinh_10.sql.
-- Tương thích MySQL 8.0+ / MariaDB 10.4+ (XAMPP)
-- ============================================================================
USE tuyen_sinh_10;

SET NAMES utf8mb4;

-- 1. HỘI ĐỒNG RA ĐỀ THI
CREATE TABLE IF NOT EXISTS HOI_DONG_RA_DE_THI (
    maHoiDong VARCHAR(20) PRIMARY KEY,
    maKyThi VARCHAR(20) NULL,
    tenHoiDong VARCHAR(150) NOT NULL,
    maMon VARCHAR(20) NOT NULL,
    thoiGianThanhLap DATE NOT NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_hdrd_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi),
    CONSTRAINT fk_hdrd_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 2. NHÂN SỰ (GIÁM THỊ COI THI & CÁN BỘ RA ĐỀ)
CREATE TABLE IF NOT EXISTS NHAN_SU (
    maNhanSu VARCHAR(20) PRIMARY KEY,
    hoTen VARCHAR(100) NOT NULL,
    ngaySinh DATE NULL,
    soDienThoai VARCHAR(15) NULL,
    email VARCHAR(100) NULL,
    loaiNhanSu VARCHAR(30) NOT NULL DEFAULT 'Giám thị',
    chuyenMon VARCHAR(100) NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Chưa phân công'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Chuẩn hóa bảng có thể đã được tạo bởi lần import lỗi trước đó.
ALTER TABLE NHAN_SU CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 3. PHÂN CÔNG CÁN BỘ RA ĐỀ
CREATE TABLE IF NOT EXISTS PHAN_CONG_RA_DE (
    maPhanCong VARCHAR(20) PRIMARY KEY,
    maHoiDong VARCHAR(20) NOT NULL,
    maNhanSu VARCHAR(20) NOT NULL,
    vaiTro VARCHAR(50) NOT NULL,
    CONSTRAINT uq_pcrd_hd_ns UNIQUE (maHoiDong, maNhanSu),
    CONSTRAINT fk_pcrd_hd FOREIGN KEY (maHoiDong) REFERENCES HOI_DONG_RA_DE_THI(maHoiDong),
    CONSTRAINT fk_pcrd_ns FOREIGN KEY (maNhanSu) REFERENCES NHAN_SU(maNhanSu)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 4. CA THI
CREATE TABLE IF NOT EXISTS CA_THI (
    maCaThi VARCHAR(20) PRIMARY KEY,
    maKyThi VARCHAR(20) NOT NULL,
    maMon VARCHAR(20) NULL,
    tenCa VARCHAR(100) NOT NULL,
    thoiGianBatDau DATETIME NOT NULL,
    thoiGianKetThuc DATETIME NOT NULL,
    CONSTRAINT chk_ct_thoigian CHECK (thoiGianKetThuc > thoiGianBatDau),
    CONSTRAINT fk_ct_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi),
    CONSTRAINT fk_ct_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 5. PHÂN CÔNG NHÂN SỰ COI THI
CREATE TABLE IF NOT EXISTS PHAN_CONG_COI_THI (
    maPhanCong VARCHAR(20) PRIMARY KEY,
    maKyThi VARCHAR(20) NOT NULL,
    maDiaDiem VARCHAR(20) NOT NULL,
    maCaThi VARCHAR(20) NOT NULL,
    maPhong VARCHAR(20) NOT NULL,
    maNhanSu VARCHAR(20) NOT NULL,
    vaiTro VARCHAR(30) NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Đã phân công',
    CONSTRAINT uq_pcct_ca_phong_vaitro UNIQUE (maCaThi, maPhong, vaiTro),
    CONSTRAINT uq_pcct_ca_nhansu UNIQUE (maCaThi, maNhanSu),
    CONSTRAINT fk_pcct_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi),
    CONSTRAINT fk_pcct_dd FOREIGN KEY (maDiaDiem) REFERENCES DIA_DIEM_THI(maDiaDiem),
    CONSTRAINT fk_pcct_ca FOREIGN KEY (maCaThi) REFERENCES CA_THI(maCaThi),
    CONSTRAINT fk_pcct_pt FOREIGN KEY (maPhong) REFERENCES PHONG_THI(maPhong),
    CONSTRAINT fk_pcct_ns FOREIGN KEY (maNhanSu) REFERENCES NHAN_SU(maNhanSu)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================================
-- DỮ LIỆU MẪU BỔ SUNG CHO MODULE 2 (KHÔNG ẢNH HƯỞNG KỊCH BẢN TEST MODULE 5)
-- ============================================================================

-- Kỳ thi chuẩn bị năm 2027 để kiểm thử Phân bổ thí sinh & Phân công coi thi ngay
INSERT IGNORE INTO KY_THI (maKyThi, tenKyThi, ngayBatDau, ngayKetThuc, trangThai) VALUES
('KT2027', 'Kỳ thi Tuyển sinh lớp 10 THPT năm học 2027–2028', '2027-06-05', '2027-06-06', 'Đang chuẩn bị');

-- Bổ sung trường THCS
INSERT IGNORE INTO TRUONG_THCS (maTruongTHCS, tenTruong, diaChi) VALUES
('THCS03', 'THCS Trần Hưng Đạo', 'Quận 5, TP.HCM'),
('THCS04', 'THCS Võ Trường Toản', 'Quận 10, TP.HCM'),
('THCS05', 'THCS Nguyễn Văn Cừ', 'Quận 7, TP.HCM');

-- Bổ sung địa điểm thi và phòng thi (DD03 giữ trống để test xóa địa điểm chưa sử dụng)
INSERT IGNORE INTO DIA_DIEM_THI (maDiaDiem, tenDiaDiem, diaChi, soPhongThi, sucChua, ghiChu) VALUES
('DD02', 'Điểm thi THPT Bùi Thị Xuân', '73 Bùi Thị Xuân, Quận 1, TP.HCM', 4, 96, 'Điểm thi khu vực trung tâm'),
('DD03', 'Điểm thi THPT Marie Curie', '159 Nam Kỳ Khởi Nghĩa, Quận 3, TP.HCM', 3, 72, 'Điểm thi dự phòng');

INSERT IGNORE INTO PHONG_THI (maPhong, maDiaDiem, tenPhong, sucChua, trangThai) VALUES
('P002', 'DD01', 'Phòng 02', 24, 'Sẵn sàng'),
('P003', 'DD01', 'Phòng 03', 24, 'Sẵn sàng'),
('P004', 'DD02', 'Phòng 01', 24, 'Sẵn sàng'),
('P005', 'DD02', 'Phòng 02', 24, 'Sẵn sàng'),
('P006', 'DD02', 'Phòng 03', 24, 'Sẵn sàng'),
('P007', 'DD02', 'Phòng 04', 24, 'Sẵn sàng'),
('P008', 'DD03', 'Phòng 01', 24, 'Sẵn sàng'),
('P009', 'DD03', 'Phòng 02', 24, 'Sẵn sàng'),
('P010', 'DD03', 'Phòng 03', 24, 'Sẵn sàng');

-- Ca thi cho KT2026 & KT2027
INSERT IGNORE INTO CA_THI (maCaThi, maKyThi, maMon, tenCa, thoiGianBatDau, thoiGianKetThuc) VALUES
('CA01', 'KT2026', 'MON_VAN',  'Ca 1 - Ngữ văn (Sáng 06/06/2026)',   '2026-06-06 08:00:00', '2026-06-06 10:00:00'),
('CA02', 'KT2026', 'MON_ANH',  'Ca 2 - Tiếng Anh (Chiều 06/06/2026)', '2026-06-06 14:00:00', '2026-06-06 15:30:00'),
('CA03', 'KT2026', 'MON_TOAN', 'Ca 3 - Toán (Sáng 07/06/2026)',      '2026-06-07 08:00:00', '2026-06-07 10:00:00'),
('CA04', 'KT2027', 'MON_VAN',  'Ca 1 - Ngữ văn (Sáng 05/06/2027)',   '2027-06-05 08:00:00', '2027-06-05 10:00:00'),
('CA05', 'KT2027', 'MON_ANH',  'Ca 2 - Tiếng Anh (Chiều 05/06/2027)', '2027-06-05 14:00:00', '2027-06-05 15:30:00'),
('CA06', 'KT2027', 'MON_TOAN', 'Ca 3 - Toán (Sáng 06/06/2027)',      '2027-06-06 08:00:00', '2027-06-06 10:00:00');

-- Nhân sự (Giám thị & Cán bộ ra đề)
INSERT IGNORE INTO NHAN_SU (maNhanSu, hoTen, ngaySinh, soDienThoai, email, loaiNhanSu, chuyenMon, trangThai) VALUES
('NS01', 'Nguyễn Văn Minh',  '1985-03-15', '0901234561', 'minh.nv@sgddt.edu.vn',  'Giám thị',     'Toán',     'Đã phân công'),
('NS02', 'Trần Thị Hoa',     '1988-07-20', '0901234562', 'hoa.tt@sgddt.edu.vn',   'Giám thị',     'Ngữ văn',  'Đã phân công'),
('NS03', 'Lê Hoàng Nam',     '1982-11-10', '0901234563', 'nam.lh@sgddt.edu.vn',   'Giám thị',     'Tiếng Anh','Chưa phân công'),
('NS04', 'Phạm Thị Lan',     '1990-05-25', '0901234564', 'lan.pt@sgddt.edu.vn',   'Giám thị',     'Vật lý',   'Chưa phân công'),
('NS05', 'Võ Quốc Huy',      '1987-09-12', '0901234565', 'huy.vq@sgddt.edu.vn',   'Giám thị',     'Hóa học',  'Chưa phân công'),
('NS06', 'Đặng Thị Mai',     '1986-01-18', '0901234566', 'mai.dt@sgddt.edu.vn',   'Giám thị',     'Sinh học', 'Chưa phân công'),
('NS07', 'Nguyễn Thị Ngọc',  '1989-04-22', '0901234567', 'ngoc.nt@sgddt.edu.vn',  'Giám thị',     'Lịch sử',  'Chưa phân công'),
('NS08', 'Trần Quốc Bảo',    '1984-08-30', '0901234568', 'bao.tq@sgddt.edu.vn',   'Giám thị',     'Địa lý',   'Chưa phân công'),
('NS09', 'PGS.TS. Phạm Minh Tuấn', '1978-02-14', '0912345001', 'tuan.pm@sgddt.edu.vn', 'Cán bộ ra đề', 'Toán',      'Đang hoạt động'),
('NS10', 'TS. Lê Thu Hà',          '1980-06-19', '0912345002', 'ha.lt@sgddt.edu.vn',   'Cán bộ ra đề', 'Ngữ văn',   'Đang hoạt động'),
('NS11', 'ThS. Huỳnh Thanh Phong', '1983-09-08', '0912345003', 'phong.ht@sgddt.edu.vn','Cán bộ ra đề', 'Tiếng Anh', 'Đang hoạt động'),
('NS12', 'ThS. Nguyễn Thị Kim Chi','1981-12-11', '0912345004', 'chi.ntk@sgddt.edu.vn', 'Cả hai',       'Toán',      'Chưa phân công');

-- Hội đồng ra đề thi (HD03 chưa phân công để kiểm thử xóa hội đồng chưa sử dụng)
INSERT IGNORE INTO HOI_DONG_RA_DE_THI (maHoiDong, maKyThi, tenHoiDong, maMon, thoiGianThanhLap, ghiChu) VALUES
('HD01', 'KT2027', 'Hội đồng ra đề môn Toán 2027',      'MON_TOAN', '2027-03-01', 'Phụ trách đề thi Toán tuyển sinh 10'),
('HD02', 'KT2027', 'Hội đồng ra đề môn Ngữ văn 2027',   'MON_VAN',  '2027-03-02', 'Phụ trách đề thi Ngữ văn tuyển sinh 10'),
('HD03', 'KT2027', 'Hội đồng ra đề môn Tiếng Anh 2027', 'MON_ANH',  '2027-03-03', 'Hội đồng dự kiến chưa phân công');

INSERT IGNORE INTO PHAN_CONG_RA_DE (maPhanCong, maHoiDong, maNhanSu, vaiTro) VALUES
('PCRD01', 'HD01', 'NS09', 'Chủ tịch hội đồng'),
('PCRD02', 'HD01', 'NS12', 'Cán bộ ra đề'),
('PCRD03', 'HD02', 'NS10', 'Chủ tịch hội đồng');

-- Phân công coi thi mẫu cho CA01 tại DD01/P001
INSERT IGNORE INTO PHAN_CONG_COI_THI (maPhanCong, maKyThi, maDiaDiem, maCaThi, maPhong, maNhanSu, vaiTro, trangThai) VALUES
('PCCT01', 'KT2026', 'DD01', 'CA01', 'P001', 'NS01', 'Giám thị 1', 'Đã phân công'),
('PCCT02', 'KT2026', 'DD01', 'CA01', 'P001', 'NS02', 'Giám thị 2', 'Đã phân công');

-- Bổ sung 12 thí sinh & hồ sơ dự thi KT2027 (chưa phân bổ vào phòng thi) để test Phân bổ thí sinh
INSERT IGNORE INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_TS07', 'ts007', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trần Minh Quân',   'Hoạt động', 0),
('ND_TS08', 'ts008', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Nguyễn Thảo Nhi',  'Hoạt động', 0),
('ND_TS09', 'ts009', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Lê Hoàng Phúc',    'Hoạt động', 0),
('ND_TS10', 'ts010', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phạm Ngọc Hân',    'Hoạt động', 0),
('ND_TS11', 'ts011', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Bùi Đức Anh',      'Hoạt động', 0),
('ND_TS12', 'ts012', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Đỗ Khánh Linh',    'Hoạt động', 0),
('ND_TS13', 'ts013', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Vũ Tuấn Kiệt',     'Hoạt động', 0),
('ND_TS14', 'ts014', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Ngô Bảo Ngọc',     'Hoạt động', 0),
('ND_TS15', 'ts015', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Huỳnh Gia Hưng',   'Hoạt động', 0),
('ND_TS16', 'ts016', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Dương Phương Anh', 'Hoạt động', 0),
('ND_TS17', 'ts017', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trương Quang Huy', 'Hoạt động', 0),
('ND_TS18', 'ts018', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phan Minh Thư',    'Hoạt động', 0);

INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_TS07', 'VT_TS'), ('ND_TS08', 'VT_TS'), ('ND_TS09', 'VT_TS'), ('ND_TS10', 'VT_TS'),
('ND_TS11', 'VT_TS'), ('ND_TS12', 'VT_TS'), ('ND_TS13', 'VT_TS'), ('ND_TS14', 'VT_TS'),
('ND_TS15', 'VT_TS'), ('ND_TS16', 'VT_TS'), ('ND_TS17', 'VT_TS'), ('ND_TS18', 'VT_TS');

INSERT IGNORE INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung) VALUES
('TS07', '079212000007', 'Trần Minh Quân',   '2012-02-14', 'Nam', 'Tân Bình, TP.HCM',  'THCS01', 'ND_TS07'),
('TS08', '079312000008', 'Nguyễn Thảo Nhi',  '2012-04-20', 'Nữ',  'Tân Bình, TP.HCM',  'THCS01', 'ND_TS08'),
('TS09', '079212000009', 'Lê Hoàng Phúc',    '2012-06-10', 'Nam', 'Quận 3, TP.HCM',    'THCS02', 'ND_TS09'),
('TS10', '079312000010', 'Phạm Ngọc Hân',    '2012-08-25', 'Nữ',  'Quận 3, TP.HCM',    'THCS02', 'ND_TS10'),
('TS11', '079212000011', 'Bùi Đức Anh',      '2012-01-12', 'Nam', 'Quận 5, TP.HCM',    'THCS03', 'ND_TS11'),
('TS12', '079312000012', 'Đỗ Khánh Linh',    '2012-03-18', 'Nữ',  'Quận 5, TP.HCM',    'THCS03', 'ND_TS12'),
('TS13', '079212000013', 'Vũ Tuấn Kiệt',     '2012-05-22', 'Nam', 'Quận 5, TP.HCM',    'THCS03', 'ND_TS13'),
('TS14', '079312000014', 'Ngô Bảo Ngọc',     '2012-07-30', 'Nữ',  'Quận 10, TP.HCM',   'THCS04', 'ND_TS14'),
('TS15', '079212000015', 'Huỳnh Gia Hưng',   '2012-09-14', 'Nam', 'Quận 10, TP.HCM',   'THCS04', 'ND_TS15'),
('TS16', '079312000016', 'Dương Phương Anh', '2012-11-05', 'Nữ',  'Quận 7, TP.HCM',    'THCS05', 'ND_TS16'),
('TS17', '079212000017', 'Trương Quang Huy', '2012-10-19', 'Nam', 'Quận 7, TP.HCM',    'THCS05', 'ND_TS17'),
('TS18', '079312000018', 'Phan Minh Thư',    '2012-12-01', 'Nữ',  'Quận 7, TP.HCM',    'THCS05', 'ND_TS18');

INSERT IGNORE INTO HO_SO_DU_THI (maHoSo, maThiSinh, maKyThi, ngayLap, trangThai, ngayDuyet, ghiChu) VALUES
('HS07', 'TS07', 'KT2027', '2027-05-10', 'Đã duyệt', '2027-05-12', NULL),
('HS08', 'TS08', 'KT2027', '2027-05-10', 'Đã duyệt', '2027-05-12', NULL),
('HS09', 'TS09', 'KT2027', '2027-05-10', 'Đã duyệt', '2027-05-12', NULL),
('HS10', 'TS10', 'KT2027', '2027-05-10', 'Đã duyệt', '2027-05-12', NULL),
('HS11', 'TS11', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12', NULL),
('HS12', 'TS12', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12', NULL),
('HS13', 'TS13', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12', NULL),
('HS14', 'TS14', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12', NULL),
('HS15', 'TS15', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12', NULL),
('HS16', 'TS16', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12', NULL),
('HS17', 'TS17', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12', NULL),
('HS18', 'TS18', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12', NULL);
-- ============================================================================
-- MODULE 3: CÔNG TÁC CHẤM THI - BỔ SUNG SCHEMA & DỮ LIỆU MẪU
-- Phần này được cài cùng các module khác qua database/tuyen_sinh_10.sql.
-- ============================================================================
SET NAMES utf8mb4;
USE tuyen_sinh_10;

CREATE TABLE IF NOT EXISTS CAN_BO_CHAM_THI (
    maCBCT VARCHAR(20) PRIMARY KEY,
    hoTen VARCHAR(100) NOT NULL,
    donVi VARCHAR(150) NOT NULL,
    maMon VARCHAR(20) NOT NULL,
    vaiTro VARCHAR(50) NOT NULL DEFAULT '',
    trinhDo VARCHAR(50) NOT NULL DEFAULT '',
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Khả dụng'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS PHAN_CONG_CHAM_THI (
    maPhanCong INT AUTO_INCREMENT PRIMARY KEY,
    maTuiBaiThi VARCHAR(20) NOT NULL UNIQUE,
    maCBCT1 VARCHAR(20) NOT NULL,
    maCBCT2 VARCHAR(20) NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Đã phân công',
    quyenNhapDiem TINYINT NOT NULL DEFAULT 1,
    nguoiThucHien VARCHAR(20) NOT NULL,
    thoiGianPhanCong DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- ===================== DỮ LIỆU TEST MODULE 3 =====================
-- Kỳ thi riêng (KT_TEST3) để không ảnh hưởng xét tuyển của Module 5.
INSERT IGNORE INTO KY_THI (maKyThi, tenKyThi, ngayBatDau, ngayKetThuc, trangThai) VALUES
('KT_TEST3', 'Dữ liệu test chấm thi', '2025-06-01', '2025-06-02', 'Đã kết thúc');

INSERT IGNORE INTO DIA_DIEM_THI (maDiaDiem, tenDiaDiem, diaChi, soPhongThi, sucChua, ghiChu) VALUES
('DD_M3', 'Điểm thi test Module 3', 'TP.HCM', 2, 48, NULL);

INSERT IGNORE INTO PHONG_THI (maPhong, maDiaDiem, tenPhong, sucChua, trangThai) VALUES
('P_M3A', 'DD_M3', 'Phòng 01', 24, 'Sẵn sàng'),
('P_M3B', 'DD_M3', 'Phòng 02', 24, 'Sẵn sàng');

INSERT IGNORE INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_M301', 'm3_ts01', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Nguyễn Minh Anh', 'Hoạt động', 0),
('ND_M302', 'm3_ts02', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trần Quốc Bình', 'Hoạt động', 0),
('ND_M303', 'm3_ts03', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Lê Thị Chi', 'Hoạt động', 0),
('ND_M304', 'm3_ts04', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phạm Đức Dũng', 'Hoạt động', 0),
('ND_M305', 'm3_ts05', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Võ Ngọc Hà', 'Hoạt động', 0),
('ND_M306', 'm3_ts06', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Đặng Gia Khang', 'Hoạt động', 0),
('ND_M307', 'm3_ts07', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Bùi Thanh Lam', 'Hoạt động', 0),
('ND_M308', 'm3_ts08', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Hoàng Nhật Minh', 'Hoạt động', 0),
('ND_M309', 'm3_ts09', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Ngô Bảo Ngọc', 'Hoạt động', 0),
('ND_M310', 'm3_ts10', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Đỗ Tấn Phát', 'Hoạt động', 0),
('ND_M311', 'm3_ts11', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Huỳnh Như Quỳnh', 'Hoạt động', 0),
('ND_M312', 'm3_ts12', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phan Văn Sơn', 'Hoạt động', 0);

INSERT IGNORE INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung) VALUES
('TSM301', '079333000001', 'Nguyễn Minh Anh', '2011-04-12', 'Nam', 'TP.HCM', 'THCS01', 'ND_M301'),
('TSM302', '079333000002', 'Trần Quốc Bình', '2011-04-12', 'Nữ', 'TP.HCM', 'THCS01', 'ND_M302'),
('TSM303', '079333000003', 'Lê Thị Chi', '2011-04-12', 'Nam', 'TP.HCM', 'THCS01', 'ND_M303'),
('TSM304', '079333000004', 'Phạm Đức Dũng', '2011-04-12', 'Nữ', 'TP.HCM', 'THCS01', 'ND_M304'),
('TSM305', '079333000005', 'Võ Ngọc Hà', '2011-04-12', 'Nam', 'TP.HCM', 'THCS01', 'ND_M305'),
('TSM306', '079333000006', 'Đặng Gia Khang', '2011-04-12', 'Nữ', 'TP.HCM', 'THCS01', 'ND_M306'),
('TSM307', '079333000007', 'Bùi Thanh Lam', '2011-04-12', 'Nam', 'TP.HCM', 'THCS01', 'ND_M307'),
('TSM308', '079333000008', 'Hoàng Nhật Minh', '2011-04-12', 'Nữ', 'TP.HCM', 'THCS01', 'ND_M308'),
('TSM309', '079333000009', 'Ngô Bảo Ngọc', '2011-04-12', 'Nam', 'TP.HCM', 'THCS01', 'ND_M309'),
('TSM310', '079333000010', 'Đỗ Tấn Phát', '2011-04-12', 'Nữ', 'TP.HCM', 'THCS01', 'ND_M310'),
('TSM311', '079333000011', 'Huỳnh Như Quỳnh', '2011-04-12', 'Nam', 'TP.HCM', 'THCS01', 'ND_M311'),
('TSM312', '079333000012', 'Phan Văn Sơn', '2011-04-12', 'Nữ', 'TP.HCM', 'THCS01', 'ND_M312');

INSERT IGNORE INTO HO_SO_DU_THI (maHoSo, maThiSinh, maKyThi, ngayLap, trangThai) VALUES
('HSM301', 'TSM301', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM302', 'TSM302', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM303', 'TSM303', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM304', 'TSM304', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM305', 'TSM305', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM306', 'TSM306', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM307', 'TSM307', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM308', 'TSM308', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM309', 'TSM309', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM310', 'TSM310', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM311', 'TSM311', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM312', 'TSM312', 'KT_TEST3', '2025-05-01', 'Đã duyệt');

INSERT IGNORE INTO PHAN_BO_THI_SINH (maPhanBo, maHoSo, maPhong, soBaoDanh, trangThai) VALUES
('PBM301', 'HSM301', 'P_M3A', '930001', 'Đã phân bổ'),
('PBM302', 'HSM302', 'P_M3A', '930002', 'Đã phân bổ'),
('PBM303', 'HSM303', 'P_M3A', '930003', 'Đã phân bổ'),
('PBM304', 'HSM304', 'P_M3A', '930004', 'Đã phân bổ'),
('PBM305', 'HSM305', 'P_M3A', '930005', 'Đã phân bổ'),
('PBM306', 'HSM306', 'P_M3A', '930006', 'Đã phân bổ'),
('PBM307', 'HSM307', 'P_M3B', '930007', 'Đã phân bổ'),
('PBM308', 'HSM308', 'P_M3B', '930008', 'Đã phân bổ'),
('PBM309', 'HSM309', 'P_M3B', '930009', 'Đã phân bổ'),
('PBM310', 'HSM310', 'P_M3B', '930010', 'Đã phân bổ'),
('PBM311', 'HSM311', 'P_M3B', '930011', 'Đã phân bổ'),
('PBM312', 'HSM312', 'P_M3B', '930012', 'Đã phân bổ');

INSERT IGNORE INTO TUI_BAI_THI (maTuiBaiThi, maMon, maPhong, maBi, trangThai) VALUES
('TUI3_TA', 'MON_TOAN', 'P_M3A', '', 'Chờ chấm'),
('TUI3_TB', 'MON_TOAN', 'P_M3B', '', 'Chờ chấm'),
('TUI3_VA', 'MON_VAN', 'P_M3A', '', 'Chờ chấm'),
('TUI3_VB', 'MON_VAN', 'P_M3B', '', 'Chờ chấm'),
('TUI3_AA', 'MON_ANH', 'P_M3A', '', 'Chờ chấm'),
('TUI3_AB', 'MON_ANH', 'P_M3B', '', 'Chờ chấm');

INSERT IGNORE INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai) VALUES
('BM3T01', 'PBM301', 'MON_TOAN', 'TUI3_TA', NULL, 'Chờ làm phách'),
('BM3T02', 'PBM302', 'MON_TOAN', 'TUI3_TA', NULL, 'Chờ làm phách'),
('BM3T03', 'PBM303', 'MON_TOAN', 'TUI3_TA', NULL, 'Chờ làm phách'),
('BM3T04', 'PBM304', 'MON_TOAN', 'TUI3_TA', NULL, 'Chờ làm phách'),
('BM3T05', 'PBM305', 'MON_TOAN', 'TUI3_TA', NULL, 'Chờ làm phách'),
('BM3T06', 'PBM306', 'MON_TOAN', 'TUI3_TA', NULL, 'Chờ làm phách'),
('BM3T07', 'PBM307', 'MON_TOAN', 'TUI3_TB', NULL, 'Chờ làm phách'),
('BM3T08', 'PBM308', 'MON_TOAN', 'TUI3_TB', NULL, 'Chờ làm phách'),
('BM3T09', 'PBM309', 'MON_TOAN', 'TUI3_TB', NULL, 'Chờ làm phách'),
('BM3T10', 'PBM310', 'MON_TOAN', 'TUI3_TB', NULL, 'Chờ làm phách'),
('BM3T11', 'PBM311', 'MON_TOAN', 'TUI3_TB', NULL, 'Chờ làm phách'),
('BM3T12', 'PBM312', 'MON_TOAN', 'TUI3_TB', NULL, 'Chờ làm phách'),
('BM3V01', 'PBM301', 'MON_VAN', 'TUI3_VA', NULL, 'Chờ làm phách'),
('BM3V02', 'PBM302', 'MON_VAN', 'TUI3_VA', NULL, 'Chờ làm phách'),
('BM3V03', 'PBM303', 'MON_VAN', 'TUI3_VA', NULL, 'Chờ làm phách'),
('BM3V04', 'PBM304', 'MON_VAN', 'TUI3_VA', NULL, 'Chờ làm phách'),
('BM3V05', 'PBM305', 'MON_VAN', 'TUI3_VA', NULL, 'Chờ làm phách'),
('BM3V06', 'PBM306', 'MON_VAN', 'TUI3_VA', NULL, 'Chờ làm phách'),
('BM3V07', 'PBM307', 'MON_VAN', 'TUI3_VB', NULL, 'Chờ làm phách'),
('BM3V08', 'PBM308', 'MON_VAN', 'TUI3_VB', NULL, 'Chờ làm phách'),
('BM3V09', 'PBM309', 'MON_VAN', 'TUI3_VB', NULL, 'Chờ làm phách'),
('BM3V10', 'PBM310', 'MON_VAN', 'TUI3_VB', NULL, 'Chờ làm phách'),
('BM3V11', 'PBM311', 'MON_VAN', 'TUI3_VB', NULL, 'Chờ làm phách'),
('BM3V12', 'PBM312', 'MON_VAN', 'TUI3_VB', NULL, 'Chờ làm phách'),
('BM3A01', 'PBM301', 'MON_ANH', 'TUI3_AA', NULL, 'Chờ làm phách'),
('BM3A02', 'PBM302', 'MON_ANH', 'TUI3_AA', NULL, 'Chờ làm phách'),
('BM3A03', 'PBM303', 'MON_ANH', 'TUI3_AA', NULL, 'Chờ làm phách'),
('BM3A04', 'PBM304', 'MON_ANH', 'TUI3_AA', NULL, 'Chờ làm phách'),
('BM3A05', 'PBM305', 'MON_ANH', 'TUI3_AA', NULL, 'Chờ làm phách'),
('BM3A06', 'PBM306', 'MON_ANH', 'TUI3_AA', NULL, 'Chờ làm phách'),
('BM3A07', 'PBM307', 'MON_ANH', 'TUI3_AB', NULL, 'Chờ làm phách'),
('BM3A08', 'PBM308', 'MON_ANH', 'TUI3_AB', NULL, 'Chờ làm phách'),
('BM3A09', 'PBM309', 'MON_ANH', 'TUI3_AB', NULL, 'Chờ làm phách'),
('BM3A10', 'PBM310', 'MON_ANH', 'TUI3_AB', NULL, 'Chờ làm phách'),
('BM3A11', 'PBM311', 'MON_ANH', 'TUI3_AB', NULL, 'Chờ làm phách'),
('BM3A12', 'PBM312', 'MON_ANH', 'TUI3_AB', NULL, 'Chờ làm phách');

-- Toán 8, Văn 6, Anh 4 cán bộ. Anh cố ý thiếu 2 người để test báo lỗi.
INSERT IGNORE INTO CAN_BO_CHAM_THI (maCBCT, hoTen, donVi, maMon, vaiTro, trinhDo, trangThai) VALUES
('CB001', 'Nguyễn Văn An', 'THPT Phú Nhuận', 'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB002', 'Trần Thị Bình', 'THPT Gia Định', 'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB003', 'Lê Văn Cường', 'THPT Phú Nhuận', 'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB004', 'Phạm Thị Dung', 'THPT Gia Định', 'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB005', 'Võ Văn Em', 'THPT Phú Nhuận', 'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB006', 'Đỗ Thị Giang', 'THPT Gia Định', 'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB007', 'Nguyễn Văn Hùng', 'THPT Phú Nhuận', 'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB008', 'Trần Thị Iris', 'THPT Gia Định', 'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB009', 'Lê Văn Khoa', 'THPT Phú Nhuận', 'MON_VAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB010', 'Phạm Thị Liên', 'THPT Gia Định', 'MON_VAN', 'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB011', 'Võ Văn Mạnh', 'THPT Phú Nhuận', 'MON_VAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB012', 'Đỗ Thị Nga', 'THPT Gia Định', 'MON_VAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB013', 'Nguyễn Văn Oanh', 'THPT Phú Nhuận', 'MON_VAN', 'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB014', 'Trần Thị Phúc', 'THPT Gia Định', 'MON_VAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB015', 'Lê Văn Quân', 'THPT Phú Nhuận', 'MON_ANH', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB016', 'Phạm Thị Sen', 'THPT Gia Định', 'MON_ANH', 'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB017', 'Võ Văn Tâm', 'THPT Phú Nhuận', 'MON_ANH', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB018', 'Đỗ Thị Uyên', 'THPT Gia Định', 'MON_ANH', 'Giám khảo', 'Cử nhân', 'Khả dụng');
-- ============================================================================
-- MODULE 4: ĐIỂM THI & PHÚC KHẢO - PHÂN QUYỀN, PROCEDURE & DỮ LIỆU KIỂM THỬ
-- Dùng chung hoàn toàn các bảng chuẩn trong tuyen_sinh_10.sql (không tách bảng M4_*).
-- ============================================================================
USE tuyen_sinh_10;
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;

-- 1. Bổ sung vai trò & quyền hạn Module 4 vào VAI_TRO, QUYEN, VAI_TRO_QUYEN
INSERT IGNORE INTO VAI_TRO (maVaiTro, tenVaiTro, moTa) VALUES
('VT_HDT',  'Hội đồng thi',       'Cập nhật điểm thi theo túi bài và mã phách'),
('VT_HDPK', 'Hội đồng phúc khảo', 'Cập nhật điểm phúc khảo và biên bản giải trình');

INSERT IGNORE INTO QUYEN (maQuyen, tenQuyen, moTa) VALUES
('Q_PQ_ND',   'Phân quyền người dùng',    'Quản lý vai trò và quyền hạn người dùng trong hệ thống'),
('Q_TC_DIEM', 'Tra cứu điểm thi & kết quả', 'Xem bảng điểm chi tiết, kết quả trúng tuyển và tải phiếu báo điểm PDF'),
('Q_CN_DIEM', 'Cập nhật điểm thi',        'Upload file điểm thi, kiểm tra mã phách và chốt điểm bài thi'),
('Q_CN_PK',   'Cập nhật điểm phúc khảo',  'Upload file điểm phúc khảo kèm biên bản giải trình');

INSERT IGNORE INTO VAI_TRO_QUYEN (maVaiTro, maQuyen) VALUES
('VT_SO',   'Q_PQ_ND'),
('VT_SO',   'Q_CN_DIEM'),
('VT_SO',   'Q_CN_PK'),
('VT_HDT',  'Q_CN_DIEM'),
('VT_HDPK', 'Q_CN_PK'),
('VT_TS',   'Q_TC_DIEM');

-- 2. Tài khoản kiểm thử Hội đồng thi & Hội đồng phúc khảo (mật khẩu: Module4@2027)
INSERT IGNORE INTO NGUOI_DUNG
(maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai)
VALUES
('ND_M4HT01', 'm4_hoidongthi', '$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq', 'Cán bộ Hội đồng thi', 'Hoạt động', 0),
('ND_M4PK01', 'm4_phuckhao',   '$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq', 'Cán bộ Hội đồng phúc khảo', 'Hoạt động', 0);

DELETE FROM NGUOI_DUNG_VAI_TRO
WHERE maNguoiDung IN ('ND_M4HT01', 'ND_M4PK01') AND maVaiTro = 'VT_SO';

INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_M4HT01', 'VT_HDT'),
('ND_M4PK01', 'VT_HDPK');

-- 3. Stored Procedures theo Đặc tả Mục 3.7 & 3.8
DROP PROCEDURE IF EXISTS sp_CapNhatDiemThi;
DROP PROCEDURE IF EXISTS sp_CapNhatDiemPhucKhao;
DELIMITER //

CREATE PROCEDURE sp_CapNhatDiemThi(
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
END //

CREATE PROCEDURE sp_CapNhatDiemPhucKhao(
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
END //

DELIMITER ;

-- 4. Dữ liệu kiểm thử riêng cho UC 4.3 (Túi bài đã làm phách, chưa nhập điểm trên KT_TEST3)
-- Không ảnh hưởng dữ liệu Module 1, 2, 3, 5.
INSERT IGNORE INTO DIA_DIEM_THI (maDiaDiem, tenDiaDiem, diaChi, soPhongThi, sucChua, ghiChu) VALUES
('DD_M4', 'Điểm thi thực hành Module 4', 'Quận 1, TP.HCM', 1, 24, 'Dữ liệu kiểm thử cập nhật điểm Module 4');

INSERT IGNORE INTO PHONG_THI (maPhong, maDiaDiem, tenPhong, sucChua, trangThai) VALUES
('P_M4', 'DD_M4', 'Phòng 01 (M4)', 24, 'Sẵn sàng');

INSERT IGNORE INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_M4TS01', 'm4_ts01', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trần Gia Bảo (M4)',  'Hoạt động', 0),
('ND_M4TS02', 'm4_ts02', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Lê Ngọc Minh (M4)',  'Hoạt động', 0),
('ND_M4TS03', 'm4_ts03', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phạm Thảo Vy (M4)',  'Hoạt động', 0),
('ND_M4TS04', 'm4_ts04', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Nguyễn Hải Đăng (M4)','Hoạt động', 0);

INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_M4TS01', 'VT_TS'),
('ND_M4TS02', 'VT_TS'),
('ND_M4TS03', 'VT_TS'),
('ND_M4TS04', 'VT_TS');

INSERT IGNORE INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung) VALUES
('TSM401', '079444000001', 'Trần Gia Bảo (M4)',   '2011-02-10', 'Nam', 'TP.HCM', 'THCS01', 'ND_M4TS01'),
('TSM402', '079444000002', 'Lê Ngọc Minh (M4)',   '2011-05-14', 'Nữ',  'TP.HCM', 'THCS01', 'ND_M4TS02'),
('TSM403', '079444000003', 'Phạm Thảo Vy (M4)',   '2011-08-22', 'Nữ',  'TP.HCM', 'THCS02', 'ND_M4TS03'),
('TSM404', '079444000004', 'Nguyễn Hải Đăng (M4)', '2011-10-05', 'Nam', 'TP.HCM', 'THCS02', 'ND_M4TS04');

INSERT IGNORE INTO HO_SO_DU_THI (maHoSo, maThiSinh, maKyThi, ngayLap, trangThai) VALUES
('HSM401', 'TSM401', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM402', 'TSM402', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM403', 'TSM403', 'KT_TEST3', '2025-05-01', 'Đã duyệt'),
('HSM404', 'TSM404', 'KT_TEST3', '2025-05-01', 'Đã duyệt');

INSERT IGNORE INTO PHAN_BO_THI_SINH (maPhanBo, maHoSo, maPhong, soBaoDanh, trangThai) VALUES
('PBM401', 'HSM401', 'P_M4', '940001', 'Đã phân bổ'),
('PBM402', 'HSM402', 'P_M4', '940002', 'Đã phân bổ'),
('PBM403', 'HSM403', 'P_M4', '940003', 'Đã phân bổ'),
('PBM404', 'HSM404', 'P_M4', '940004', 'Đã phân bổ');

INSERT IGNORE INTO TUI_BAI_THI (maTuiBaiThi, maMon, maPhong, maBi, trangThai) VALUES
('TUI4_TOAN', 'MON_TOAN', 'P_M4', 'BI_M4_T01', 'Chờ chấm'),
('TUI4_VAN',  'MON_VAN',  'P_M4', 'BI_M4_V01', 'Chờ chấm'),
('TUI4_ANH',  'MON_ANH',  'P_M4', 'BI_M4_A01', 'Chờ chấm');

-- Đánh dấu túi M4 đã phân công riêng để không làm thay đổi danh sách túi chưa phân công của Module 3
INSERT IGNORE INTO CAN_BO_CHAM_THI (maCBCT, hoTen, donVi, maMon, vaiTro, trinhDo, trangThai) VALUES
('CBM401', 'Giám khảo Toán M4-1', 'Sở GD&ĐT', 'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CBM402', 'Giám khảo Toán M4-2', 'Sở GD&ĐT', 'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CBM403', 'Giám khảo Văn M4-1',  'Sở GD&ĐT', 'MON_VAN',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CBM404', 'Giám khảo Văn M4-2',  'Sở GD&ĐT', 'MON_VAN',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CBM405', 'Giám khảo Anh M4-1',  'Sở GD&ĐT', 'MON_ANH',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CBM406', 'Giám khảo Anh M4-2',  'Sở GD&ĐT', 'MON_ANH',  'Giám khảo', 'Thạc sĩ', 'Đã phân công');

INSERT IGNORE INTO PHAN_CONG_CHAM_THI (maTuiBaiThi, maCBCT1, maCBCT2, nguoiThucHien) VALUES
('TUI4_TOAN', 'CBM401', 'CBM402', 'ND_SO01'),
('TUI4_VAN',  'CBM403', 'CBM404', 'ND_SO01'),
('TUI4_ANH',  'CBM405', 'CBM406', 'ND_SO01');

INSERT IGNORE INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai) VALUES
('BM4T01', 'PBM401', 'MON_TOAN', 'TUI4_TOAN', 'MP4T01', 'Đã làm phách'),
('BM4T02', 'PBM402', 'MON_TOAN', 'TUI4_TOAN', 'MP4T02', 'Đã làm phách'),
('BM4T03', 'PBM403', 'MON_TOAN', 'TUI4_TOAN', 'MP4T03', 'Đã làm phách'),
('BM4T04', 'PBM404', 'MON_TOAN', 'TUI4_TOAN', 'MP4T04', 'Đã làm phách'),
('BM4V01', 'PBM401', 'MON_VAN',  'TUI4_VAN',  'MP4V01', 'Đã làm phách'),
('BM4V02', 'PBM402', 'MON_VAN',  'TUI4_VAN',  'MP4V02', 'Đã làm phách'),
('BM4V03', 'PBM403', 'MON_VAN',  'TUI4_VAN',  'MP4V03', 'Đã làm phách'),
('BM4V04', 'PBM404', 'MON_VAN',  'TUI4_VAN',  'MP4V04', 'Đã làm phách'),
('BM4A01', 'PBM401', 'MON_ANH',  'TUI4_ANH',  'MP4A01', 'Đã làm phách'),
('BM4A02', 'PBM402', 'MON_ANH',  'TUI4_ANH',  'MP4A02', 'Đã làm phách'),
('BM4A03', 'PBM403', 'MON_ANH',  'TUI4_ANH',  'MP4A03', 'Đã làm phách'),
('BM4A04', 'PBM404', 'MON_ANH',  'TUI4_ANH',  'MP4A04', 'Đã làm phách');


-- ===== demo_hcm_school_catalog.sql =====

-- Chay mot lan tren database tuyen_sinh_10 dang su dung.
-- Migration idempotent: co the chay lai neu da tao bang/cot.
USE tuyen_sinh_10;

CREATE TABLE IF NOT EXISTS PHUONG_XA (
    maPhuongXa VARCHAR(20) PRIMARY KEY,
    tenPhuongXa VARCHAR(120) NOT NULL,
    loaiDonVi ENUM('Phường', 'Xã', 'Đặc khu') NOT NULL,
    khuVuc VARCHAR(80) NOT NULL DEFAULT 'TP.HCM',
    UNIQUE KEY uq_phuong_xa_ten (tenPhuongXa, khuVuc)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Reassert the enum labels in case the table was first created through a
-- Windows console whose active code page altered Vietnamese characters.
ALTER TABLE PHUONG_XA MODIFY loaiDonVi ENUM('Phường', 'Xã', 'Đặc khu') NOT NULL;

INSERT INTO PHUONG_XA (maPhuongXa, tenPhuongXa, loaiDonVi, khuVuc) VALUES
('PX_HIEP_BINH', 'Hiệp Bình', 'Phường', 'TP.HCM'),
('PX_TAM_BINH', 'Tam Bình', 'Phường', 'TP.HCM'),
('PX_THU_DUC', 'Thủ Đức', 'Phường', 'TP.HCM'),
('PX_LINH_XUAN', 'Linh Xuân', 'Phường', 'TP.HCM'),
('PX_LONG_BINH', 'Long Bình', 'Phường', 'TP.HCM'),
('PX_TANG_NHON_PHU', 'Tăng Nhơn Phú', 'Phường', 'TP.HCM'),
('PX_PHUOC_LONG', 'Phước Long', 'Phường', 'TP.HCM'),
('PX_LONG_PHUOC', 'Long Phước', 'Phường', 'TP.HCM'),
('PX_LONG_TRUONG', 'Long Trường', 'Phường', 'TP.HCM'),
('PX_AN_KHANH', 'An Khánh', 'Phường', 'TP.HCM'),
('PX_BINH_TRUNG', 'Bình Trưng', 'Phường', 'TP.HCM'),
('PX_CAT_LAI', 'Cát Lái', 'Phường', 'TP.HCM'),
('PX_TAN_DINH', 'Tân Định', 'Phường', 'TP.HCM'),
('PX_SAI_GON', 'Sài Gòn', 'Phường', 'TP.HCM'),
('PX_BEN_THANH', 'Bến Thành', 'Phường', 'TP.HCM'),
('PX_CAU_ONG_LANH', 'Cầu Ông Lãnh', 'Phường', 'TP.HCM'),
('PX_XUAN_HOA', 'Xuân Hòa', 'Phường', 'TP.HCM'),
('PX_BAN_CO', 'Bàn Cờ', 'Phường', 'TP.HCM'),
('PX_NHIEU_LOC', 'Nhiêu Lộc', 'Phường', 'TP.HCM'),
('PX_VINH_HOI', 'Vĩnh Hội', 'Phường', 'TP.HCM'),
('PX_KHANH_HOI', 'Khánh Hội', 'Phường', 'TP.HCM'),
('PX_XOM_CHIEU', 'Xóm Chiếu', 'Phường', 'TP.HCM'),
('PX_CHO_QUAN', 'Chợ Quán', 'Phường', 'TP.HCM'),
('PX_AN_DONG', 'An Đông', 'Phường', 'TP.HCM'),
('PX_CHO_LON', 'Chợ Lớn', 'Phường', 'TP.HCM'),
('PX_BINH_TIEN', 'Bình Tiên', 'Phường', 'TP.HCM'),
('PX_BINH_TAY', 'Bình Tây', 'Phường', 'TP.HCM'),
('PX_BINH_PHU', 'Bình Phú', 'Phường', 'TP.HCM'),
('PX_PHU_LAM', 'Phú Lâm', 'Phường', 'TP.HCM'),
('PX_TAN_MY', 'Tân Mỹ', 'Phường', 'TP.HCM'),
('PX_TAN_HUNG', 'Tân Hưng', 'Phường', 'TP.HCM'),
('PX_TAN_THUAN', 'Tân Thuận', 'Phường', 'TP.HCM'),
('PX_PHU_THUAN', 'Phú Thuận', 'Phường', 'TP.HCM'),
('PX_CHANH_HUNG', 'Chánh Hưng', 'Phường', 'TP.HCM'),
('PX_BINH_DONG', 'Bình Đông', 'Phường', 'TP.HCM'),
('PX_PHU_DINH', 'Phú Định', 'Phường', 'TP.HCM'),
('PX_VUON_LAI', 'Vườn Lài', 'Phường', 'TP.HCM'),
('PX_DIEN_HONG', 'Diên Hồng', 'Phường', 'TP.HCM'),
('PX_HOA_HUNG', 'Hòa Hưng', 'Phường', 'TP.HCM'),
('PX_HOA_BINH', 'Hòa Bình', 'Phường', 'TP.HCM'),
('PX_PHU_THO', 'Phú Thọ', 'Phường', 'TP.HCM'),
('PX_BINH_THOI', 'Bình Thới', 'Phường', 'TP.HCM'),
('PX_MINH_PHUNG', 'Minh Phụng', 'Phường', 'TP.HCM'),
('PX_DONG_HUNG_THUAN', 'Đông Hưng Thuận', 'Phường', 'TP.HCM'),
('PX_TRUNG_MY_TAY', 'Trung Mỹ Tây', 'Phường', 'TP.HCM'),
('PX_TAN_THOI_HIEP', 'Tân Thới Hiệp', 'Phường', 'TP.HCM'),
('PX_THOI_AN', 'Thới An', 'Phường', 'TP.HCM'),
('PX_AN_PHU_DONG', 'An Phú Đông', 'Phường', 'TP.HCM'),
('PX_BINH_TAN', 'Bình Tân', 'Phường', 'TP.HCM'),
('PX_BINH_HUNG_HOA', 'Bình Hưng Hòa', 'Phường', 'TP.HCM'),
('PX_BINH_TRI_DONG', 'Bình Trị Đông', 'Phường', 'TP.HCM'),
('PX_AN_LAC', 'An Lạc', 'Phường', 'TP.HCM'),
('PX_TAN_TAO', 'Tân Tạo', 'Phường', 'TP.HCM'),
('PX_GIA_DINH', 'Gia Định', 'Phường', 'TP.HCM'),
('PX_BINH_THANH', 'Bình Thạnh', 'Phường', 'TP.HCM'),
('PX_BINH_LOI_TRUNG', 'Bình Lợi Trung', 'Phường', 'TP.HCM'),
('PX_THANH_MY_TAY', 'Thạnh Mỹ Tây', 'Phường', 'TP.HCM'),
('PX_BINH_QUOI', 'Bình Quới', 'Phường', 'TP.HCM'),
('PX_HANH_THONG', 'Hạnh Thông', 'Phường', 'TP.HCM'),
('PX_AN_NHON', 'An Nhơn', 'Phường', 'TP.HCM'),
('PX_GO_VAP', 'Gò Vấp', 'Phường', 'TP.HCM'),
('PX_THONG_TAY_HOI', 'Thông Tây Hội', 'Phường', 'TP.HCM'),
('PX_AN_HOI_TAY', 'An Hội Tây', 'Phường', 'TP.HCM'),
('PX_AN_HOI_DONG', 'An Hội Đông', 'Phường', 'TP.HCM'),
('PX_DUC_NHUAN', 'Đức Nhuận', 'Phường', 'TP.HCM'),
('PX_CAU_KIEU', 'Cầu Kiệu', 'Phường', 'TP.HCM'),
('PX_PHU_NHUAN', 'Phú Nhuận', 'Phường', 'TP.HCM'),
('PX_TAN_SON_HOA', 'Tân Sơn Hòa', 'Phường', 'TP.HCM'),
('PX_TAN_SON_NHAT', 'Tân Sơn Nhất', 'Phường', 'TP.HCM'),
('PX_TAN_HOA', 'Tân Hòa', 'Phường', 'TP.HCM'),
('PX_BAY_HIEN', 'Bảy Hiền', 'Phường', 'TP.HCM'),
('PX_TAN_BINH', 'Tân Bình', 'Phường', 'TP.HCM'),
('PX_TAN_SON', 'Tân Sơn', 'Phường', 'TP.HCM'),
('PX_TAY_THANH', 'Tây Thạnh', 'Phường', 'TP.HCM'),
('PX_TAN_SON_NHI', 'Tân Sơn Nhì', 'Phường', 'TP.HCM'),
('PX_PHU_THO_HOA', 'Phú Thọ Hòa', 'Phường', 'TP.HCM'),
('PX_PHU_THANH', 'Phú Thạnh', 'Phường', 'TP.HCM'),
('PX_TAN_PHU', 'Tân Phú', 'Phường', 'TP.HCM'),
('PX_DONG_HOA', 'Đông Hòa', 'Phường', 'TP.HCM'),
('PX_DI_AN', 'Dĩ An', 'Phường', 'TP.HCM'),
('PX_TAN_DONG_HIEP', 'Tân Đông Hiệp', 'Phường', 'TP.HCM'),
('PX_THUAN_AN', 'Thuận An', 'Phường', 'TP.HCM'),
('PX_THUAN_GIAO', 'Thuận Giao', 'Phường', 'TP.HCM'),
('PX_BINH_HOA', 'Bình Hòa', 'Phường', 'TP.HCM'),
('PX_LAI_THIEU', 'Lái Thiêu', 'Phường', 'TP.HCM'),
('PX_AN_PHU', 'An Phú', 'Phường', 'TP.HCM'),
('PX_BINH_DUONG', 'Bình Dương', 'Phường', 'TP.HCM'),
('PX_CHANH_HIEP', 'Chánh Hiệp', 'Phường', 'TP.HCM'),
('PX_THU_DAU_MOT', 'Thủ Dầu Một', 'Phường', 'TP.HCM'),
('PX_PHU_LOI', 'Phú Lợi', 'Phường', 'TP.HCM'),
('PX_VINH_TAN', 'Vĩnh Tân', 'Phường', 'TP.HCM'),
('PX_BINH_CO', 'Bình Cơ', 'Phường', 'TP.HCM'),
('PX_TAN_UYEN', 'Tân Uyên', 'Phường', 'TP.HCM'),
('PX_TAN_HIEP', 'Tân Hiệp', 'Phường', 'TP.HCM'),
('PX_TAN_KHANH', 'Tân Khánh', 'Phường', 'TP.HCM'),
('PX_PHU_AN', 'Phú An', 'Phường', 'TP.HCM'),
('PX_TAY_NAM', 'Tây Nam', 'Phường', 'TP.HCM'),
('PX_LONG_NGUYEN', 'Long Nguyên', 'Phường', 'TP.HCM'),
('PX_BEN_CAT', 'Bến Cát', 'Phường', 'TP.HCM'),
('PX_CHANH_PHU_HOA', 'Chánh Phú Hòa', 'Phường', 'TP.HCM'),
('PX_THOI_HOA', 'Thới Hòa', 'Phường', 'TP.HCM'),
('PX_HOA_LOI', 'Hòa Lợi', 'Phường', 'TP.HCM'),
('PX_BA_RIA', 'Bà Rịa', 'Phường', 'TP.HCM'),
('PX_LONG_HUONG', 'Long Hương', 'Phường', 'TP.HCM'),
('PX_TAM_LONG', 'Tam Long', 'Phường', 'TP.HCM'),
('PX_VUNG_TAU', 'Vũng Tàu', 'Phường', 'TP.HCM'),
('PX_TAM_THANG', 'Tam Thắng', 'Phường', 'TP.HCM'),
('PX_RACH_DUA', 'Rạch Dừa', 'Phường', 'TP.HCM'),
('PX_PHUOC_THANG', 'Phước Thắng', 'Phường', 'TP.HCM'),
('PX_TAN_HAI', 'Tân Hải', 'Phường', 'TP.HCM'),
('PX_TAN_PHUOC', 'Tân Phước', 'Phường', 'TP.HCM'),
('PX_PHU_MY', 'Phú Mỹ', 'Phường', 'TP.HCM'),
('PX_TAN_THANH', 'Tân Thành', 'Phường', 'TP.HCM'),
('XA_VINH_LOC', 'Vĩnh Lộc', 'Xã', 'TP.HCM'),
('XA_TAN_VINH_LOC', 'Tân Vĩnh Lộc', 'Xã', 'TP.HCM'),
('XA_BINH_LOI', 'Bình Lợi', 'Xã', 'TP.HCM'),
('XA_TAN_NHUT', 'Tân Nhựt', 'Xã', 'TP.HCM'),
('XA_BINH_CHANH', 'Bình Chánh', 'Xã', 'TP.HCM'),
('XA_HUNG_LONG', 'Hưng Long', 'Xã', 'TP.HCM'),
('XA_BINH_HUNG', 'Bình Hưng', 'Xã', 'TP.HCM'),
('XA_CAN_GIO', 'Cần Giờ', 'Xã', 'TP.HCM'),
('XA_AN_THOI_DONG', 'An Thới Đông', 'Xã', 'TP.HCM'),
('XA_BINH_KHANH', 'Bình Khánh', 'Xã', 'TP.HCM'),
('XA_THANH_AN_CAN_GIO', 'Thạnh An', 'Xã', 'TP.HCM'),
('XA_AN_NHON_TAY', 'An Nhơn Tây', 'Xã', 'TP.HCM'),
('XA_THAI_MY', 'Thái Mỹ', 'Xã', 'TP.HCM'),
('XA_NHUAN_DUC', 'Nhuận Đức', 'Xã', 'TP.HCM'),
('XA_TAN_AN_HOI', 'Tân An Hội', 'Xã', 'TP.HCM'),
('XA_CU_CHI', 'Củ Chi', 'Xã', 'TP.HCM'),
('XA_PHU_HOA_DONG', 'Phú Hòa Đông', 'Xã', 'TP.HCM'),
('XA_BINH_MY', 'Bình Mỹ', 'Xã', 'TP.HCM'),
('XA_HOC_MON', 'Hóc Môn', 'Xã', 'TP.HCM'),
('XA_BA_DIEM', 'Bà Điểm', 'Xã', 'TP.HCM'),
('XA_XUAN_THOI_SON', 'Xuân Thới Sơn', 'Xã', 'TP.HCM'),
('XA_DONG_THANH', 'Đông Thạnh', 'Xã', 'TP.HCM'),
('XA_NHA_BE', 'Nhà Bè', 'Xã', 'TP.HCM'),
('XA_HIEP_PHUOC', 'Hiệp Phước', 'Xã', 'TP.HCM'),
('XA_THUONG_TAN', 'Thường Tân', 'Xã', 'TP.HCM'),
('XA_BAC_TAN_UYEN', 'Bắc Tân Uyên', 'Xã', 'TP.HCM'),
('XA_PHU_GIAO', 'Phú Giáo', 'Xã', 'TP.HCM'),
('XA_PHUOC_HOA', 'Phước Hòa', 'Xã', 'TP.HCM'),
('XA_PHUOC_THANH', 'Phước Thành', 'Xã', 'TP.HCM'),
('XA_AN_LONG', 'An Long', 'Xã', 'TP.HCM'),
('XA_TRU_VAN_THO', 'Trừ Văn Thố', 'Xã', 'TP.HCM'),
('XA_BAU_BANG', 'Bàu Bàng', 'Xã', 'TP.HCM'),
('XA_LONG_HOA', 'Long Hòa', 'Xã', 'TP.HCM'),
('XA_THANH_AN_DAU_TIEN', 'Thanh An', 'Xã', 'TP.HCM'),
('XA_DAU_TIENG', 'Dầu Tiếng', 'Xã', 'TP.HCM'),
('XA_MINH_THANH', 'Minh Thạnh', 'Xã', 'TP.HCM'),
('XA_CHAU_PHA', 'Châu Pha', 'Xã', 'TP.HCM'),
('XA_LONG_HAI', 'Long Hải', 'Xã', 'TP.HCM'),
('XA_LONG_DIEN', 'Long Điền', 'Xã', 'TP.HCM'),
('XA_PHUOC_HAI', 'Phước Hải', 'Xã', 'TP.HCM'),
('XA_DAT_DO', 'Đất Đỏ', 'Xã', 'TP.HCM'),
('XA_NGHIA_THANH', 'Nghĩa Thành', 'Xã', 'TP.HCM'),
('XA_NGAI_GIAO', 'Ngãi Giao', 'Xã', 'TP.HCM'),
('XA_KIM_LONG', 'Kim Long', 'Xã', 'TP.HCM'),
('XA_CHAU_DUC', 'Châu Đức', 'Xã', 'TP.HCM'),
('XA_BINH_GIA', 'Bình Giã', 'Xã', 'TP.HCM'),
('XA_XUAN_SON', 'Xuân Sơn', 'Xã', 'TP.HCM'),
('XA_HO_TRAM', 'Hồ Tràm', 'Xã', 'TP.HCM'),
('XA_XUYEN_MOC', 'Xuyên Mộc', 'Xã', 'TP.HCM'),
('XA_HOA_HOI', 'Hòa Hội', 'Xã', 'TP.HCM'),
('XA_BAU_LAM', 'Bàu Lâm', 'Xã', 'TP.HCM'),
('XA_LONG_SON', 'Long Sơn', 'Xã', 'TP.HCM'),
('XA_BINH_CHAU', 'Bình Châu', 'Xã', 'TP.HCM'),
('XA_HOA_HIEP', 'Hòa Hiệp', 'Xã', 'TP.HCM'),
('DK_CON_DAO', 'Côn Đảo', 'Đặc khu', 'TP.HCM')
ON DUPLICATE KEY UPDATE tenPhuongXa=VALUES(tenPhuongXa), loaiDonVi=VALUES(loaiDonVi), khuVuc=VALUES(khuVuc);

SET @has_locality_column = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'TRUONG_THPT' AND COLUMN_NAME = 'maPhuongXa'
);
SET @ddl = IF(@has_locality_column = 0,
    'ALTER TABLE TRUONG_THPT ADD COLUMN maPhuongXa VARCHAR(20) NULL AFTER khaNangTiepNhan',
    'SELECT 1');
PREPARE migration_stmt FROM @ddl;
EXECUTE migration_stmt;
DEALLOCATE PREPARE migration_stmt;

SET @has_locality_fk = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'TRUONG_THPT'
      AND CONSTRAINT_NAME = 'fk_thpt_phuong_xa' AND CONSTRAINT_TYPE = 'FOREIGN KEY'
);
SET @ddl = IF(@has_locality_fk = 0,
    'ALTER TABLE TRUONG_THPT ADD CONSTRAINT fk_thpt_phuong_xa FOREIGN KEY (maPhuongXa) REFERENCES PHUONG_XA(maPhuongXa)',
    'SELECT 1');
PREPARE migration_stmt FROM @ddl;
EXECUTE migration_stmt;
DEALLOCATE PREPARE migration_stmt;

UPDATE TRUONG_THPT SET maPhuongXa = 'PX_TAN_SON_NHAT' WHERE maTruongTHPT = 'THPT01' AND maPhuongXa IS NULL;
UPDATE TRUONG_THPT SET maPhuongXa = 'PX_THANH_MY_TAY' WHERE maTruongTHPT = 'THPT02' AND maPhuongXa IS NULL;
UPDATE TRUONG_THPT SET maPhuongXa = 'PX_DUC_NHUAN' WHERE maTruongTHPT = 'THPT03' AND maPhuongXa IS NULL;

UPDATE TRUONG_THPT SET diaChi = '649 Hoàng Văn Thụ, phường Tân Sơn Nhất, TP.HCM'
WHERE maTruongTHPT = 'THPT01' AND diaChi = '649 Hoàng Văn Thụ, Tân Bình, TP.HCM';
UPDATE TRUONG_THPT SET diaChi = '44 Võ Oanh, phường Thạnh Mỹ Tây, TP.HCM'
WHERE maTruongTHPT = 'THPT02' AND diaChi = '44 Võ Oanh, Bình Thạnh, TP.HCM';
UPDATE TRUONG_THPT SET diaChi = '5 Hoàng Minh Giám, phường Đức Nhuận, TP.HCM'
WHERE maTruongTHPT = 'THPT03' AND diaChi = '5 Hoàng Minh Giám, Phú Nhuận, TP.HCM';

-- Danh mục trường THPT trong phạm vi TP.HCM sau sắp xếp.
-- Sức chứa mẫu 300-500 dùng để thử; chỉ tiêu thực tế cấu hình theo kỳ trong CHI_TIEU_TUYEN_SINH.
INSERT IGNORE INTO TRUONG_THPT (maTruongTHPT, tenTruong, diaChi, khaNangTiepNhan, maPhuongXa) VALUES
('HCM79_008', 'THPT Bùi Thị Xuân', 'Phường Bến Thành, TP.HCM', 300, 'PX_BEN_THANH'),
('HCM79_060', 'THPT Ten Lơ Man', 'Phường Bến Thành, TP.HCM', 301, 'PX_BEN_THANH'),
('HCM79_023', 'THPT Lương Thế Vinh', 'Phường Cầu Ông Lãnh, TP.HCM', 302, 'PX_CAU_ONG_LANH'),
('HCM79_062', 'THPT Thạnh Lộc', 'Phường An Phú Đông, TP.HCM', 303, 'PX_AN_PHU_DONG'),
('HCM79_223', 'THPT Đông Dương', 'Phường An Phú Đông, TP.HCM', 304, 'PX_AN_PHU_DONG'),
('HCM79_238', 'THPT Việt Âu', 'Phường Tân Thới Hiệp, TP.HCM', 305, 'PX_TAN_THOI_HIEP'),
('HCM79_075', 'THPT Võ Trường Toản', 'Phường Tân Thới Hiệp, TP.HCM', 306, 'PX_TAN_THOI_HIEP'),
('HCM79_205', 'THCS và THPT Lạc Hồng', 'Phường Trung Mỹ Tây, TP.HCM', 307, 'PX_TRUNG_MY_TAY'),
('HCM79_072', 'THPT Trường Chinh', 'Phường Đông Hưng Thuận, TP.HCM', 308, 'PX_DONG_HUNG_THUAN'),
('HCM79_193', 'THCS và THPT Bắc Sơn', 'Phường Đông Hưng Thuận, TP.HCM', 309, 'PX_DONG_HUNG_THUAN'),
('HCM79_009', 'THPT Đào Sơn Tây', 'Phường Linh Xuân, TP.HCM', 310, 'PX_LINH_XUAN'),
('HCM79_021', 'THPT Linh Trung', 'Phường Linh Xuân, TP.HCM', 311, 'PX_LINH_XUAN'),
('HCM79_004', 'THPT Bình Chiểu', 'Phường Tam Bình, TP.HCM', 312, 'PX_TAM_BINH'),
('HCM79_056', 'THPT Tam Phú', 'Phường Tam Bình, TP.HCM', 313, 'PX_TAM_BINH'),
('HCM79_015', 'THPT Hiệp Bình', 'Phường Hiệp Bình, TP.HCM', 314, 'PX_HIEP_BINH'),
('HCM79_220', 'THPT An Dương Vương', 'Phường Thủ Đức, TP.HCM', 315, 'PX_THU_DUC'),
('HCM79_039', 'THPT Nguyễn Hữu Huân', 'Phường Thủ Đức, TP.HCM', 316, 'PX_THU_DUC'),
('HCM79_063', 'THPT Thủ Đức', 'Phường Thủ Đức, TP.HCM', 317, 'PX_THU_DUC'),
('HCM79_037', 'THPT Nguyễn Huệ', 'Phường Long Bình, TP.HCM', 318, 'PX_LONG_BINH'),
('HCM79_050', 'THPT Nguyễn Văn Tăng', 'Phường Long Bình, TP.HCM', 319, 'PX_LONG_BINH'),
('HCM79_010', 'THPT Dương Văn Thì', 'Phường Tăng Nhơn Phú, TP.HCM', 320, 'PX_TANG_NHON_PHU'),
('HCM79_054', 'THPT Phước Long', 'Phường Phước Long, TP.HCM', 321, 'PX_PHUOC_LONG'),
('HCM79_227', 'THPT Lý Thái Tổ', 'Phường An Nhơn, TP.HCM', 322, 'PX_AN_NHON'),
('HCM79_065', 'THPT Trần Hưng Đạo', 'Phường An Nhơn, TP.HCM', 323, 'PX_AN_NHON'),
('HCM79_048', 'THPT Nguyễn Trung Trực', 'Phường An Hội Đông, TP.HCM', 324, 'PX_AN_HOI_DONG'),
('HCM79_172', 'THPT Nguyễn Tri Phương', 'Phường An Hội Tây, TP.HCM', 325, 'PX_AN_HOI_TAY'),
('HCM79_187', 'THPT Việt Anh', 'Phường An Hội Tây, TP.HCM', 326, 'PX_AN_HOI_TAY'),
('HCM79_215', 'THCS và THPT Hồng Hà', 'Phường Gò Vấp, TP.HCM', 327, 'PX_GO_VAP'),
('HCM79_013', 'THPT Gò Vấp', 'Phường Hạnh Thông, TP.HCM', 328, 'PX_HANH_THONG'),
('HCM79_236', 'THPT Việt Nhật', 'Phường Hạnh Thông, TP.HCM', 329, 'PX_HANH_THONG'),
('HCM79_034', 'THPT Nguyễn Công Trứ', 'Phường Thông Tây Hội, TP.HCM', 330, 'PX_THONG_TAY_HOI'),
('HCM79_052', 'THPT Phan Đăng Lưu', 'Phường Bình Lợi Trung, TP.HCM', 331, 'PX_BINH_LOI_TRUNG'),
('HCM79_070', 'THPT Trần Văn Giàu', 'Phường Bình Lợi Trung, TP.HCM', 332, 'PX_BINH_LOI_TRUNG'),
('HCM79_061', 'THPT Thanh Đa', 'Phường Bình Thạnh, TP.HCM', 333, 'PX_BINH_THANH'),
('HCM79_016', 'THPT Hoàng Hoa Thám', 'Phường Gia Định, TP.HCM', 334, 'PX_GIA_DINH'),
('HCM79_074', 'THPT Võ Thị Sáu', 'Phường Gia Định, TP.HCM', 335, 'PX_GIA_DINH'),
('HCM79_226', 'THPT Lam Sơn', 'Phường Thạnh Mỹ Tây, TP.HCM', 336, 'PX_THANH_MY_TAY'),
('HCM79_179', 'THPT Thái Bình Dương', 'Phường Tân Sơn Hòa, TP.HCM', 337, 'PX_TAN_SON_HOA'),
('HCM79_043', 'THPT Nguyễn Thái Bình', 'Phường Tân Hòa, TP.HCM', 338, 'PX_TAN_HOA'),
('HCM79_033', 'THPT Nguyễn Chí Thanh', 'Phường Tân Bình, TP.HCM', 339, 'PX_TAN_BINH'),
('HCM79_059', 'THPT Tây Thạnh', 'Phường Tây Thạnh, TP.HCM', 340, 'PX_TAY_THANH'),
('HCM79_233', 'THPT Thủ Khoa Huân', 'Phường Tây Thạnh, TP.HCM', 341, 'PX_TAY_THANH'),
('HCM79_166', 'THPT Lê Thánh Tông', 'Phường Tân Sơn Nhì, TP.HCM', 342, 'PX_TAN_SON_NHI'),
('HCM79_020', 'THPT Lê Trọng Tấn', 'Phường Tân Sơn Nhì, TP.HCM', 343, 'PX_TAN_SON_NHI'),
('HCM79_239', 'THPT Vĩnh Viễn', 'Phường Tân Sơn Nhì, TP.HCM', 344, 'PX_TAN_SON_NHI'),
('HCM79_228', 'THPT Minh Đức', 'Phường Phú Thọ Hòa, TP.HCM', 345, 'PX_PHU_THO_HOA'),
('HCM79_068', 'THPT Trần Phú', 'Phường Phú Thọ Hòa, TP.HCM', 346, 'PX_PHU_THO_HOA'),
('HCM79_181', 'THPT Trí Đức', 'Phường Tân Phú, TP.HCM', 347, 'PX_TAN_PHU'),
('HCM79_164', 'THPT Hòa Bình', 'Phường Tân Phú, TP.HCM', 348, 'PX_TAN_PHU'),
('HCM79_177', 'THPT Tân Phú', 'Phường Tân Phú, TP.HCM', 349, 'PX_TAN_PHU'),
('HCM79_225', 'THPT Hưng Đạo', 'Phường Đức Nhuận, TP.HCM', 350, 'PX_DUC_NHUAN'),
('HCM79_014', 'THPT Hàn Thuyên', 'Phường Phú Nhuận, TP.HCM', 351, 'PX_PHU_NHUAN'),
('HCM79_002', 'THPT chuyên Trần Đại Nghĩa', 'Phường An Khánh, TP.HCM', 352, 'PX_AN_KHANH'),
('HCM79_012', 'THPT Giồng Ông Tố', 'Phường Bình Trưng, TP.HCM', 353, 'PX_BINH_TRUNG'),
('HCM79_064', 'THPT Thủ Thiêm', 'Phường Bình Trưng, TP.HCM', 354, 'PX_BINH_TRUNG'),
('HCM79_018', 'THPT Lê Quý Đôn', 'Phường Xuân Hòa, TP.HCM', 355, 'PX_XUAN_HOA'),
('HCM79_026', 'THPT Marie Curie', 'Phường Xuân Hòa, TP.HCM', 356, 'PX_XUAN_HOA'),
('HCM79_044', 'THPT Nguyễn Thị Diệu', 'Phường Xuân Hòa, TP.HCM', 357, 'PX_XUAN_HOA'),
('HCM79_045', 'THPT Nguyễn Thị Minh Khai', 'Phường Xuân Hòa, TP.HCM', 358, 'PX_XUAN_HOA'),
('HCM79_035', 'THPT Nguyễn Du', 'Phường Hòa Hưng, TP.HCM', 359, 'PX_HOA_HUNG'),
('HCM79_041', 'THPT Nguyễn Khuyến', 'Phường Hòa Hưng, TP.HCM', 360, 'PX_HOA_HUNG'),
('HCM79_082', 'THCS và THPT Diên Hồng', 'Phường Diên Hồng, TP.HCM', 361, 'PX_DIEN_HONG'),
('HCM79_067', 'THPT Trần Khai Nguyên', 'Phường An Đông, TP.HCM', 362, 'PX_AN_DONG'),
('HCM79_017', 'THPT Hùng Vương', 'Phường Chợ Lớn, TP.HCM', 363, 'PX_CHO_LON'),
('HCM79_249', 'THPT Thăng Long', 'Phường Chợ Lớn, TP.HCM', 364, 'PX_CHO_LON'),
('HCM79_025', 'THPT Mạc Đĩnh Chi', 'Phường Phú Lâm, TP.HCM', 365, 'PX_PHU_LAM'),
('HCM79_230', 'THPT Quốc Trí', 'Phường Phú Lâm, TP.HCM', 366, 'PX_PHU_LAM'),
('HCM79_006', 'THPT Bình Phú', 'Phường Bình Phú, TP.HCM', 367, 'PX_BINH_PHU'),
('HCM79_191', 'THCS và THPT Phan Bội Châu', 'Phường Bình Tây, TP.HCM', 368, 'PX_BINH_TAY'),
('HCM79_051', 'THPT Phạm Phú Thứ', 'Phường Bình Tiên, TP.HCM', 369, 'PX_BINH_TIEN'),
('HCM79_024', 'THPT Lương Văn Can', 'Phường Chánh Hưng, TP.HCM', 370, 'PX_CHANH_HUNG'),
('HCM79_049', 'THPT Nguyễn Văn Linh', 'Phường Bình Đông, TP.HCM', 371, 'PX_BINH_DONG'),
('HCM79_055', 'THPT Tạ Quang Bửu', 'Phường Bình Đông, TP.HCM', 372, 'PX_BINH_DONG'),
('HCM79_030', 'THPT Ngô Gia Tự', 'Phường Phú Định, TP.HCM', 373, 'PX_PHU_DINH'),
('HCM79_076', 'THPT Võ Văn Kiệt', 'Phường Phú Định, TP.HCM', 374, 'PX_PHU_DINH'),
('HCM79_419', 'THPT Võ Minh Đức', 'Phường Thủ Dầu Một, TP.HCM', 375, 'PX_THU_DAU_MOT'),
('HCM79_401', 'THPT An Mỹ', 'Phường Bình Dương, TP.HCM', 376, 'PX_BINH_DUONG'),
('HCM79_415', 'THPT Tây Nam', 'Phường Phú An, TP.HCM', 377, 'PX_PHU_AN'),
('HCM79_402', 'THPT Bến Cát', 'Phường Bến Cát, TP.HCM', 378, 'PX_BEN_CAT'),
('HCM79_434', 'THPT Bàu Bàng', 'Xã Bàu Bàng, TP.HCM', 379, 'XA_BAU_BANG'),
('HCM79_440', 'THPT Thanh Tuyền', 'Phường Tây Nam, TP.HCM', 380, 'PX_TAY_NAM'),
('HCM79_439', 'THPT Phước Vĩnh', 'Xã Phú Giáo, TP.HCM', 381, 'XA_PHU_GIAO'),
('HCM79_438', 'THPT Phước Hòa', 'Xã Phước Hòa, TP.HCM', 382, 'XA_PHUOC_HOA'),
('HCM79_407', 'THPT Huỳnh Văn Nghệ', 'Phường Tân Uyên, TP.HCM', 383, 'PX_TAN_UYEN'),
('HCM79_414', 'THPT Tân Phước Khánh', 'Phường Tân Khánh, TP.HCM', 384, 'PX_TAN_KHANH'),
('HCM79_416', 'THPT Thái Hòa', 'Phường Tân Khánh, TP.HCM', 385, 'PX_TAN_KHANH'),
('HCM79_436', 'THPT Lê Lợi', 'Xã Bắc Tân Uyên, TP.HCM', 386, 'XA_BAC_TAN_UYEN'),
('HCM79_441', 'THPT Thường Tân', 'Xã Thường Tân, TP.HCM', 387, 'XA_THUONG_TAN'),
('HCM79_405', 'THPT chuyên Hùng Vương', 'Phường Thủ Dầu Một, TP.HCM', 388, 'PX_THU_DAU_MOT'),
('HCM79_701', 'THPT chuyên Lê Quý Đôn', 'Phường Phước Thắng, TP.HCM', 389, 'PX_PHUOC_THANG'),
('HCM79_702', 'THPT Bà Rịa', 'Phường Bà Rịa, TP.HCM', 390, 'PX_BA_RIA'),
('HCM79_703', 'THPT Châu Thành', 'Phường Bà Rịa, TP.HCM', 391, 'PX_BA_RIA'),
('HCM79_709', 'THPT Phú Mỹ', 'Phường Phú Mỹ, TP.HCM', 392, 'PX_PHU_MY'),
('HCM79_710', 'THPT Trần Hưng Đạo - Bà Rịa - Vũng Tàu', 'Phường Tân Hải, TP.HCM', 393, 'PX_TAN_HAI'),
('HCM79_705', 'THPT Hắc Dịch', 'Phường Tân Thành, TP.HCM', 394, 'PX_TAN_THANH'),
('HCM79_740', 'THPT Phước Bửu', 'Xã Hồ Tràm, TP.HCM', 395, 'XA_HO_TRAM'),
('HCM79_745', 'THPT Xuyên Mộc', 'Xã Hồ Tràm, TP.HCM', 396, 'XA_HO_TRAM'),
('HCM79_730', 'THPT Bưng Riềng', 'Xã Xuyên Mộc, TP.HCM', 397, 'XA_XUYEN_MOC'),
('HCM79_732', 'THPT Hòa Bình', 'Xã Hòa Hội, TP.HCM', 398, 'XA_HOA_HOI'),
('HCM79_733', 'THPT Hòa Hội', 'Xã Hòa Hội, TP.HCM', 399, 'XA_HOA_HOI'),
('HCM79_734', 'THPT Long Hải - Phước Tỉnh', 'Xã Long Hải, TP.HCM', 400, 'XA_LONG_HAI'),
('HCM79_735', 'THPT Minh Đạm', 'Xã Long Hải, TP.HCM', 401, 'XA_LONG_HAI'),
('HCM79_731', 'THPT Dương Bạch Mai', 'Xã Phước Hải, TP.HCM', 402, 'XA_PHUOC_HAI'),
('HCM79_707', 'THPT Nguyễn Huệ - Bà Rịa - Vũng Tàu', 'Phường Rạch Dừa, TP.HCM', 403, 'PX_RACH_DUA'),
('HCM79_760', 'THPT Võ Thị Sáu - Côn Đảo', 'Đặc khu Côn Đảo, TP.HCM', 404, 'DK_CON_DAO'),
('HCM79_073', 'THPT Vĩnh Lộc', 'Phường Bình Tân, TP.HCM', 405, 'PX_BINH_TAN'),
('HCM79_X_BINH_CHANH', 'THPT Bình Chánh', 'Xã Bình Chánh, TP.HCM', 406, 'XA_BINH_CHANH'),
('HCM79_X_DA_PHUOC', 'THPT Đa Phước', 'Xã Bình Chánh, TP.HCM', 407, 'XA_BINH_CHANH'),
('HCM79_X_LE_MINH_XUAN', 'THPT Lê Minh Xuân', 'Xã Tân Nhựt, TP.HCM', 408, 'XA_TAN_NHUT'),
('HCM79_X_TAN_TUC', 'THPT Tân Túc', 'Xã Tân Nhựt, TP.HCM', 409, 'XA_TAN_NHUT'),
('HCM79_X_PHONG_PHU', 'THPT Phong Phú', 'Xã Bình Hưng, TP.HCM', 410, 'XA_BINH_HUNG'),
('HCM79_X_CAN_THANH', 'THPT Cần Thạnh', 'Xã Cần Giờ, TP.HCM', 411, 'XA_CAN_GIO'),
('HCM79_X_AN_NGHIA', 'THPT An Nghĩa', 'Xã An Thới Đông, TP.HCM', 412, 'XA_AN_THOI_DONG'),
('HCM79_X_THANH_AN', 'THCS và THPT Thạnh An', 'Xã Thạnh An, TP.HCM', 413, 'XA_THANH_AN_CAN_GIO'),
('HCM79_X_LONG_THOI', 'THPT Long Thới', 'Xã Hiệp Phước, TP.HCM', 414, 'XA_HIEP_PHUOC'),
('HCM79_X_PHUOC_KIEN', 'THPT Phước Kiển', 'Xã Nhà Bè, TP.HCM', 415, 'XA_NHA_BE'),
('HCM79_X_DUONG_VAN_DUONG', 'THPT Dương Văn Dương', 'Xã Nhà Bè, TP.HCM', 416, 'XA_NHA_BE'),
('HCM79_X_TRUNG_PHU', 'THPT Trung Phú', 'Xã Củ Chi, TP.HCM', 417, 'XA_CU_CHI'),
('HCM79_X_CU_CHI', 'THPT Củ Chi', 'Xã Củ Chi, TP.HCM', 418, 'XA_CU_CHI'),
('HCM79_X_AN_NHON_TAY', 'THPT An Nhơn Tây', 'Xã An Nhơn Tây, TP.HCM', 419, 'XA_AN_NHON_TAY'),
('HCM79_X_QUANG_TRUNG', 'THPT Quang Trung', 'Xã Củ Chi, TP.HCM', 420, 'XA_CU_CHI'),
('HCM79_X_TAN_THONG_HOI', 'THPT Tân Thông Hội', 'Xã Tân An Hội, TP.HCM', 421, 'XA_TAN_AN_HOI'),
('HCM79_X_TRUNG_LAP', 'THPT Trung Lập', 'Xã An Nhơn Tây, TP.HCM', 422, 'XA_AN_NHON_TAY'),
('HCM79_X_NGUYEN_HUU_TIEN', 'THPT Nguyễn Hữu Tiến', 'Xã Bà Điểm, TP.HCM', 423, 'XA_BA_DIEM'),
('HCM79_X_PHAM_VAN_SANG', 'THPT Phạm Văn Sáng', 'Xã Xuân Thới Sơn, TP.HCM', 424, 'XA_XUAN_THOI_SON'),
('HCM79_X_HO_THI_BI', 'THPT Hồ Thị Bi', 'Xã Hóc Môn, TP.HCM', 425, 'XA_HOC_MON'),
('HCM79_X_NGUYEN_HUU_CAU', 'THPT Nguyễn Hữu Cầu', 'Xã Hóc Môn, TP.HCM', 426, 'XA_HOC_MON'),
('HCM79_X_BA_DIEM', 'THPT Bà Điểm', 'Xã Bà Điểm, TP.HCM', 427, 'XA_BA_DIEM'),
('HCM79_X_NGUYEN_VAN_CU', 'THPT Nguyễn Văn Cừ', 'Xã Hóc Môn, TP.HCM', 428, 'XA_HOC_MON'),
('HCM79_X_NGUYEN_DINH_CHIEU_BD', 'THPT Nguyễn Đình Chiểu', 'Phường Phú Lợi, TP.HCM', 429, 'PX_PHU_LOI'),
('HCM79_X_NGUYEN_TRAI_BD', 'THPT Nguyễn Trãi - Bình Dương', 'Phường Bình Dương, TP.HCM', 430, 'PX_BINH_DUONG'),
('HCM79_X_TRAN_VAN_ON', 'THPT Trần Văn Ơn', 'Phường Thuận An, TP.HCM', 431, 'PX_THUAN_AN'),
('HCM79_X_TRINH_HOAI_DUC', 'THPT Trịnh Hoài Đức', 'Phường Thuận An, TP.HCM', 432, 'PX_THUAN_AN'),
('HCM79_X_NGUYEN_KHUYEN_BD', 'THPT Nguyễn Khuyến - Bình Dương', 'Phường Bình Dương, TP.HCM', 433, 'PX_BINH_DUONG'),
('HCM79_X_BINH_AN', 'THPT Bình An', 'Phường Đông Hòa, TP.HCM', 434, 'PX_DONG_HOA'),
('HCM79_X_DI_AN', 'THPT Dĩ An', 'Phường Dĩ An, TP.HCM', 435, 'PX_DI_AN'),
('HCM79_X_NGUYEN_AN_NINH_BD', 'THPT Nguyễn An Ninh - Bình Dương', 'Phường Dĩ An, TP.HCM', 436, 'PX_DI_AN'),
('HCM79_X_NGUYEN_THI_MINH_KHAI_BD', 'THPT Nguyễn Thị Minh Khai - Bình Dương', 'Phường Bình Dương, TP.HCM', 437, 'PX_BINH_DUONG'),
('HCM79_X_LE_QUY_DON_BR', 'THPT chuyên Lê Quý Đôn', 'Phường Phước Thắng, TP.HCM', 438, 'PX_PHUOC_THANG'),
('HCM79_X_NGUYEN_VAN_CU_BR', 'THPT Nguyễn Văn Cừ - Bà Rịa - Vũng Tàu', 'Xã Xuân Sơn, TP.HCM', 439, 'XA_XUAN_SON'),
('HCM79_X_NGUYEN_DU_BR', 'THPT Nguyễn Du - Bà Rịa - Vũng Tàu', 'Xã Ngãi Giao, TP.HCM', 440, 'XA_NGAI_GIAO'),
('HCM79_X_NGUYEN_TRAI_BR', 'THPT Nguyễn Trãi - Bà Rịa - Vũng Tàu', 'Xã Ngãi Giao, TP.HCM', 441, 'XA_NGAI_GIAO'),
('HCM79_X_TRAN_PHU_BR', 'THPT Trần Phú - Bà Rịa - Vũng Tàu', 'Xã Kim Long, TP.HCM', 442, 'XA_KIM_LONG'),
('HCM79_X_NGO_QUYEN_BR', 'THPT Ngô Quyền - Bà Rịa - Vũng Tàu', 'Xã Nghĩa Thành, TP.HCM', 443, 'XA_NGHIA_THANH'),
('HCM79_X_NGUYEN_BINH_KHIEM', 'THPT Nguyễn Bỉnh Khiêm', 'Phường Tam Long, TP.HCM', 444, 'PX_TAM_LONG'),
('HCM79_X_HOA_HOI', 'THPT Hòa Hội', 'Xã Hòa Hội, TP.HCM', 445, 'XA_HOA_HOI'),
('HCM79_036', 'THPT Nguyễn Hiền', 'Phường Bình Thới, TP.HCM', 446, 'PX_BINH_THOI'),
('HCM79_235', 'THPT Trần Quốc Tuấn', 'Phường Bình Thới, TP.HCM', 447, 'PX_BINH_THOI'),
('HCM79_237', 'THPT Việt Mỹ Anh', 'Phường Bình Thới, TP.HCM', 448, 'PX_BINH_THOI'),
('HCM79_027', 'THPT Nam Kỳ Khởi Nghĩa', 'Phường Minh Phụng, TP.HCM', 449, 'PX_MINH_PHUNG'),
('HCM79_040', 'THPT Nguyễn Hữu Thọ', 'Phường Xóm Chiếu, TP.HCM', 450, 'PX_XOM_CHIEU'),
('HCM79_047', 'THPT Nguyễn Trãi', 'Phường Xóm Chiếu, TP.HCM', 451, 'PX_XOM_CHIEU'),
('HCM79_001', 'THPT chuyên Lê Hồng Phong', 'Phường Chợ Quán, TP.HCM', 452, 'PX_CHO_QUAN');

-- Chuẩn hóa sức chứa mẫu cho kiểm thử; không thay chỉ tiêu theo kỳ tuyển sinh.
UPDATE TRUONG_THPT
SET khaNangTiepNhan = 300 + MOD(CRC32(maTruongTHPT), 201)
WHERE LEFT(maTruongTHPT, 6) = 'HCM79_';
UPDATE TRUONG_THPT SET khaNangTiepNhan = 300 WHERE maTruongTHPT = 'THPT01';
UPDATE TRUONG_THPT SET khaNangTiepNhan = 350 WHERE maTruongTHPT = 'THPT02';
UPDATE TRUONG_THPT SET khaNangTiepNhan = 400 WHERE maTruongTHPT = 'THPT03';
UPDATE TRUONG_THPT SET khaNangTiepNhan = 450 WHERE maTruongTHPT = 'HCM79_227';


-- ===== demo_kh2027_quotas.sql =====

-- Tạo chỉ tiêu Hệ Thường theo sức chứa cho mọi trường trừ bốn trường để người dùng tự cấu hình.
USE tuyen_sinh_10;
SET NAMES utf8mb4;

DELETE FROM CHI_TIEU_TUYEN_SINH
WHERE maKeHoach = 'KH2027'
  AND maTruongTHPT IN ('THPT01', 'THPT02', 'THPT03', 'HCM79_227');

UPDATE CHI_TIEU_TUYEN_SINH ct
JOIN TRUONG_THPT thpt ON thpt.maTruongTHPT = ct.maTruongTHPT
SET ct.soLuongChiTieu = thpt.khaNangTiepNhan,
    ct.trangThaiPheDuyet = 'Đã phê duyệt'
WHERE ct.maKeHoach = 'KH2027'
  AND ct.maHeXetTuyen = 'HE_THUONG'
  AND ct.maTruongTHPT NOT IN ('THPT01', 'THPT02', 'THPT03', 'HCM79_227');

INSERT INTO CHI_TIEU_TUYEN_SINH
    (maChiTieu, maTruongTHPT, maKeHoach, maHeXetTuyen, soLuongChiTieu, trangThaiPheDuyet)
SELECT CONCAT('CT27_', LEFT(MD5(thpt.maTruongTHPT), 12)), thpt.maTruongTHPT, 'KH2027', 'HE_THUONG', thpt.khaNangTiepNhan, 'Đã phê duyệt'
FROM TRUONG_THPT thpt
WHERE thpt.maTruongTHPT NOT IN ('THPT01', 'THPT02', 'THPT03', 'HCM79_227')
  AND NOT EXISTS (
      SELECT 1 FROM CHI_TIEU_TUYEN_SINH ct
      WHERE ct.maKeHoach = 'KH2027'
        AND ct.maTruongTHPT = thpt.maTruongTHPT
        AND ct.maHeXetTuyen = 'HE_THUONG'
  );


-- ===== demo_kt2026_completed.sql =====

-- DEMO ONLY: synthetic, completed 2026-2027 candidate workflow.
-- This dataset belongs to KT2026/KH2026 only; it does not modify KT2027/KH2027.
-- Import after the production schema/catalog and production_2026_approved_quotas.sql.
-- 36 demo candidates; logins ts26_01 ... ts26_36 use password Test2026!.

SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
START TRANSACTION;

-- The three operational staff accounts are kept as-is. Add six clearly named
-- demo candidate accounts so the historical student rows satisfy their FK.
INSERT INTO nguoi_dung
    (maNguoiDung,tenDangNhap,matKhauHash,hoTen,trangThaiTaiKhoan,soLanDangNhapSai)
VALUES
('ND_TS26_01','ts26_01','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Lê Minh Khôi','Hoạt động',0),
('ND_TS26_02','ts26_02','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Nguyễn Ngọc Bảo Trân','Hoạt động',0),
('ND_TS26_03','ts26_03','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Phạm Gia Huy','Hoạt động',0),
('ND_TS26_04','ts26_04','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Võ Hoàng Yến','Hoạt động',0),
('ND_TS26_05','ts26_05','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Đặng Quốc Bảo','Hoạt động',0),
('ND_TS26_06','ts26_06','$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK','Hoàng Thảo Vy','Hoạt động',0)
ON DUPLICATE KEY UPDATE hoTen=VALUES(hoTen),trangThaiTaiKhoan='Hoạt động';

INSERT IGNORE INTO nguoi_dung_vai_tro (maNguoiDung,maVaiTro)
VALUES ('ND_TS26_01','VT_TS'),('ND_TS26_02','VT_TS'),('ND_TS26_03','VT_TS'),
       ('ND_TS26_04','VT_TS'),('ND_TS26_05','VT_TS'),('ND_TS26_06','VT_TS');

INSERT INTO thi_sinh
    (maThiSinh,cccdMaDinhDanh,hoTen,ngaySinh,gioiTinh,diaChi,maTruongTHCS,maNguoiDung)
VALUES
('TS26_01','TEST26TS0001','Lê Minh Khôi','2011-03-15','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_01'),
('TS26_02','TEST26TS0002','Nguyễn Ngọc Bảo Trân','2011-07-22','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_02'),
('TS26_03','TEST26TS0003','Phạm Gia Huy','2011-01-10','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_03'),
('TS26_04','TEST26TS0004','Võ Hoàng Yến','2011-09-05','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_04'),
('TS26_05','TEST26TS0005','Đặng Quốc Bảo','2011-11-18','Nam','TP. Hồ Chí Minh','THCS01','ND_TS26_05'),
('TS26_06','TEST26TS0006','Hoàng Thảo Vy','2011-05-30','Nữ','TP. Hồ Chí Minh','THCS01','ND_TS26_06')
ON DUPLICATE KEY UPDATE hoTen=VALUES(hoTen),maTruongTHCS=VALUES(maTruongTHCS);

INSERT INTO ho_so_du_thi
    (maHoSo,maThiSinh,maKyThi,ngayLap,trangThai,ngayDuyet,ghiChu)
VALUES
('HS26_01','TS26_01','KT2026','2026-05-10','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),
('HS26_02','TS26_02','KT2026','2026-05-10','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),
('HS26_03','TS26_03','KT2026','2026-05-11','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),
('HS26_04','TS26_04','KT2026','2026-05-11','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),
('HS26_05','TS26_05','KT2026','2026-05-11','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử'),
('HS26_06','TS26_06','KT2026','2026-05-11','Đã duyệt','2026-05-12','Hồ sơ dữ liệu kiểm thử lịch sử')
ON DUPLICATE KEY UPDATE trangThai=VALUES(trangThai),ngayDuyet=VALUES(ngayDuyet);

INSERT INTO quy_tac_xet_tuyen (maQuyTac,tenQuyTac,noiDungQuyTac,trangThaiApDung)
VALUES ('QT26_2026','Quy tắc xét tuyển lớp 10 năm học 2026–2027',
'{"congThuc":"Toan + Van + Anh + UuTien","heSoToan":1,"heSoVan":1,"heSoAnh":1,"heSoMonChuyen":2,"diemUuTienToiDa":2,"diemLiet":0,"xetTheoThuTuNV":true}',
'Đã áp dụng')
ON DUPLICATE KEY UPDATE tenQuyTac=VALUES(tenQuyTac),noiDungQuyTac=VALUES(noiDungQuyTac),trangThaiApDung=VALUES(trangThaiApDung);

-- One closed 2026 exam room and three subject bags; separate from KT2027.
INSERT IGNORE INTO dia_diem_thi (maDiaDiem,tenDiaDiem,diaChi,soPhongThi,sucChua,ghiChu)
VALUES ('DD26_NGO_SI_LIEN','Điểm thi THCS Ngô Sĩ Liên','Tân Bình, TP. Hồ Chí Minh',1,24,'Điểm thi tuyển sinh vào lớp 10 năm học 2026–2027');
INSERT IGNORE INTO phong_thi (maPhong,maDiaDiem,tenPhong,sucChua,trangThai)
VALUES ('P26_NGO_SI_LIEN_01','DD26_NGO_SI_LIEN','Phòng thi 01',24,'Đã sử dụng');
INSERT IGNORE INTO ca_thi (maCaThi,maKyThi,maMon,tenCa,thoiGianBatDau,thoiGianKetThuc) VALUES
('CA26_VAN','KT2026','MON_VAN','Ngữ văn KT2026','2026-06-06 08:00:00','2026-06-06 10:00:00'),
('CA26_ANH','KT2026','MON_ANH','Tiếng Anh KT2026','2026-06-06 14:00:00','2026-06-06 15:30:00'),
('CA26_TOAN','KT2026','MON_TOAN','Toán KT2026','2026-06-07 08:00:00','2026-06-07 10:00:00');

INSERT IGNORE INTO tui_bai_thi (maTuiBaiThi,maKyThi,maMon,maPhong,maBi,trangThai) VALUES
('T26_VAN','KT2026','MON_VAN','P26_NGO_SI_LIEN_01','BI26_VAN','Đã chấm xong'),
('T26_ANH','KT2026','MON_ANH','P26_NGO_SI_LIEN_01','BI26_ANH','Đã chấm xong'),
('T26_TOAN','KT2026','MON_TOAN','P26_NGO_SI_LIEN_01','BI26_TOAN','Đã chấm xong');

INSERT INTO phan_bo_thi_sinh (maPhanBo,maHoSo,maPhong,soBaoDanh,trangThai) VALUES
('PB26_01','HS26_01','P26_NGO_SI_LIEN_01','260001','Đã phân bổ'),
('PB26_02','HS26_02','P26_NGO_SI_LIEN_01','260002','Đã phân bổ'),
('PB26_03','HS26_03','P26_NGO_SI_LIEN_01','260003','Đã phân bổ'),
('PB26_04','HS26_04','P26_NGO_SI_LIEN_01','260004','Đã phân bổ'),
('PB26_05','HS26_05','P26_NGO_SI_LIEN_01','260005','Đã phân bổ'),
('PB26_06','HS26_06','P26_NGO_SI_LIEN_01','260006','Đã phân bổ')
ON DUPLICATE KEY UPDATE maPhong=VALUES(maPhong),soBaoDanh=VALUES(soBaoDanh),trangThai=VALUES(trangThai);

INSERT INTO bai_thi (maBaiThi,maPhanBo,maMon,maTuiBaiThi,maPhach,trangThai) VALUES
('BT26_01_V','PB26_01','MON_VAN','T26_VAN','P26V001','Đã chấm xong'),('BT26_01_A','PB26_01','MON_ANH','T26_ANH','P26A001','Đã chấm xong'),('BT26_01_T','PB26_01','MON_TOAN','T26_TOAN','P26T001','Đã chấm xong'),
('BT26_02_V','PB26_02','MON_VAN','T26_VAN','P26V002','Đã chấm xong'),('BT26_02_A','PB26_02','MON_ANH','T26_ANH','P26A002','Đã chấm xong'),('BT26_02_T','PB26_02','MON_TOAN','T26_TOAN','P26T002','Đã chấm xong'),
('BT26_03_V','PB26_03','MON_VAN','T26_VAN','P26V003','Đã chấm xong'),('BT26_03_A','PB26_03','MON_ANH','T26_ANH','P26A003','Đã chấm xong'),('BT26_03_T','PB26_03','MON_TOAN','T26_TOAN','P26T003','Đã chấm xong'),
('BT26_04_V','PB26_04','MON_VAN','T26_VAN','P26V004','Đã chấm xong'),('BT26_04_A','PB26_04','MON_ANH','T26_ANH','P26A004','Đã chấm xong'),('BT26_04_T','PB26_04','MON_TOAN','T26_TOAN','P26T004','Đã chấm xong'),
('BT26_05_V','PB26_05','MON_VAN','T26_VAN','P26V005','Đã chấm xong'),('BT26_05_A','PB26_05','MON_ANH','T26_ANH','P26A005','Đã chấm xong'),('BT26_05_T','PB26_05','MON_TOAN','T26_TOAN','P26T005','Đã chấm xong'),
('BT26_06_V','PB26_06','MON_VAN','T26_VAN','P26V006','Đã chấm xong'),('BT26_06_A','PB26_06','MON_ANH','T26_ANH','P26A006','Đã chấm xong'),('BT26_06_T','PB26_06','MON_TOAN','T26_TOAN','P26T006','Đã chấm xong')
ON DUPLICATE KEY UPDATE maPhanBo=VALUES(maPhanBo),maMon=VALUES(maMon),maTuiBaiThi=VALUES(maTuiBaiThi),maPhach=VALUES(maPhach),trangThai=VALUES(trangThai);

INSERT INTO diem_thi (maDiemThi,maBaiThi,diem,trangThai,nguoiCapNhat,thoiGianCapNhat,thoiGianChot) VALUES
('DT26_01_V','BT26_01_V',9.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_01_A','BT26_01_A',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_01_T','BT26_01_T',9.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),
('DT26_02_V','BT26_02_V',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_02_A','BT26_02_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_02_T','BT26_02_T',8.75,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),
('DT26_03_V','BT26_03_V',9.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_03_A','BT26_03_A',7.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_03_T','BT26_03_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),
('DT26_04_V','BT26_04_V',8.75,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_04_A','BT26_04_A',7.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_04_T','BT26_04_T',8.50,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),
('DT26_05_V','BT26_05_V',8.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_05_A','BT26_05_A',7.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_05_T','BT26_05_T',8.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),
('DT26_06_V','BT26_06_V',0.00,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_06_A','BT26_06_A',7.25,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'),('DT26_06_T','BT26_06_T',7.75,'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00')
ON DUPLICATE KEY UPDATE diem=VALUES(diem),trangThai=VALUES(trangThai),nguoiCapNhat=VALUES(nguoiCapNhat),thoiGianCapNhat=VALUES(thoiGianCapNhat),thoiGianChot=VALUES(thoiGianChot);

INSERT INTO nguyen_vong
    (maNguyenVong,maHoSo,maTruongTHPT,maHeXetTuyen,thuTuUuTien,trangThai,thoiGianXacNhan,thoiGianCapNhat)
VALUES
('NV26_01_1','HS26_01','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 08:30:00','2026-05-15 08:30:00'),('NV26_01_2','HS26_01','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 08:30:00','2026-05-15 08:30:00'),
('NV26_02_1','HS26_02','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 09:00:00','2026-05-15 09:00:00'),('NV26_02_2','HS26_02','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 09:00:00','2026-05-15 09:00:00'),
('NV26_03_1','HS26_03','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 09:15:00','2026-05-15 09:15:00'),('NV26_03_2','HS26_03','THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-15 09:15:00','2026-05-15 09:15:00'),
('NV26_04_1','HS26_04','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 10:00:00','2026-05-15 10:00:00'),('NV26_04_2','HS26_04','THPT03','HE_THUONG',2,'Đã xác nhận','2026-05-15 10:00:00','2026-05-15 10:00:00'),
('NV26_05_1','HS26_05','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 10:20:00','2026-05-15 10:20:00'),
('NV26_06_1','HS26_06','THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-15 11:00:00','2026-05-15 11:00:00')
ON DUPLICATE KEY UPDATE maTruongTHPT=VALUES(maTruongTHPT),thuTuUuTien=VALUES(thuTuUuTien),trangThai=VALUES(trangThai),thoiGianXacNhan=VALUES(thoiGianXacNhan);

INSERT INTO ket_qua_xet_tuyen
    (maKetQua,maHoSo,maTruongTrungTuyen,maQuyTac,tongDiemXetTuyen,nguyenVongTrungTuyen,ketQua,trangThai,nguoiPheDuyet,thoiGianPheDuyet)
VALUES
('KQ26_01','HS26_01','THPT01','QT26_2026',26.75,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),
('KQ26_02','HS26_02','THPT01','QT26_2026',24.75,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),
('KQ26_03','HS26_03','THPT01','QT26_2026',24.75,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),
('KQ26_04','HS26_04','THPT01','QT26_2026',24.75,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),
('KQ26_05','HS26_05','THPT01','QT26_2026',23.50,1,'Trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'),
('KQ26_06','HS26_06',NULL,'QT26_2026',15.00,NULL,'Không trúng tuyển','Đã phê duyệt','ND_SO01','2026-06-20 09:00:00')
ON DUPLICATE KEY UPDATE maTruongTrungTuyen=VALUES(maTruongTrungTuyen),maQuyTac=VALUES(maQuyTac),tongDiemXetTuyen=VALUES(tongDiemXetTuyen),nguyenVongTrungTuyen=VALUES(nguyenVongTrungTuyen),ketQua=VALUES(ketQua),trangThai=VALUES(trangThai),nguoiPheDuyet=VALUES(nguoiPheDuyet),thoiGianPheDuyet=VALUES(thoiGianPheDuyet);

INSERT INTO danh_sach_trung_tuyen
    (maDanhSach,maTruongTHPT,maKyThi,trangThaiTiepNhan,nguoiTiepNhan,thoiGianTiepNhan)
VALUES ('DS26_01','THPT01','KT2026','Đã tiếp nhận','ND_THPT01','2026-06-25 09:00:00')
ON DUPLICATE KEY UPDATE trangThaiTiepNhan=VALUES(trangThaiTiepNhan),nguoiTiepNhan=VALUES(nguoiTiepNhan),thoiGianTiepNhan=VALUES(thoiGianTiepNhan);

INSERT IGNORE INTO chi_tiet_ds_trung_tuyen (maDanhSach,maKetQua)
VALUES ('DS26_01','KQ26_01'),('DS26_01','KQ26_02'),('DS26_01','KQ26_03'),('DS26_01','KQ26_04'),('DS26_01','KQ26_05');

INSERT INTO ho_so_nhap_hoc (maHoSoNhapHoc,maKetQua,tinhTrangHoSo,ngayNop,ghiChu) VALUES
('NH26_01','KQ26_01','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),
('NH26_02','KQ26_02','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),
('NH26_03','KQ26_03','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),
('NH26_04','KQ26_04','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'),
('NH26_05','KQ26_05','Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử')
ON DUPLICATE KEY UPDATE tinhTrangHoSo=VALUES(tinhTrangHoSo),ngayNop=VALUES(ngayNop),ghiChu=VALUES(ghiChu);

INSERT INTO xac_nhan_nhap_hoc (maXacNhan,maHoSoNhapHoc,trangThaiNhapHoc,maCanBo,thoiGianXacNhan,ghiChu) VALUES
('XN26_01','NH26_01','Đã nhập học','ND_THPT01','2026-06-28 09:00:00','Dữ liệu kiểm thử lịch sử'),
('XN26_02','NH26_02','Đã nhập học','ND_THPT01','2026-06-28 09:10:00','Dữ liệu kiểm thử lịch sử'),
('XN26_03','NH26_03','Đã nhập học','ND_THPT01','2026-06-28 09:20:00','Dữ liệu kiểm thử lịch sử'),
('XN26_04','NH26_04','Đã nhập học','ND_THPT01','2026-06-28 09:30:00','Dữ liệu kiểm thử lịch sử'),
('XN26_05','NH26_05','Đã nhập học','ND_THPT01','2026-06-28 09:40:00','Dữ liệu kiểm thử lịch sử')
ON DUPLICATE KEY UPDATE trangThaiNhapHoc=VALUES(trangThaiNhapHoc),maCanBo=VALUES(maCanBo),thoiGianXacNhan=VALUES(thoiGianXacNhan),ghiChu=VALUES(ghiChu);

-- Add 30 more demo applicants (07-36): total 36; 30 admitted/enrolled and 6 not admitted.
CREATE TEMPORARY TABLE tmp_ts26_more (
    n INT PRIMARY KEY, hoTen VARCHAR(100) NOT NULL, ngaySinh DATE NOT NULL,
    gioiTinh VARCHAR(20) NOT NULL, diemVan DECIMAL(4,2) NOT NULL,
    diemAnh DECIMAL(4,2) NOT NULL, diemToan DECIMAL(4,2) NOT NULL,
    trungTuyen TINYINT NOT NULL
) ENGINE=MEMORY DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO tmp_ts26_more (n,hoTen,ngaySinh,gioiTinh,diemVan,diemAnh,diemToan,trungTuyen) VALUES
(7,'Nguyễn Hoàng An','2011-02-14','Nam',9,8,8,1),
(8,'Trần Ngọc Anh','2011-06-22','Nữ',8.5,9,7.5,1),
(9,'Lê Gia Bảo','2011-01-08','Nam',9,7.5,8.5,1),
(10,'Phạm Minh Châu','2011-08-13','Nữ',7.5,8.5,8,1),
(11,'Võ Thanh Duy','2011-11-04','Nam',8,8,8.5,1),
(12,'Nguyễn Quỳnh Giao','2011-04-19','Nữ',9.5,7.5,8,1),
(13,'Đặng Hoàng Long','2011-03-21','Nam',8,9,8,1),
(14,'Bùi Thảo My','2011-09-17','Nữ',8.5,8,8.5,1),
(15,'Phan Quốc Nam','2011-12-09','Nam',7.5,8.5,8,1),
(16,'Trần Minh Ngọc','2011-05-23','Nữ',9,8,7.5,1),
(17,'Đỗ Khánh Phương','2011-07-11','Nữ',8,8.5,8,1),
(18,'Huỳnh Gia Phúc','2011-10-06','Nam',7.5,8,9,1),
(19,'Nguyễn Nhật Quang','2011-02-28','Nam',8.5,8,8,1),
(20,'Lê Hoài Thương','2011-06-03','Nữ',8,7.5,8.5,1),
(21,'Phạm Đức Tín','2011-01-25','Nam',8.5,8.5,7.5,1),
(22,'Vũ Ngọc Uyên','2011-04-07','Nữ',9,8.5,8,1),
(23,'Trần Anh Vũ','2011-09-28','Nam',7.5,8,8.5,1),
(24,'Nguyễn Bảo Yến','2011-03-16','Nữ',8.5,9,8,1),
(25,'Đinh Minh Khang','2011-12-20','Nam',8,8,8,1),
(26,'Mai Hà Linh','2011-05-01','Nữ',9.5,8,8.5,1),
(27,'Nguyễn Tuấn Minh','2011-08-02','Nam',8,7.5,9,1),
(28,'Lâm Thùy Nhi','2011-06-19','Nữ',8.5,8,7.5,1),
(29,'Phạm Quang Phúc','2011-10-12','Nam',7.5,9,8,1),
(30,'Nguyễn Tường Vy','2011-02-06','Nữ',9,8,8.5,1),
(31,'Võ Đức Anh','2011-04-27','Nam',8,8.5,8,1),
(32,'Trần Đức Bình','2011-11-15','Nam',0,6,7,0),
(33,'Lê Thị Cẩm','2011-07-24','Nữ',0,7,6.5,0),
(34,'Nguyễn Thanh Dũng','2011-03-11','Nam',0,5.5,7,0),
(35,'Phạm Mai Hương','2011-08-26','Nữ',0,7.5,6,0),
(36,'Đỗ Anh Kiệt','2011-01-30','Nam',0,6.5,7.5,0);

INSERT INTO nguoi_dung (maNguoiDung,tenDangNhap,matKhauHash,hoTen,trangThaiTaiKhoan,soLanDangNhapSai)
SELECT CONCAT('ND_TS26_',LPAD(n,2,'0')),CONCAT('ts26_',LPAD(n,2,'0')),
       '$2y$10$M86pImAjnMq/HyzHZQI5z.1R60vQfsfS3tu1jnp06S6HxAK1XSIrK',hoTen,'Hoạt động',0
FROM tmp_ts26_more
ON DUPLICATE KEY UPDATE hoTen=VALUES(hoTen),trangThaiTaiKhoan='Hoạt động';
INSERT IGNORE INTO nguoi_dung_vai_tro (maNguoiDung,maVaiTro)
SELECT CONCAT('ND_TS26_',LPAD(n,2,'0')),'VT_TS' FROM tmp_ts26_more;
INSERT INTO thi_sinh (maThiSinh,cccdMaDinhDanh,hoTen,ngaySinh,gioiTinh,diaChi,maTruongTHCS,maNguoiDung)
SELECT CONCAT('TS26_',LPAD(n,2,'0')),CONCAT('TEST26TS',LPAD(n,4,'0')),hoTen,ngaySinh,gioiTinh,
       'TP. Hồ Chí Minh','THCS01',CONCAT('ND_TS26_',LPAD(n,2,'0'))
FROM tmp_ts26_more
ON DUPLICATE KEY UPDATE hoTen=VALUES(hoTen),ngaySinh=VALUES(ngaySinh),gioiTinh=VALUES(gioiTinh),maTruongTHCS=VALUES(maTruongTHCS);
INSERT INTO ho_so_du_thi (maHoSo,maThiSinh,maKyThi,ngayLap,trangThai,ngayDuyet,ghiChu)
SELECT CONCAT('HS26_',LPAD(n,2,'0')),CONCAT('TS26_',LPAD(n,2,'0')),'KT2026','2026-05-12','Đã duyệt','2026-05-13','Hồ sơ dữ liệu kiểm thử lịch sử'
FROM tmp_ts26_more
ON DUPLICATE KEY UPDATE trangThai=VALUES(trangThai),ngayDuyet=VALUES(ngayDuyet);
INSERT INTO phan_bo_thi_sinh (maPhanBo,maHoSo,maPhong,soBaoDanh,trangThai)
SELECT CONCAT('PB26_',LPAD(n,2,'0')),CONCAT('HS26_',LPAD(n,2,'0')),'P26_NGO_SI_LIEN_01',CONCAT('260',LPAD(n,3,'0')),'Đã phân bổ'
FROM tmp_ts26_more
ON DUPLICATE KEY UPDATE maPhong=VALUES(maPhong),soBaoDanh=VALUES(soBaoDanh),trangThai=VALUES(trangThai);

INSERT INTO bai_thi (maBaiThi,maPhanBo,maMon,maTuiBaiThi,maPhach,trangThai)
SELECT CONCAT('BT26_',LPAD(a.n,2,'0'),'_',s.sfx),CONCAT('PB26_',LPAD(a.n,2,'0')),
       s.maMon,s.maTui,CONCAT('P26',s.sfx,LPAD(a.n,3,'0')),'Đã chấm xong'
FROM tmp_ts26_more a
CROSS JOIN (
    SELECT 'V' AS sfx,'MON_VAN' AS maMon,'T26_VAN' AS maTui UNION ALL
    SELECT 'A','MON_ANH','T26_ANH' UNION ALL SELECT 'T','MON_TOAN','T26_TOAN'
) s
WHERE 1=1
ON DUPLICATE KEY UPDATE maPhanBo=VALUES(maPhanBo),maMon=VALUES(maMon),maTuiBaiThi=VALUES(maTuiBaiThi),maPhach=VALUES(maPhach),trangThai=VALUES(trangThai);
INSERT INTO diem_thi (maDiemThi,maBaiThi,diem,trangThai,nguoiCapNhat,thoiGianCapNhat,thoiGianChot)
SELECT CONCAT('DT26_',LPAD(a.n,2,'0'),'_',s.sfx),CONCAT('BT26_',LPAD(a.n,2,'0'),'_',s.sfx),
       CASE s.sfx WHEN 'V' THEN a.diemVan WHEN 'A' THEN a.diemAnh ELSE a.diemToan END,
       'Đã chốt','ND_SO01','2026-06-15 16:00:00','2026-06-15 16:00:00'
FROM tmp_ts26_more a
CROSS JOIN (SELECT 'V' AS sfx UNION ALL SELECT 'A' UNION ALL SELECT 'T') s
WHERE 1=1
ON DUPLICATE KEY UPDATE diem=VALUES(diem),trangThai=VALUES(trangThai),nguoiCapNhat=VALUES(nguoiCapNhat),thoiGianCapNhat=VALUES(thoiGianCapNhat),thoiGianChot=VALUES(thoiGianChot);

INSERT INTO nguyen_vong (maNguyenVong,maHoSo,maTruongTHPT,maHeXetTuyen,thuTuUuTien,trangThai,thoiGianXacNhan,thoiGianCapNhat)
SELECT CONCAT('NV26_',LPAD(n,2,'0'),'_1'),CONCAT('HS26_',LPAD(n,2,'0')),'THPT01','HE_THUONG',1,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'
FROM tmp_ts26_more
UNION ALL
SELECT CONCAT('NV26_',LPAD(n,2,'0'),'_2'),CONCAT('HS26_',LPAD(n,2,'0')),'THPT02','HE_THUONG',2,'Đã xác nhận','2026-05-16 09:00:00','2026-05-16 09:00:00'
FROM tmp_ts26_more WHERE trungTuyen=1
ON DUPLICATE KEY UPDATE maTruongTHPT=VALUES(maTruongTHPT),thuTuUuTien=VALUES(thuTuUuTien),trangThai=VALUES(trangThai),thoiGianXacNhan=VALUES(thoiGianXacNhan);

INSERT INTO ket_qua_xet_tuyen (maKetQua,maHoSo,maTruongTrungTuyen,maQuyTac,tongDiemXetTuyen,nguyenVongTrungTuyen,ketQua,trangThai,nguoiPheDuyet,thoiGianPheDuyet)
SELECT CONCAT('KQ26_',LPAD(n,2,'0')),CONCAT('HS26_',LPAD(n,2,'0')),
       IF(trungTuyen=1,'THPT01',NULL),'QT26_2026',diemVan+diemAnh+diemToan,
       IF(trungTuyen=1,1,NULL),IF(trungTuyen=1,'Trúng tuyển','Không trúng tuyển'),
       'Đã phê duyệt','ND_SO01','2026-06-20 09:00:00'
FROM tmp_ts26_more
ON DUPLICATE KEY UPDATE maTruongTrungTuyen=VALUES(maTruongTrungTuyen),maQuyTac=VALUES(maQuyTac),tongDiemXetTuyen=VALUES(tongDiemXetTuyen),nguyenVongTrungTuyen=VALUES(nguyenVongTrungTuyen),ketQua=VALUES(ketQua),trangThai=VALUES(trangThai),nguoiPheDuyet=VALUES(nguoiPheDuyet),thoiGianPheDuyet=VALUES(thoiGianPheDuyet);

INSERT IGNORE INTO chi_tiet_ds_trung_tuyen (maDanhSach,maKetQua)
SELECT 'DS26_01',CONCAT('KQ26_',LPAD(n,2,'0')) FROM tmp_ts26_more WHERE trungTuyen=1;
INSERT INTO ho_so_nhap_hoc (maHoSoNhapHoc,maKetQua,tinhTrangHoSo,ngayNop,ghiChu)
SELECT CONCAT('NH26_',LPAD(n,2,'0')),CONCAT('KQ26_',LPAD(n,2,'0')),'Đã nộp','2026-06-27','Dữ liệu kiểm thử lịch sử'
FROM tmp_ts26_more WHERE trungTuyen=1
ON DUPLICATE KEY UPDATE tinhTrangHoSo=VALUES(tinhTrangHoSo),ngayNop=VALUES(ngayNop),ghiChu=VALUES(ghiChu);
INSERT INTO xac_nhan_nhap_hoc (maXacNhan,maHoSoNhapHoc,trangThaiNhapHoc,maCanBo,thoiGianXacNhan,ghiChu)
SELECT CONCAT('XN26_',LPAD(n,2,'0')),CONCAT('NH26_',LPAD(n,2,'0')),'Đã nhập học','ND_THPT01',
       TIMESTAMP('2026-06-28 10:00:00') + INTERVAL (n-7) MINUTE,'Dữ liệu kiểm thử lịch sử'
FROM tmp_ts26_more WHERE trungTuyen=1
ON DUPLICATE KEY UPDATE trangThaiNhapHoc=VALUES(trangThaiNhapHoc),maCanBo=VALUES(maCanBo),thoiGianXacNhan=VALUES(thoiGianXacNhan),ghiChu=VALUES(ghiChu);
DROP TEMPORARY TABLE tmp_ts26_more;

COMMIT;

-- Expected test snapshot: 36 candidates, 36 approved results, 30 admitted and
-- enrolled, all 108 score rows confirmed, all 65 choices confirmed.
SELECT h.maKyThi,COUNT(DISTINCT h.maHoSo) AS hoSo,
       COUNT(DISTINCT q.maKetQua) AS ketQuaDaDuyet,
       COUNT(DISTINCT CASE WHEN q.ketQua='Trúng tuyển' THEN q.maKetQua END) AS trungTuyen,
       COUNT(DISTINCT xn.maXacNhan) AS daXacNhanNhapHoc
FROM ho_so_du_thi h
LEFT JOIN ket_qua_xet_tuyen q ON q.maHoSo=h.maHoSo AND q.trangThai='Đã phê duyệt'
LEFT JOIN ho_so_nhap_hoc n ON n.maKetQua=q.maKetQua
LEFT JOIN xac_nhan_nhap_hoc xn ON xn.maHoSoNhapHoc=n.maHoSoNhapHoc
WHERE h.maKyThi='KT2026' AND h.maHoSo LIKE 'HS26_%'
GROUP BY h.maKyThi;

-- ============================================================================
-- CAC BUOC NANG CAP TUONG THICH VA SUA DU LIEU MẪU CU (IDEMPOTENT)
-- ============================================================================
-- Goi migration de nang cap schema tu cac phien ban cu.

-- ===== standardize_existing_db.sql =====

-- Chuyen CSDL legacy cua nhom ve schema chuan trong database/tuyen_sinh_10.sql.
-- Sao luu CSDL truoc khi chay. Script giu lai ban ghi va chi doi ten/bo sung cot.
USE tuyen_sinh_10;
SET FOREIGN_KEY_CHECKS = 0;

DROP VIEW IF EXISTS vw_danhsachtrungtuyen;
DROP VIEW IF EXISTS vw_ketquaxettuyen;
DROP VIEW IF EXISTS vw_thongketuyensinhtheotruong;
DROP FUNCTION IF EXISTS fn_TinhTongDiemXetTuyen;
DROP FUNCTION IF EXISTS fn_DemThiSinhTrungTuyen;
DROP FUNCTION IF EXISTS fn_DemNguyenVongTheoTruong;
DROP FUNCTION IF EXISTS fn_TinhTyLeNhapHoc;
DROP PROCEDURE IF EXISTS sp_PheDuyetKetQuaTuyenSinh;
DROP PROCEDURE IF EXISTS sp_XacNhanNhapHoc;

ALTER TABLE TRUONG_THPT CHANGE tongChiTieu khaNangTiepNhan INT NOT NULL;
ALTER TABLE HO_SO_DU_THI CHANGE ngayNop ngayLap DATE NOT NULL DEFAULT (CURRENT_DATE),
    CHANGE trangThaiHoSo trangThai VARCHAR(30) NOT NULL DEFAULT 'Chờ duyệt';
ALTER TABLE CHI_TIEU_TUYEN_SINH CHANGE maLoaiHinh maHeXetTuyen VARCHAR(20) NOT NULL,
    CHANGE chiTieu soLuongChiTieu INT NOT NULL,
    CHANGE trangThai trangThaiPheDuyet VARCHAR(30) NOT NULL DEFAULT 'Dự kiến';
ALTER TABLE THI_SINH_UU_TIEN DROP FOREIGN KEY fk_tsut_ut;
ALTER TABLE DOI_TUONG_UU_TIEN CHANGE maUuTien maDoiTuong VARCHAR(20) NOT NULL,
    CHANGE tenUuTien tenDoiTuong VARCHAR(150) NOT NULL,
    CHANGE diemCong mucUuTien DECIMAL(4,2) NOT NULL DEFAULT 0.00;
ALTER TABLE THI_SINH_UU_TIEN CHANGE maUuTien maDoiTuong VARCHAR(20) NOT NULL,
    DROP PRIMARY KEY, ADD PRIMARY KEY (maThiSinh, maDoiTuong),
    ADD CONSTRAINT fk_tsut_dt FOREIGN KEY (maDoiTuong) REFERENCES DOI_TUONG_UU_TIEN(maDoiTuong);
ALTER TABLE NGUYEN_VONG CHANGE maLoaiHinh maHeXetTuyen VARCHAR(20) NOT NULL,
    CHANGE thuTuNguyenVong thuTuUuTien INT NOT NULL,
    CHANGE trangThaiXacNhan trangThai VARCHAR(30) NOT NULL DEFAULT 'Chưa xác nhận',
    ADD COLUMN thoiGianCapNhat DATETIME NULL;
ALTER TABLE PHAN_BO_THI_SINH CHANGE maPhongThi maPhong VARCHAR(20) NOT NULL;
ALTER TABLE TUI_BAI_THI CHANGE maTui maTuiBaiThi VARCHAR(20) NOT NULL,
    CHANGE maMonThi maMon VARCHAR(20) NOT NULL,
    CHANGE maPhongThi maPhong VARCHAR(20) NOT NULL,
    CHANGE maBiMat maBi VARCHAR(30) NOT NULL;
ALTER TABLE BAI_THI CHANGE maMonThi maMon VARCHAR(20) NOT NULL,
    CHANGE maTui maTuiBaiThi VARCHAR(20) NOT NULL,
    CHANGE soPhach maPhach VARCHAR(30) NULL;
ALTER TABLE DIEM_PHUC_KHAO DROP FOREIGN KEY fk_pk_dt;
ALTER TABLE DIEM_THI CHANGE maDiem maDiemThi VARCHAR(20) NOT NULL,
    CHANGE diemSo diem DECIMAL(4,2) NOT NULL,
    CHANGE trangThaiDiem trangThai VARCHAR(30) NOT NULL DEFAULT 'Chưa chốt',
    CHANGE nguoiCham nguoiCapNhat VARCHAR(20) NULL,
    CHANGE ngayCham thoiGianCapNhat DATETIME NULL,
    CHANGE ngayChot thoiGianChot DATETIME NULL;
UPDATE DIEM_THI SET nguoiCapNhat = 'ND_SO01' WHERE nguoiCapNhat IS NULL;
UPDATE DIEM_THI SET thoiGianCapNhat = NOW() WHERE thoiGianCapNhat IS NULL;
ALTER TABLE DIEM_THI MODIFY nguoiCapNhat VARCHAR(20) NOT NULL,
    MODIFY thoiGianCapNhat DATETIME NOT NULL;

ALTER TABLE DIEM_PHUC_KHAO ADD COLUMN diemBanDau DECIMAL(4,2) NULL AFTER maDiem;
UPDATE DIEM_PHUC_KHAO dpk JOIN DIEM_THI dt ON dt.maDiemThi = dpk.maDiem
SET dpk.diemBanDau = dt.diem WHERE dpk.diemBanDau IS NULL;
UPDATE DIEM_PHUC_KHAO SET ngayCapNhat = NOW() WHERE ngayCapNhat IS NULL;
ALTER TABLE DIEM_PHUC_KHAO CHANGE maPhucKhao maDiemPhucKhao VARCHAR(20) NOT NULL,
    CHANGE maDiem maDiemThi VARCHAR(20) NOT NULL,
    CHANGE diemSauPhucKhao diemPhucKhao DECIMAL(4,2) NOT NULL,
    CHANGE ngayCapNhat thoiGianCapNhat DATETIME NOT NULL,
    ADD COLUMN nguoiThucHien VARCHAR(20) NULL,
    ADD COLUMN bienBanGiaiTrinh VARCHAR(255) NULL,
    ADD CONSTRAINT fk_dpk_dt FOREIGN KEY (maDiemThi) REFERENCES DIEM_THI(maDiemThi);
UPDATE DIEM_PHUC_KHAO SET diemBanDau = 0 WHERE diemBanDau IS NULL;
UPDATE DIEM_PHUC_KHAO SET nguoiThucHien = 'ND_SO01' WHERE nguoiThucHien IS NULL;
ALTER TABLE DIEM_PHUC_KHAO MODIFY diemBanDau DECIMAL(4,2) NOT NULL,
    MODIFY nguoiThucHien VARCHAR(20) NOT NULL;

ALTER TABLE QUY_TAC_XET_TUYEN ADD COLUMN noiDungQuyTac TEXT NULL AFTER tenQuyTac;
UPDATE QUY_TAC_XET_TUYEN SET noiDungQuyTac = JSON_OBJECT(
    'maKyThi', maKyThi, 'heSoToan', heSoToan, 'heSoVan', heSoVan, 'heSoAnh', heSoAnh
) WHERE noiDungQuyTac IS NULL;
ALTER TABLE QUY_TAC_XET_TUYEN DROP FOREIGN KEY fk_qt_kythi;
ALTER TABLE QUY_TAC_XET_TUYEN CHANGE trangThai trangThaiApDung VARCHAR(30) NOT NULL,
    MODIFY noiDungQuyTac TEXT NOT NULL,
    DROP COLUMN maKyThi, DROP COLUMN heSoToan, DROP COLUMN heSoVan, DROP COLUMN heSoAnh;

ALTER TABLE KET_QUA_XET_TUYEN CHANGE maTruongTHPT maTruongTrungTuyen VARCHAR(20) NULL;
ALTER TABLE XAC_NHAN_NHAP_HOC CHANGE nguoiXacNhan maCanBo VARCHAR(20) NOT NULL;
ALTER TABLE NHAT_KY_HE_THONG CHANGE hanhDong thaoTac VARCHAR(100) NOT NULL,
    CHANGE doiTuong doiTuongTacDong VARCHAR(100) NULL,
    CHANGE chiTiet noiDung TEXT NULL,
    ADD COLUMN maBanGhi VARCHAR(50) NULL;
UPDATE TEP_DANH_SACH SET duongDan = CONCAT('uploads/', maTep) WHERE duongDan IS NULL OR duongDan = '';
ALTER TABLE TEP_DANH_SACH CHANGE dinhDang dinhDangTep VARCHAR(10) NOT NULL,
    CHANGE duongDan duongDanTep VARCHAR(500) NOT NULL,
    CHANGE ngayTao thoiGianTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE BAO_CAO_THONG_KE ADD COLUMN tieuChiLoc TEXT NULL,
    ADD COLUMN tenTep VARCHAR(255) NULL,
    ADD COLUMN duongDanTep VARCHAR(500) NULL;
UPDATE BAO_CAO_THONG_KE SET
    tieuChiLoc = JSON_OBJECT('maKyThi', maKyThi, 'maTruongTHPT', maTruongTHPT, 'dinhDang', dinhDang),
    tenTep = CONCAT(maBaoCao, '.', LOWER(dinhDang)),
    duongDanTep = CONCAT('reports/', maBaoCao, '.', LOWER(dinhDang));
ALTER TABLE BAO_CAO_THONG_KE CHANGE nguoiTao maNguoiTao VARCHAR(20) NOT NULL,
    DROP COLUMN maKyThi, DROP COLUMN maTruongTHPT, DROP COLUMN dinhDang;

SET FOREIGN_KEY_CHECKS = 1;
-- Chay tiep database/tuyen_sinh_10.sql de tao bang/thuat toan/view chuan con thieu.


-- ===== 20261203_module5_collation.sql =====

-- Recreate Module 5 routines with explicit utf8mb4_general_ci parameters for existing databases.
USE tuyen_sinh_10;
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
DROP FUNCTION IF EXISTS fn_TinhTongDiemXetTuyen;
DROP FUNCTION IF EXISTS fn_DemThiSinhTrungTuyen;
DROP FUNCTION IF EXISTS fn_DemNguyenVongTheoTruong;
DROP FUNCTION IF EXISTS fn_TinhTyLeNhapHoc;
DROP PROCEDURE IF EXISTS sp_PheDuyetKetQuaTuyenSinh;
DROP PROCEDURE IF EXISTS sp_XacNhanNhapHoc;
DELIMITER //
CREATE FUNCTION fn_TinhTongDiemXetTuyen(p_maHoSo VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maHeXetTuyen VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci)
RETURNS DECIMAL(5,2)
DETERMINISTIC
READS SQL DATA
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
END //

CREATE FUNCTION fn_DemThiSinhTrungTuyen(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci)
RETURNS INT
DETERMINISTIC
READS SQL DATA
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
END //

CREATE FUNCTION fn_DemNguyenVongTheoTruong(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_thuTuUuTien INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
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
END //

CREATE FUNCTION fn_TinhTyLeNhapHoc(p_maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci, p_maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci)
RETURNS DECIMAL(5,2)
DETERMINISTIC
READS SQL DATA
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
END //

-- ============================================================================
-- 3. THIẾT KẾ PROCEDURE (MỤC 3.9 & 3.10 TRONG ĐẶC TẢ)
-- ============================================================================
CREATE PROCEDURE sp_PheDuyetKetQuaTuyenSinh(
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
END //

CREATE PROCEDURE sp_XacNhanNhapHoc(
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
END //

DELIMITER ;

-- ===== 20261203_tui_bai_thi_exam.sql =====

-- Đồng bộ bảng túi bài thi với các truy vấn phân tách dữ liệu theo kỳ thi.
-- Có thể chạy lại an toàn trên database tuyen_sinh_10.
USE tuyen_sinh_10;

-- Chỉ thêm cột khi database hiện tại chưa có.
SET @tbt_ddl = IF(
    (SELECT COUNT(*) FROM information_schema.COLUMNS
     WHERE TABLE_SCHEMA = DATABASE()
       AND TABLE_NAME = 'TUI_BAI_THI'
       AND COLUMN_NAME = 'maKyThi') = 0,
    'ALTER TABLE TUI_BAI_THI ADD COLUMN maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL AFTER maTuiBaiThi',
    'SELECT 1'
);
PREPARE tbt_stmt FROM @tbt_ddl;
EXECUTE tbt_stmt;
DEALLOCATE PREPARE tbt_stmt;

-- Gán kỳ thi cho các túi đã có bài thi thuộc duy nhất một kỳ.
UPDATE TUI_BAI_THI t
JOIN (
    SELECT bt.maTuiBaiThi, MIN(hs.maKyThi) AS maKyThi
    FROM BAI_THI bt
    JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
    JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
    GROUP BY bt.maTuiBaiThi
    HAVING COUNT(DISTINCT hs.maKyThi) = 1
) AS ky ON ky.maTuiBaiThi = t.maTuiBaiThi
SET t.maKyThi = ky.maKyThi
WHERE t.maKyThi IS NULL;

-- Thêm index khi chưa có index mang tên chuẩn.
SET @tbt_ddl = IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = DATABASE()
       AND TABLE_NAME = 'TUI_BAI_THI'
       AND INDEX_NAME = 'idx_tbt_kythi') = 0,
    'ALTER TABLE TUI_BAI_THI ADD INDEX idx_tbt_kythi (maKyThi)',
    'SELECT 1'
);
PREPARE tbt_stmt FROM @tbt_ddl;
EXECUTE tbt_stmt;
DEALLOCATE PREPARE tbt_stmt;

-- Chỉ thêm khóa ngoại khi cột chưa được tham chiếu tới KY_THI.
SET @tbt_ddl = IF(
    (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE
     WHERE TABLE_SCHEMA = DATABASE()
       AND TABLE_NAME = 'TUI_BAI_THI'
       AND COLUMN_NAME = 'maKyThi'
       AND REFERENCED_TABLE_NAME = 'KY_THI'
       AND REFERENCED_COLUMN_NAME = 'maKyThi') = 0,
    'ALTER TABLE TUI_BAI_THI ADD CONSTRAINT fk_tbt_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi)',
    'SELECT 1'
);
PREPARE tbt_stmt FROM @tbt_ddl;
EXECUTE tbt_stmt;
DEALLOCATE PREPARE tbt_stmt;


-- ===== 20261204_fix_nguyen_huu_tien_encoding.sql =====

-- Repair the mojibake school name/address imported into the local MySQL DB.
-- Keep the existing 20-character school ID so 2026 quota/FK references remain valid.
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
UPDATE truong_thpt
SET tenTruong='THPT Nguyễn Hữu Tiến',
    diaChi='Xã Bà Điểm, TP.HCM',
    maPhuongXa='XA_BA_DIEM'
WHERE maTruongTHPT='HCM79_X_NGUYEN_HUU_T';


-- ===== 20261204_rename_kt2026_test_venue.sql =====

-- Replace the user-visible placeholder venue/room and demo rule labels with
-- normal 2026 exam names while preserving the synthetic exam data and FKs.
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
START TRANSACTION;

INSERT INTO dia_diem_thi (maDiaDiem,tenDiaDiem,diaChi,soPhongThi,sucChua,ghiChu)
VALUES ('DD26_NGO_SI_LIEN','Điểm thi THCS Ngô Sĩ Liên','Tân Bình, TP. Hồ Chí Minh',1,24,
        'Điểm thi tuyển sinh vào lớp 10 năm học 2026–2027')
ON DUPLICATE KEY UPDATE tenDiaDiem=VALUES(tenDiaDiem),diaChi=VALUES(diaChi),soPhongThi=VALUES(soPhongThi),sucChua=VALUES(sucChua),ghiChu=VALUES(ghiChu);

INSERT INTO phong_thi (maPhong,maDiaDiem,tenPhong,sucChua,trangThai)
VALUES ('P26_NGO_SI_LIEN_01','DD26_NGO_SI_LIEN','Phòng thi 01',24,'Đã sử dụng')
ON DUPLICATE KEY UPDATE maDiaDiem=VALUES(maDiaDiem),tenPhong=VALUES(tenPhong),sucChua=VALUES(sucChua),trangThai=VALUES(trangThai);

UPDATE phan_bo_thi_sinh SET maPhong='P26_NGO_SI_LIEN_01' WHERE maPhong='P26_DEMO';
UPDATE tui_bai_thi SET maPhong='P26_NGO_SI_LIEN_01' WHERE maPhong='P26_DEMO';
DELETE FROM phong_thi WHERE maPhong='P26_DEMO';
DELETE FROM dia_diem_thi WHERE maDiaDiem='DD26_DEMO';

INSERT INTO quy_tac_xet_tuyen (maQuyTac,tenQuyTac,noiDungQuyTac,trangThaiApDung)
VALUES ('QT26_2026','Quy tắc xét tuyển lớp 10 năm học 2026–2027',
'{"congThuc":"Toan + Van + Anh + UuTien","heSoToan":1,"heSoVan":1,"heSoAnh":1,"heSoMonChuyen":2,"diemUuTienToiDa":2,"diemLiet":0,"xetTheoThuTuNV":true}',
'Đã áp dụng')
ON DUPLICATE KEY UPDATE tenQuyTac=VALUES(tenQuyTac),noiDungQuyTac=VALUES(noiDungQuyTac),trangThaiApDung=VALUES(trangThaiApDung);
UPDATE ket_qua_xet_tuyen SET maQuyTac='QT26_2026' WHERE maQuyTac='QT26_DEMO';
DELETE FROM quy_tac_xet_tuyen WHERE maQuyTac='QT26_DEMO';

COMMIT;
