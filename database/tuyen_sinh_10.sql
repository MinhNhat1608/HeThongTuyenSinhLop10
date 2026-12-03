-- DATABASE CHUAN DUNG CHUNG CHO MODULE 1-5 - tuyen_sinh_10
-- Import duy nhat file nay tren phpMyAdmin de tao database va du lieu dong bo cho ca 5 module.
-- Tat ca module ket noi MySQL qua includes/config.php.

-- ============================================================================
-- HỆ THỐNG QUẢN LÝ TUYỂN SINH LỚP 10 - CSDL ĐỒNG BỘ MODULE 1-5
-- Tương thích MySQL 8.0+ / MariaDB 10.4+ (XAMPP)
-- ============================================================================
CREATE DATABASE IF NOT EXISTS tuyen_sinh_10 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tuyen_sinh_10;

SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
SET FOREIGN_KEY_CHECKS = 0;

-- Dọn sạch bảng cũ (nếu có) để đồng bộ hoàn toàn dữ liệu hệ thống 5 module
DROP VIEW IF EXISTS vw_DanhSachTrungTuyen;
DROP VIEW IF EXISTS vw_ThongKeTuyenSinhTheoTruong;

DROP TABLE IF EXISTS PHAN_CONG_CHAM_THI;
DROP TABLE IF EXISTS CAN_BO_CHAM_THI;
DROP TABLE IF EXISTS PHAN_CONG_COI_THI;
DROP TABLE IF EXISTS CA_THI;
DROP TABLE IF EXISTS PHAN_CONG_RA_DE;
DROP TABLE IF EXISTS NHAN_SU;
DROP TABLE IF EXISTS HOI_DONG_RA_DE_THI;
DROP TABLE IF EXISTS TEP_DANH_SACH;
DROP TABLE IF EXISTS BAO_CAO_THONG_KE;
DROP TABLE IF EXISTS NHAT_KY_HE_THONG;
DROP TABLE IF EXISTS XAC_NHAN_NHAP_HOC;
DROP TABLE IF EXISTS HO_SO_NHAP_HOC;
DROP TABLE IF EXISTS CHI_TIET_DS_TRUNG_TUYEN;
DROP TABLE IF EXISTS DANH_SACH_TRUNG_TUYEN;
DROP TABLE IF EXISTS KET_QUA_XET_TUYEN;
DROP TABLE IF EXISTS QUY_TAC_XET_TUYEN;
DROP TABLE IF EXISTS DIEM_PHUC_KHAO;
DROP TABLE IF EXISTS DIEM_THI;
DROP TABLE IF EXISTS BAI_THI;
DROP TABLE IF EXISTS TUI_BAI_THI;
DROP TABLE IF EXISTS PHAN_BO_THI_SINH;
DROP TABLE IF EXISTS MON_THI;
DROP TABLE IF EXISTS PHONG_THI;
DROP TABLE IF EXISTS DIA_DIEM_THI;
DROP TABLE IF EXISTS NGUYEN_VONG;
DROP TABLE IF EXISTS CHI_TIEU_TUYEN_SINH;
DROP TABLE IF EXISTS KE_HOACH_TUYEN_SINH;
DROP TABLE IF EXISTS HE_XET_TUYEN;
DROP TABLE IF EXISTS THI_SINH_UU_TIEN;
DROP TABLE IF EXISTS DOI_TUONG_UU_TIEN;
DROP TABLE IF EXISTS KET_QUA_HOC_TAP;
DROP TABLE IF EXISTS HO_SO_DU_THI;
DROP TABLE IF EXISTS THI_SINH;
DROP TABLE IF EXISTS KY_THI;
DROP TABLE IF EXISTS NGUOI_DUNG_TRUONG_THCS;
DROP TABLE IF EXISTS NGUOI_DUNG_TRUONG_THPT;
DROP TABLE IF EXISTS TRUONG_THPT;
DROP TABLE IF EXISTS TRUONG_THCS;
DROP TABLE IF EXISTS NGUOI_DUNG_VAI_TRO;
DROP TABLE IF EXISTS NGUOI_DUNG;
DROP TABLE IF EXISTS VAI_TRO_QUYEN;
DROP TABLE IF EXISTS QUYEN;
DROP TABLE IF EXISTS VAI_TRO;

-- ============================================================================
-- 1. PHÂN QUYỀN & NGƯỜI DÙNG
-- ============================================================================
CREATE TABLE VAI_TRO (
    maVaiTro VARCHAR(20) PRIMARY KEY,
    tenVaiTro VARCHAR(100) NOT NULL UNIQUE,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE QUYEN (
    maQuyen VARCHAR(20) PRIMARY KEY,
    tenQuyen VARCHAR(100) NOT NULL UNIQUE,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE VAI_TRO_QUYEN (
    maVaiTro VARCHAR(20) NOT NULL,
    maQuyen VARCHAR(20) NOT NULL,
    PRIMARY KEY (maVaiTro, maQuyen),
    CONSTRAINT fk_vtq_vaitro FOREIGN KEY (maVaiTro) REFERENCES VAI_TRO(maVaiTro),
    CONSTRAINT fk_vtq_quyen FOREIGN KEY (maQuyen) REFERENCES QUYEN(maQuyen)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE NGUOI_DUNG (
    maNguoiDung VARCHAR(20) PRIMARY KEY,
    tenDangNhap VARCHAR(100) NOT NULL UNIQUE,
    matKhauHash VARCHAR(255) NOT NULL,
    hoTen VARCHAR(100) NOT NULL,
    trangThaiTaiKhoan VARCHAR(30) NOT NULL DEFAULT 'Hoạt động',
    soLanDangNhapSai INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_nd_solansai CHECK (soLanDangNhapSai >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE NGUOI_DUNG_VAI_TRO (
    maNguoiDung VARCHAR(20) NOT NULL,
    maVaiTro VARCHAR(20) NOT NULL,
    PRIMARY KEY (maNguoiDung, maVaiTro),
    CONSTRAINT fk_ndvt_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_ndvt_vt FOREIGN KEY (maVaiTro) REFERENCES VAI_TRO(maVaiTro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================================
-- 2. TRƯỜNG THCS, TRƯỜNG THPT & KỲ THI
-- ============================================================================
CREATE TABLE TRUONG_THCS (
    maTruongTHCS VARCHAR(20) PRIMARY KEY,
    tenTruong VARCHAR(150) NOT NULL,
    diaChi VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE TRUONG_THPT (
    maTruongTHPT VARCHAR(20) PRIMARY KEY,
    tenTruong VARCHAR(150) NOT NULL,
    diaChi VARCHAR(255) NOT NULL,
    khaNangTiepNhan INT NOT NULL,
    CONSTRAINT chk_thpt_khanang CHECK (khaNangTiepNhan >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE NGUOI_DUNG_TRUONG_THPT (
    maNguoiDung VARCHAR(20) PRIMARY KEY,
    maTruongTHPT VARCHAR(20) NOT NULL,
    CONSTRAINT fk_ndtt_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_ndtt_thpt FOREIGN KEY (maTruongTHPT) REFERENCES TRUONG_THPT(maTruongTHPT)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE NGUOI_DUNG_TRUONG_THCS (
    maNguoiDung VARCHAR(20) PRIMARY KEY,
    maTruongTHCS VARCHAR(20) NOT NULL,
    CONSTRAINT fk_ndthcs_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_ndthcs_thcs FOREIGN KEY (maTruongTHCS) REFERENCES TRUONG_THCS(maTruongTHCS)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE KY_THI (
    maKyThi VARCHAR(20) PRIMARY KEY,
    tenKyThi VARCHAR(150) NOT NULL,
    ngayBatDau DATE NOT NULL,
    ngayKetThuc DATE NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT chk_kt_ngay CHECK (ngayKetThuc >= ngayBatDau)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================================
-- 3. MODULE 1: THÍ SINH, HỒ SƠ, KẾT QUẢ HỌC TẬP, CHỈ TIÊU, NGUYỆN VỌNG
-- ============================================================================
CREATE TABLE THI_SINH (
    maThiSinh VARCHAR(20) PRIMARY KEY,
    cccdMaDinhDanh VARCHAR(20) NOT NULL UNIQUE,
    hoTen VARCHAR(100) NOT NULL,
    ngaySinh DATE NOT NULL,
    gioiTinh VARCHAR(20) NOT NULL,
    diaChi VARCHAR(255) NULL,
    maTruongTHCS VARCHAR(20) NOT NULL,
    maNguoiDung VARCHAR(20) NOT NULL UNIQUE,
    CONSTRAINT fk_ts_thcs FOREIGN KEY (maTruongTHCS) REFERENCES TRUONG_THCS(maTruongTHCS),
    CONSTRAINT fk_ts_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE HO_SO_DU_THI (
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

CREATE TABLE KET_QUA_HOC_TAP (
    maKetQuaHocTap VARCHAR(20) PRIMARY KEY,
    maThiSinh VARCHAR(20) NOT NULL,
    namHoc VARCHAR(9) NOT NULL,
    diemHocTap DECIMAL(5,2) NULL,
    xepLoai VARCHAR(30) NULL,
    CONSTRAINT fk_kqht_ts FOREIGN KEY (maThiSinh) REFERENCES THI_SINH(maThiSinh)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE DOI_TUONG_UU_TIEN (
    maDoiTuong VARCHAR(20) PRIMARY KEY,
    tenDoiTuong VARCHAR(150) NOT NULL,
    mucUuTien DECIMAL(4,2) NOT NULL DEFAULT 0,
    CONSTRAINT chk_dtut_muc CHECK (mucUuTien >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE THI_SINH_UU_TIEN (
    maThiSinh VARCHAR(20) NOT NULL,
    maDoiTuong VARCHAR(20) NOT NULL,
    PRIMARY KEY (maThiSinh, maDoiTuong),
    CONSTRAINT fk_tsut_ts FOREIGN KEY (maThiSinh) REFERENCES THI_SINH(maThiSinh),
    CONSTRAINT fk_tsut_dt FOREIGN KEY (maDoiTuong) REFERENCES DOI_TUONG_UU_TIEN(maDoiTuong)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE HE_XET_TUYEN (
    maHeXetTuyen VARCHAR(20) PRIMARY KEY,
    tenHeXetTuyen VARCHAR(100) NOT NULL,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE KE_HOACH_TUYEN_SINH (
    maKeHoach VARCHAR(20) PRIMARY KEY,
    namTuyenSinh INT NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Dự kiến',
    trangThaiCongHoSo VARCHAR(30) NOT NULL DEFAULT 'Đang mở',
    trangThaiCongNguyenVong VARCHAR(30) NOT NULL DEFAULT 'Đang mở',
    hanChotNguyenVong DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE CHI_TIEU_TUYEN_SINH (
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

CREATE TABLE NGUYEN_VONG (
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

-- ============================================================================
-- 4. MODULE 2 & 3 & 4: ĐỊA ĐIỂM, PHÒNG THI, TỔ CHỨC THI, CHẤM THI, ĐIỂM THI
-- ============================================================================
CREATE TABLE DIA_DIEM_THI (
    maDiaDiem VARCHAR(20) PRIMARY KEY,
    tenDiaDiem VARCHAR(150) NOT NULL,
    diaChi VARCHAR(255) NOT NULL,
    soPhongThi INT NOT NULL,
    sucChua INT NOT NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT chk_ddt_phong CHECK (soPhongThi >= 0),
    CONSTRAINT chk_ddt_succhua CHECK (sucChua >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE PHONG_THI (
    maPhong VARCHAR(20) PRIMARY KEY,
    maDiaDiem VARCHAR(20) NOT NULL,
    tenPhong VARCHAR(50) NOT NULL,
    sucChua INT NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT chk_pt_succhua CHECK (sucChua BETWEEN 1 AND 24),
    CONSTRAINT fk_pt_ddt FOREIGN KEY (maDiaDiem) REFERENCES DIA_DIEM_THI(maDiaDiem)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE MON_THI (
    maMon VARCHAR(20) PRIMARY KEY,
    tenMon VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE PHAN_BO_THI_SINH (
    maPhanBo VARCHAR(20) PRIMARY KEY,
    maHoSo VARCHAR(20) NOT NULL UNIQUE,
    maPhong VARCHAR(20) NOT NULL,
    soBaoDanh VARCHAR(20) NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT fk_pbts_hs FOREIGN KEY (maHoSo) REFERENCES HO_SO_DU_THI(maHoSo),
    CONSTRAINT fk_pbts_pt FOREIGN KEY (maPhong) REFERENCES PHONG_THI(maPhong)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE TUI_BAI_THI (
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

CREATE TABLE BAI_THI (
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

CREATE TABLE DIEM_THI (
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

CREATE TABLE DIEM_PHUC_KHAO (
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

CREATE TABLE HOI_DONG_RA_DE_THI (
    maHoiDong VARCHAR(20) PRIMARY KEY,
    maKyThi VARCHAR(20) NULL,
    tenHoiDong VARCHAR(150) NOT NULL,
    maMon VARCHAR(20) NOT NULL,
    thoiGianThanhLap DATE NOT NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_hdrd_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi),
    CONSTRAINT fk_hdrd_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE NHAN_SU (
    maNhanSu VARCHAR(20) PRIMARY KEY,
    hoTen VARCHAR(100) NOT NULL,
    ngaySinh DATE NULL,
    soDienThoai VARCHAR(15) NULL,
    email VARCHAR(100) NULL,
    loaiNhanSu VARCHAR(30) NOT NULL DEFAULT 'Giám thị',
    chuyenMon VARCHAR(100) NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Chưa phân công'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE PHAN_CONG_RA_DE (
    maPhanCong VARCHAR(20) PRIMARY KEY,
    maHoiDong VARCHAR(20) NOT NULL,
    maNhanSu VARCHAR(20) NOT NULL,
    vaiTro VARCHAR(50) NOT NULL,
    CONSTRAINT uq_pcrd_hd_ns UNIQUE (maHoiDong, maNhanSu),
    CONSTRAINT fk_pcrd_hd FOREIGN KEY (maHoiDong) REFERENCES HOI_DONG_RA_DE_THI(maHoiDong),
    CONSTRAINT fk_pcrd_ns FOREIGN KEY (maNhanSu) REFERENCES NHAN_SU(maNhanSu)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE CA_THI (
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

CREATE TABLE PHAN_CONG_COI_THI (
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

CREATE TABLE CAN_BO_CHAM_THI (
    maCBCT VARCHAR(20) PRIMARY KEY,
    hoTen VARCHAR(100) NOT NULL,
    donVi VARCHAR(150) NOT NULL,
    maMon VARCHAR(20) NOT NULL,
    vaiTro VARCHAR(50) NOT NULL DEFAULT '',
    trinhDo VARCHAR(50) NOT NULL DEFAULT '',
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Khả dụng',
    CONSTRAINT fk_cbct_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE PHAN_CONG_CHAM_THI (
    maPhanCong INT AUTO_INCREMENT PRIMARY KEY,
    maTuiBaiThi VARCHAR(20) NOT NULL UNIQUE,
    maCBCT1 VARCHAR(20) NOT NULL,
    maCBCT2 VARCHAR(20) NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Đã phân công',
    quyenNhapDiem TINYINT NOT NULL DEFAULT 1,
    nguoiThucHien VARCHAR(20) NOT NULL,
    thoiGianPhanCong DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pccham_tui FOREIGN KEY (maTuiBaiThi) REFERENCES TUI_BAI_THI(maTuiBaiThi),
    CONSTRAINT fk_pccham_cb1 FOREIGN KEY (maCBCT1) REFERENCES CAN_BO_CHAM_THI(maCBCT),
    CONSTRAINT fk_pccham_cb2 FOREIGN KEY (maCBCT2) REFERENCES CAN_BO_CHAM_THI(maCBCT),
    CONSTRAINT fk_pccham_nd FOREIGN KEY (nguoiThucHien) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================================
-- 5. MODULE 5: XÉT TUYỂN, TRÚNG TUYỂN, NHẬP HỌC, NHẬT KÝ & BÁO CÁO
-- ============================================================================
CREATE TABLE QUY_TAC_XET_TUYEN (
    maQuyTac VARCHAR(20) PRIMARY KEY,
    tenQuyTac VARCHAR(150) NOT NULL,
    noiDungQuyTac TEXT NOT NULL,
    trangThaiApDung VARCHAR(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE KET_QUA_XET_TUYEN (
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

CREATE TABLE DANH_SACH_TRUNG_TUYEN (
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

CREATE TABLE CHI_TIET_DS_TRUNG_TUYEN (
    maDanhSach VARCHAR(20) NOT NULL,
    maKetQua VARCHAR(20) NOT NULL,
    PRIMARY KEY (maDanhSach, maKetQua),
    CONSTRAINT fk_ctds_ds FOREIGN KEY (maDanhSach) REFERENCES DANH_SACH_TRUNG_TUYEN(maDanhSach),
    CONSTRAINT fk_ctds_kq FOREIGN KEY (maKetQua) REFERENCES KET_QUA_XET_TUYEN(maKetQua)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE HO_SO_NHAP_HOC (
    maHoSoNhapHoc VARCHAR(20) PRIMARY KEY,
    maKetQua VARCHAR(20) NOT NULL UNIQUE,
    tinhTrangHoSo VARCHAR(30) NOT NULL,
    ngayNop DATE NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_hsnh_kq FOREIGN KEY (maKetQua) REFERENCES KET_QUA_XET_TUYEN(maKetQua)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE XAC_NHAN_NHAP_HOC (
    maXacNhan VARCHAR(20) PRIMARY KEY,
    maHoSoNhapHoc VARCHAR(20) NOT NULL UNIQUE,
    trangThaiNhapHoc VARCHAR(30) NOT NULL,
    maCanBo VARCHAR(20) NOT NULL,
    thoiGianXacNhan DATETIME NOT NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_xnnh_hsnh FOREIGN KEY (maHoSoNhapHoc) REFERENCES HO_SO_NHAP_HOC(maHoSoNhapHoc),
    CONSTRAINT fk_xnnh_nd FOREIGN KEY (maCanBo) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE NHAT_KY_HE_THONG (
    maNhatKy BIGINT AUTO_INCREMENT PRIMARY KEY,
    maNguoiDung VARCHAR(20) NULL,
    thoiGian DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    thaoTac VARCHAR(100) NOT NULL,
    noiDung TEXT NULL,
    doiTuongTacDong VARCHAR(100) NULL,
    maBanGhi VARCHAR(50) NULL,
    CONSTRAINT fk_nk_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE BAO_CAO_THONG_KE (
    maBaoCao VARCHAR(20) PRIMARY KEY,
    loaiBaoCao VARCHAR(100) NOT NULL,
    tieuChiLoc TEXT NULL,
    thoiGianTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    maNguoiTao VARCHAR(20) NOT NULL,
    tenTep VARCHAR(255) NULL,
    duongDanTep VARCHAR(500) NULL,
    CONSTRAINT fk_bctk_nd FOREIGN KEY (maNguoiTao) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE TEP_DANH_SACH (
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
-- 6. VIEWS, FUNCTIONS & STORED PROCEDURES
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

DROP FUNCTION IF EXISTS fn_TinhTongDiemXetTuyen;
DROP FUNCTION IF EXISTS fn_DemThiSinhTrungTuyen;
DROP FUNCTION IF EXISTS fn_DemNguyenVongTheoTruong;
DROP FUNCTION IF EXISTS fn_TinhTyLeNhapHoc;
DROP PROCEDURE IF EXISTS sp_PheDuyetKetQuaTuyenSinh;
DROP PROCEDURE IF EXISTS sp_XacNhanNhapHoc;
DROP PROCEDURE IF EXISTS sp_CapNhatDiemThi;
DROP PROCEDURE IF EXISTS sp_CapNhatDiemPhucKhao;

DELIMITER //

CREATE FUNCTION fn_TinhTongDiemXetTuyen(p_maHoSo VARCHAR(20), p_maHeXetTuyen VARCHAR(20))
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
END //

CREATE FUNCTION fn_DemThiSinhTrungTuyen(p_maTruongTHPT VARCHAR(20), p_maKyThi VARCHAR(20))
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

CREATE FUNCTION fn_DemNguyenVongTheoTruong(p_maTruongTHPT VARCHAR(20), p_maKyThi VARCHAR(20), p_thuTuUuTien INT)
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

CREATE FUNCTION fn_TinhTyLeNhapHoc(p_maTruongTHPT VARCHAR(20), p_maKyThi VARCHAR(20))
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

CREATE PROCEDURE sp_PheDuyetKetQuaTuyenSinh(
    IN p_maKyThi VARCHAR(20),
    IN p_nguoiPheDuyet VARCHAR(20),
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
END //

CREATE PROCEDURE sp_XacNhanNhapHoc(
    IN p_maHoSoNhapHoc VARCHAR(20),
    IN p_maCanBo VARCHAR(20),
    IN p_ghiChu VARCHAR(255),
    OUT p_maXacNhan VARCHAR(20)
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
END //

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

-- ============================================================================
-- 7. DỮ LIỆU ĐỒNG BỘ TOÀN HỆ THỐNG (MODULE 1 -> MODULE 5)
-- ============================================================================

-- 7.1 Vai trò & Quyền hạn
INSERT INTO VAI_TRO (maVaiTro, tenVaiTro, moTa) VALUES
('VT_SO',   'Cán bộ Sở GD&ĐT',      'Quản lý toàn bộ chỉ tiêu, tổ chức thi, chấm thi, phê duyệt và báo cáo'),
('VT_THCS', 'Cán bộ Trường THCS',   'Lập hồ sơ dự thi và cấp tài khoản cho học sinh lớp 9'),
('VT_THPT', 'Cán bộ Trường THPT',   'Tiếp nhận danh sách trúng tuyển và xác nhận nhập học'),
('VT_HDT',  'Hội đồng thi',         'Cập nhật điểm thi theo túi bài và mã phách'),
('VT_HDPK', 'Hội đồng phúc khảo',   'Cập nhật điểm phúc khảo và biên bản giải trình'),
('VT_TS',   'Thí sinh',             'Đăng ký nguyện vọng và tra cứu điểm thi, kết quả');

INSERT INTO QUYEN (maQuyen, tenQuyen, moTa) VALUES
('Q_PB_CT',   'Phân bổ chỉ tiêu tuyển sinh', 'Thiết lập và phê duyệt chỉ tiêu tuyển sinh cho trường THPT'),
('Q_LAP_HS',  'Lập hồ sơ dự thi',            'Nhập danh sách học sinh từ Excel và lập hồ sơ dự thi'),
('Q_DK_NV',   'Đăng ký nguyện vọng',          'Đăng ký và xác nhận nguyện vọng dự tuyển'),
('Q_CN_NV',   'Cập nhật nguyện vọng',         'Điều chỉnh nguyện vọng trong thời hạn cổng mở'),
('Q_PQ_ND',   'Phân quyền người dùng',        'Quản lý vai trò và quyền hạn người dùng trong hệ thống'),
('Q_TC_DIEM', 'Tra cứu điểm thi & kết quả',   'Xem bảng điểm chi tiết, kết quả trúng tuyển và tải phiếu báo điểm PDF'),
('Q_CN_DIEM', 'Cập nhật điểm thi',            'Upload file điểm thi, kiểm tra mã phách và chốt điểm bài thi'),
('Q_CN_PK',   'Cập nhật điểm phúc khảo',      'Upload file điểm phúc khảo kèm biên bản giải trình'),
('Q_PD_KQTS', 'Phê duyệt kết quả tuyển sinh', 'Tạo và phê duyệt kết quả xét tuyển'),
('Q_TN_DSTT', 'Tiếp nhận danh sách trúng tuyển', 'Tiếp nhận và tải danh sách trúng tuyển của trường'),
('Q_XN_NH',   'Xác nhận nhập học',            'Xác nhận nhập học cho thí sinh trúng tuyển'),
('Q_BC_TK',   'Xuất báo cáo thống kê',        'Xem và tải báo cáo thống kê tuyển sinh');

INSERT INTO VAI_TRO_QUYEN (maVaiTro, maQuyen) VALUES
('VT_SO',   'Q_PB_CT'),
('VT_SO',   'Q_LAP_HS'),
('VT_SO',   'Q_PD_KQTS'),
('VT_SO',   'Q_BC_TK'),
('VT_SO',   'Q_PQ_ND'),
('VT_SO',   'Q_CN_DIEM'),
('VT_SO',   'Q_CN_PK'),
('VT_THCS', 'Q_LAP_HS'),
('VT_THPT', 'Q_TN_DSTT'),
('VT_THPT', 'Q_XN_NH'),
('VT_HDT',  'Q_CN_DIEM'),
('VT_HDPK', 'Q_CN_PK'),
('VT_TS',   'Q_DK_NV'),
('VT_TS',   'Q_CN_NV'),
('VT_TS',   'Q_TC_DIEM');

-- 7.2 Trường THCS, THPT & Điểm thi
INSERT INTO TRUONG_THCS (maTruongTHCS, tenTruong, diaChi) VALUES
('THCS01', 'THCS Ngô Sĩ Liên',    'Quận Tân Bình, TP.HCM'),
('THCS02', 'THCS Lê Quý Đôn',     'Quận 3, TP.HCM'),
('THCS03', 'THCS Trần Hưng Đạo',  'Quận 5, TP.HCM'),
('THCS04', 'THCS Võ Trường Toản', 'Quận 10, TP.HCM'),
('THCS05', 'THCS Nguyễn Văn Cừ',  'Quận 7, TP.HCM');

INSERT INTO TRUONG_THPT (maTruongTHPT, tenTruong, diaChi, khaNangTiepNhan) VALUES
('THPT01', 'THPT Nguyễn Thượng Hiền', '649 Hoàng Văn Thụ, Tân Bình, TP.HCM', 500),
('THPT02', 'THPT Gia Định',           '44 Võ Oanh, Bình Thạnh, TP.HCM',      600),
('THPT03', 'THPT Phú Nhuận',          '5 Hoàng Minh Giám, Phú Nhuận, TP.HCM',550);

-- DD01 (3 phòng), DD02 (4 phòng), DD03 (3 phòng dự phòng chưa sử dụng)
INSERT INTO DIA_DIEM_THI (maDiaDiem, tenDiaDiem, diaChi, soPhongThi, sucChua, ghiChu) VALUES
('DD01', 'Điểm thi THCS Ngô Sĩ Liên',  '12 Hoàng Hoa Thám, Tân Bình, TP.HCM',      3, 72, 'Điểm thi cụm Tân Bình'),
('DD02', 'Điểm thi THPT Bùi Thị Xuân', '73 Bùi Thị Xuân, Quận 1, TP.HCM',          4, 96, 'Điểm thi khu vực trung tâm'),
('DD03', 'Điểm thi THPT Marie Curie',  '159 Nam Kỳ Khởi Nghĩa, Quận 3, TP.HCM',   3, 72, 'Điểm thi dự phòng');

INSERT INTO PHONG_THI (maPhong, maDiaDiem, tenPhong, sucChua, trangThai) VALUES
('P001', 'DD01', 'Phòng 01', 24, 'Sẵn sàng'),
('P002', 'DD01', 'Phòng 02', 24, 'Sẵn sàng'),
('P003', 'DD01', 'Phòng 03', 24, 'Sẵn sàng'),
('P004', 'DD02', 'Phòng 01', 24, 'Sẵn sàng'),
('P005', 'DD02', 'Phòng 02', 24, 'Sẵn sàng'),
('P006', 'DD02', 'Phòng 03', 24, 'Sẵn sàng'),
('P007', 'DD02', 'Phòng 04', 24, 'Sẵn sàng'),
('P008', 'DD03', 'Phòng 01', 24, 'Sẵn sàng'),
('P009', 'DD03', 'Phòng 02', 24, 'Sẵn sàng'),
('P010', 'DD03', 'Phòng 03', 24, 'Sẵn sàng');

INSERT INTO MON_THI (maMon, tenMon) VALUES
('MON_TOAN', 'Toán'),
('MON_VAN',  'Ngữ văn'),
('MON_ANH',  'Tiếng Anh');

-- 7.3 Tài khoản cán bộ (mật khẩu Demo@2027; riêng m4_hoidongthi & m4_phuckhao dùng Module4@2027)
INSERT INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_SO01',   'canbo_so',      '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trần Huỳnh Minh Nhật (Sở GD&ĐT)',        'Hoạt động', 0),
('ND_THCS01', 'canbo_thcs',    '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Hồ sơ THCS Ngô Sĩ Liên',          'Hoạt động', 0),
('ND_THCS02', 'thcs_lequydon', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Hồ sơ THCS Lê Quý Đôn',           'Hoạt động', 0),
('ND_THPT01', 'canbo_thpt',    '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Tuyển sinh THPT Nguyễn Thượng Hiền','Hoạt động', 0),
('ND_THPT02', 'thpt_giadinh',  '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Tuyển sinh THPT Gia Định',        'Hoạt động', 0),
('ND_THPT03', 'thpt_phunhuan', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Cán bộ Tuyển sinh THPT Phú Nhuận',       'Hoạt động', 0),
('ND_M4HT01', 'm4_hoidongthi', '$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq', 'Cán bộ Hội đồng thi',                    'Hoạt động', 0),
('ND_M4PK01', 'm4_phuckhao',   '$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq', 'Cán bộ Hội đồng phúc khảo',              'Hoạt động', 0);

INSERT INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_SO01',   'VT_SO'),
('ND_THCS01', 'VT_THCS'),
('ND_THCS02', 'VT_THCS'),
('ND_THPT01', 'VT_THPT'),
('ND_THPT02', 'VT_THPT'),
('ND_THPT03', 'VT_THPT'),
('ND_M4HT01', 'VT_HDT'),
('ND_M4PK01', 'VT_HDPK');

INSERT INTO NGUOI_DUNG_TRUONG_THCS (maNguoiDung, maTruongTHCS) VALUES
('ND_THCS01', 'THCS01'),
('ND_THCS02', 'THCS02');

INSERT INTO NGUOI_DUNG_TRUONG_THPT (maNguoiDung, maTruongTHPT) VALUES
('ND_THPT01', 'THPT01'),
('ND_THPT02', 'THPT02'),
('ND_THPT03', 'THPT03');

-- 7.4 Danh mục Kỳ thi, Kế hoạch, Hệ xét tuyển, Ưu tiên, Quy tắc
INSERT INTO KY_THI (maKyThi, tenKyThi, ngayBatDau, ngayKetThuc, trangThai) VALUES
('KT2025', 'Kỳ thi Tuyển sinh lớp 10 THPT năm học 2025–2026', '2025-06-06', '2025-06-07', 'Đã kết thúc'),
('KT2026', 'Kỳ thi Tuyển sinh lớp 10 THPT năm học 2026–2027', '2026-06-06', '2026-06-07', 'Đang xét tuyển'),
('KT2027', 'Kỳ thi Tuyển sinh lớp 10 THPT năm học 2027–2028', '2027-06-05', '2027-06-06', 'Đang mở');

INSERT INTO KE_HOACH_TUYEN_SINH (maKeHoach, namTuyenSinh, trangThai, trangThaiCongHoSo, trangThaiCongNguyenVong, hanChotNguyenVong) VALUES
('KH2025', 2025, 'Đã ban hành', 'Đã đóng', 'Đã đóng', '2025-05-25 23:59:59'),
('KH2026', 2026, 'Đã ban hành', 'Đang mở', 'Đang mở', '2027-06-30 23:59:59'),
('KH2027', 2027, 'Dự kiến',     'Đang mở', 'Đang mở', '2027-06-30 23:59:59');

INSERT INTO HE_XET_TUYEN (maHeXetTuyen, tenHeXetTuyen, moTa) VALUES
('HE_THUONG',  'Hệ Thường',   'Xét tuyển lớp 10 công lập đại trà (Toán + Văn + Anh + Ưu tiên)'),
('HE_CHUYEN',  'Hệ Chuyên',   'Xét tuyển lớp 10 chuyên (Toán + Văn + Anh + Môn chuyên x2 + Ưu tiên)'),
('HE_TICHHOP', 'Hệ Tích Hợp', 'Xét tuyển lớp 10 chương trình tiếng Anh tích hợp');

INSERT INTO CHI_TIEU_TUYEN_SINH (maChiTieu, maTruongTHPT, maKeHoach, maHeXetTuyen, soLuongChiTieu, trangThaiPheDuyet) VALUES
-- KH2025 (Đã phê duyệt)
('CT25_01T', 'THPT01', 'KH2025', 'HE_THUONG',  2, 'Đã phê duyệt'),
('CT25_01C', 'THPT01', 'KH2025', 'HE_CHUYEN',  0, 'Đã phê duyệt'),
('CT25_01H', 'THPT01', 'KH2025', 'HE_TICHHOP', 0, 'Đã phê duyệt'),
('CT25_02T', 'THPT02', 'KH2025', 'HE_THUONG',  2, 'Đã phê duyệt'),
('CT25_02C', 'THPT02', 'KH2025', 'HE_CHUYEN',  0, 'Đã phê duyệt'),
('CT25_02H', 'THPT02', 'KH2025', 'HE_TICHHOP', 0, 'Đã phê duyệt'),
('CT25_03T', 'THPT03', 'KH2025', 'HE_THUONG',  2, 'Đã phê duyệt'),
('CT25_03C', 'THPT03', 'KH2025', 'HE_CHUYEN',  0, 'Đã phê duyệt'),
('CT25_03H', 'THPT03', 'KH2025', 'HE_TICHHOP', 0, 'Đã phê duyệt'),
-- KH2026 (Đã phê duyệt - mỗi trường 2 chỉ tiêu để test rớt NV1 -> đậu NV2 & không trúng tuyển)
('CT26_01T', 'THPT01', 'KH2026', 'HE_THUONG',  2, 'Đã phê duyệt'),
('CT26_01C', 'THPT01', 'KH2026', 'HE_CHUYEN',  0, 'Đã phê duyệt'),
('CT26_01H', 'THPT01', 'KH2026', 'HE_TICHHOP', 0, 'Đã phê duyệt'),
('CT26_02T', 'THPT02', 'KH2026', 'HE_THUONG',  2, 'Đã phê duyệt'),
('CT26_02C', 'THPT02', 'KH2026', 'HE_CHUYEN',  0, 'Đã phê duyệt'),
('CT26_02H', 'THPT02', 'KH2026', 'HE_TICHHOP', 0, 'Đã phê duyệt'),
('CT26_03T', 'THPT03', 'KH2026', 'HE_THUONG',  2, 'Đã phê duyệt'),
('CT26_03C', 'THPT03', 'KH2026', 'HE_CHUYEN',  0, 'Đã phê duyệt'),
('CT26_03H', 'THPT03', 'KH2026', 'HE_TICHHOP', 0, 'Đã phê duyệt');

INSERT INTO QUY_TAC_XET_TUYEN (maQuyTac, tenQuyTac, noiDungQuyTac, trangThaiApDung) VALUES
('QT2026', 'Quy tắc xét tuyển lớp 10 chuẩn Sở GD&ĐT', '{"congThuc":"Toan*heSoToan + Van*heSoVan + Anh*heSoAnh + MonChuyen*heSoMonChuyen + UuTien","heSoToan":1,"heSoVan":1,"heSoAnh":1,"heSoMonChuyen":2,"diemUuTienToiDa":2,"diemLiet":0,"xetTheoThuTuNV":true}', 'Đang áp dụng');

INSERT INTO DOI_TUONG_UU_TIEN (maDoiTuong, tenDoiTuong, mucUuTien) VALUES
('UT00', 'Không ưu tiên', 0.00),
('UT01', 'Con thương binh, bệnh binh', 1.50),
('UT02', 'Dân tộc thiểu số / Vùng khó khăn', 1.00);

-- 7.5 Ca thi, Nhân sự tổ chức thi, Hội đồng ra đề, Cán bộ chấm thi
INSERT INTO CA_THI (maCaThi, maKyThi, maMon, tenCa, thoiGianBatDau, thoiGianKetThuc) VALUES
('CA25_VAN',  'KT2025', 'MON_VAN',  'Ca 1 - Ngữ văn (Sáng 06/06/2025)',   '2025-06-06 08:00:00', '2025-06-06 10:00:00'),
('CA25_ANH',  'KT2025', 'MON_ANH',  'Ca 2 - Tiếng Anh (Chiều 06/06/2025)', '2025-06-06 14:00:00', '2025-06-06 15:30:00'),
('CA25_TOAN', 'KT2025', 'MON_TOAN', 'Ca 3 - Toán (Sáng 07/06/2025)',      '2025-06-07 08:00:00', '2025-06-07 10:00:00'),
('CA01',      'KT2026', 'MON_VAN',  'Ca 1 - Ngữ văn (Sáng 06/06/2026)',   '2026-06-06 08:00:00', '2026-06-06 10:00:00'),
('CA02',      'KT2026', 'MON_ANH',  'Ca 2 - Tiếng Anh (Chiều 06/06/2026)', '2026-06-06 14:00:00', '2026-06-06 15:30:00'),
('CA03',      'KT2026', 'MON_TOAN', 'Ca 3 - Toán (Sáng 07/06/2026)',      '2026-06-07 08:00:00', '2026-06-07 10:00:00'),
('CA04',      'KT2027', 'MON_VAN',  'Ca 1 - Ngữ văn (Sáng 05/06/2027)',   '2027-06-05 08:00:00', '2027-06-05 10:00:00'),
('CA05',      'KT2027', 'MON_ANH',  'Ca 2 - Tiếng Anh (Chiều 05/06/2027)', '2027-06-05 14:00:00', '2027-06-05 15:30:00'),
('CA06',      'KT2027', 'MON_TOAN', 'Ca 3 - Toán (Sáng 06/06/2027)',      '2027-06-06 08:00:00', '2027-06-06 10:00:00');

INSERT INTO NHAN_SU (maNhanSu, hoTen, ngaySinh, soDienThoai, email, loaiNhanSu, chuyenMon, trangThai) VALUES
('NS01', 'Nguyễn Văn Minh',         '1985-03-15', '0901234561', 'minh.nv@sgddt.edu.vn',  'Giám thị',     'Toán',      'Đã phân công'),
('NS02', 'Trần Thị Hoa',            '1988-07-20', '0901234562', 'hoa.tt@sgddt.edu.vn',   'Giám thị',     'Ngữ văn',   'Đã phân công'),
('NS03', 'Lê Hoàng Nam',            '1982-11-10', '0901234563', 'nam.lh@sgddt.edu.vn',   'Giám thị',     'Tiếng Anh', 'Chưa phân công'),
('NS04', 'Phạm Thị Lan',            '1990-05-25', '0901234564', 'lan.pt@sgddt.edu.vn',   'Giám thị',     'Vật lý',    'Chưa phân công'),
('NS05', 'Võ Quốc Huy',             '1987-09-12', '0901234565', 'huy.vq@sgddt.edu.vn',   'Giám thị',     'Hóa học',   'Chưa phân công'),
('NS06', 'Đặng Thị Mai',            '1986-01-18', '0901234566', 'mai.dt@sgddt.edu.vn',   'Giám thị',     'Sinh học',  'Chưa phân công'),
('NS07', 'Nguyễn Thị Ngọc',         '1989-04-22', '0901234567', 'ngoc.nt@sgddt.edu.vn',  'Giám thị',     'Lịch sử',   'Chưa phân công'),
('NS08', 'Trần Quốc Bảo',           '1984-08-30', '0901234568', 'bao.tq@sgddt.edu.vn',   'Giám thị',     'Địa lý',    'Chưa phân công'),
('NS09', 'PGS.TS. Phạm Minh Tuấn',  '1978-02-14', '0912345001', 'tuan.pm@sgddt.edu.vn',  'Cán bộ ra đề', 'Toán',      'Đang hoạt động'),
('NS10', 'TS. Lê Thu Hà',           '1980-06-19', '0912345002', 'ha.lt@sgddt.edu.vn',    'Cán bộ ra đề', 'Ngữ văn',   'Đang hoạt động'),
('NS11', 'ThS. Huỳnh Thanh Phong',  '1983-09-08', '0912345003', 'phong.ht@sgddt.edu.vn', 'Cán bộ ra đề', 'Tiếng Anh', 'Đang hoạt động'),
('NS12', 'ThS. Nguyễn Thị Kim Chi', '1981-12-11', '0912345004', 'chi.ntk@sgddt.edu.vn',  'Cả hai',       'Toán',      'Chưa phân công');

INSERT INTO HOI_DONG_RA_DE_THI (maHoiDong, maKyThi, tenHoiDong, maMon, thoiGianThanhLap, ghiChu) VALUES
('HD25_TOAN', 'KT2025', 'Hội đồng ra đề môn Toán 2025',      'MON_TOAN', '2025-03-01', 'Đã hoàn thành nhiệm vụ'),
('HD25_VAN',  'KT2025', 'Hội đồng ra đề môn Ngữ văn 2025',   'MON_VAN',  '2025-03-02', 'Đã hoàn thành nhiệm vụ'),
('HD26_TOAN', 'KT2026', 'Hội đồng ra đề môn Toán 2026',      'MON_TOAN', '2026-03-01', 'Đã hoàn thành nhiệm vụ'),
('HD26_VAN',  'KT2026', 'Hội đồng ra đề môn Ngữ văn 2026',   'MON_VAN',  '2026-03-02', 'Đã hoàn thành nhiệm vụ'),
('HD26_ANH',  'KT2026', 'Hội đồng ra đề môn Tiếng Anh 2026', 'MON_ANH',  '2026-03-03', 'Đã hoàn thành nhiệm vụ'),
('HD01',      'KT2027', 'Hội đồng ra đề môn Toán 2027',      'MON_TOAN', '2027-03-01', 'Phụ trách đề thi Toán tuyển sinh 10'),
('HD02',      'KT2027', 'Hội đồng ra đề môn Ngữ văn 2027',   'MON_VAN',  '2027-03-02', 'Phụ trách đề thi Ngữ văn tuyển sinh 10'),
('HD03',      'KT2027', 'Hội đồng ra đề môn Tiếng Anh 2027', 'MON_ANH',  '2027-03-03', 'Hội đồng dự kiến chưa phân công');

INSERT INTO PHAN_CONG_RA_DE (maPhanCong, maHoiDong, maNhanSu, vaiTro) VALUES
('PCRD25_01', 'HD25_TOAN', 'NS09', 'Chủ tịch hội đồng'),
('PCRD25_02', 'HD25_VAN',  'NS10', 'Chủ tịch hội đồng'),
('PCRD26_01', 'HD26_TOAN', 'NS09', 'Chủ tịch hội đồng'),
('PCRD26_02', 'HD26_VAN',  'NS10', 'Chủ tịch hội đồng'),
('PCRD26_03', 'HD26_ANH',  'NS11', 'Chủ tịch hội đồng'),
('PCRD01',    'HD01',      'NS09', 'Chủ tịch hội đồng'),
('PCRD02',    'HD01',      'NS12', 'Cán bộ ra đề'),
('PCRD03',    'HD02',      'NS10', 'Chủ tịch hội đồng');

INSERT INTO PHAN_CONG_COI_THI (maPhanCong, maKyThi, maDiaDiem, maCaThi, maPhong, maNhanSu, vaiTro, trangThai) VALUES
('PCCT25_01', 'KT2025', 'DD01', 'CA25_VAN', 'P001', 'NS01', 'Giám thị 1', 'Đã phân công'),
('PCCT25_02', 'KT2025', 'DD01', 'CA25_VAN', 'P001', 'NS02', 'Giám thị 2', 'Đã phân công'),
('PCCT26_01', 'KT2026', 'DD01', 'CA01',     'P001', 'NS01', 'Giám thị 1', 'Đã phân công'),
('PCCT26_02', 'KT2026', 'DD01', 'CA01',     'P001', 'NS02', 'Giám thị 2', 'Đã phân công'),
('PCCT26_03', 'KT2026', 'DD02', 'CA01',     'P004', 'NS03', 'Giám thị 1', 'Đã phân công'),
('PCCT26_04', 'KT2026', 'DD02', 'CA01',     'P004', 'NS04', 'Giám thị 2', 'Đã phân công'),
('PCCT01',    'KT2027', 'DD01', 'CA04',     'P002', 'NS01', 'Giám thị 1', 'Đã phân công'),
('PCCT02',    'KT2027', 'DD01', 'CA04',     'P002', 'NS02', 'Giám thị 2', 'Đã phân công');

-- Cán bộ chấm thi:
-- Nhóm đã phân công cho KT2025, KT2026 và KT2027 (P005);
-- Nhóm CB001..CB018 (6 Toán, 6 Văn, 6 Anh) giữ trạng thái 'Khả dụng' để test Module 3 phân công trên KT2027!
INSERT INTO CAN_BO_CHAM_THI (maCBCT, hoTen, donVi, maMon, vaiTro, trinhDo, trangThai) VALUES
('CB2501', 'GV Toán 2025-1', 'THPT Lê Hồng Phong', 'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2502', 'GV Toán 2025-2', 'THPT Bùi Thị Xuân',  'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2503', 'GV Văn 2025-1',  'THPT Lê Hồng Phong', 'MON_VAN',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2504', 'GV Văn 2025-2',  'THPT Bùi Thị Xuân',  'MON_VAN',  'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2505', 'GV Anh 2025-1',  'THPT Lê Hồng Phong', 'MON_ANH',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2506', 'GV Anh 2025-2',  'THPT Bùi Thị Xuân',  'MON_ANH',  'Giám khảo', 'Cử nhân', 'Đã phân công'),

('CB2601', 'GV Toán 2026-1', 'THPT Nguyễn Thượng Hiền', 'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2602', 'GV Toán 2026-2', 'THPT Gia Định',           'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2603', 'GV Toán 2026-3', 'THPT Phú Nhuận',          'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2604', 'GV Toán 2026-4', 'THPT Marie Curie',        'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2605', 'GV Văn 2026-1',  'THPT Nguyễn Thượng Hiền', 'MON_VAN',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2606', 'GV Văn 2026-2',  'THPT Gia Định',           'MON_VAN',  'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2607', 'GV Văn 2026-3',  'THPT Phú Nhuận',          'MON_VAN',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2608', 'GV Văn 2026-4',  'THPT Marie Curie',        'MON_VAN',  'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2609', 'GV Anh 2026-1',  'THPT Nguyễn Thượng Hiền', 'MON_ANH',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2610', 'GV Anh 2026-2',  'THPT Gia Định',           'MON_ANH',  'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2611', 'GV Anh 2026-3',  'THPT Phú Nhuận',          'MON_ANH',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2612', 'GV Anh 2026-4',  'THPT Marie Curie',        'MON_ANH',  'Giám khảo', 'Cử nhân', 'Đã phân công'),

('CB2701', 'GV Toán P5-1',   'THPT Trưng Vương',   'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2702', 'GV Toán P5-2',   'THPT Nguyễn Thị Minh Khai', 'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2703', 'GV Văn P5-1',    'THPT Trưng Vương',   'MON_VAN',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2704', 'GV Văn P5-2',    'THPT Nguyễn Thị Minh Khai', 'MON_VAN',  'Giám khảo', 'Cử nhân', 'Đã phân công'),
('CB2705', 'GV Anh P5-1',    'THPT Trưng Vương',   'MON_ANH',  'Giám khảo', 'Thạc sĩ', 'Đã phân công'),
('CB2706', 'GV Anh P5-2',    'THPT Nguyễn Thị Minh Khai', 'MON_ANH',  'Giám khảo', 'Cử nhân', 'Đã phân công'),

('CB001', 'Nguyễn Văn An',   'THPT Phú Nhuận',  'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB002', 'Trần Thị Bình',   'THPT Gia Định',   'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB003', 'Lê Văn Cường',    'THPT Phú Nhuận',  'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB004', 'Phạm Thị Dung',   'THPT Gia Định',   'MON_TOAN', 'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB005', 'Võ Văn Em',       'THPT Phú Nhuận',  'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB006', 'Đỗ Thị Giang',    'THPT Gia Định',   'MON_TOAN', 'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB007', 'Lê Văn Khoa',     'THPT Phú Nhuận',  'MON_VAN',  'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB008', 'Phạm Thị Liên',   'THPT Gia Định',   'MON_VAN',  'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB009', 'Võ Văn Mạnh',     'THPT Phú Nhuận',  'MON_VAN',  'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB010', 'Đỗ Thị Nga',      'THPT Gia Định',   'MON_VAN',  'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB011', 'Nguyễn Văn Oanh', 'THPT Phú Nhuận',  'MON_VAN',  'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB012', 'Trần Thị Phúc',   'THPT Gia Định',   'MON_VAN',  'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB013', 'Lê Văn Quân',     'THPT Phú Nhuận',  'MON_ANH',  'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB014', 'Phạm Thị Sen',    'THPT Gia Định',   'MON_ANH',  'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB015', 'Võ Văn Tâm',      'THPT Phú Nhuận',  'MON_ANH',  'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB016', 'Đỗ Thị Uyên',     'THPT Gia Định',   'MON_ANH',  'Giám khảo', 'Cử nhân', 'Khả dụng'),
('CB017', 'Huỳnh Minh Trí',  'THPT Phú Nhuận',  'MON_ANH',  'Giám khảo', 'Thạc sĩ', 'Khả dụng'),
('CB018', 'Phan Thị Xuân',   'THPT Gia Định',   'MON_ANH',  'Giám khảo', 'Cử nhân', 'Khả dụng');

-- ============================================================================
-- 8. DỮ LIỆU THÍ SINH KỲ 1: KT2025 (ĐÃ HOÀN TẤT TOÀN BỘ MODULE 1 -> MODULE 5)
--    Tài khoản: ts2501 .. ts2506 (mật khẩu Demo@2027)
-- ============================================================================
INSERT INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_TS2501', 'ts2501', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Nguyễn Hoàng Long',  'Hoạt động', 0),
('ND_TS2502', 'ts2502', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trần Ngọc Khánh An', 'Hoạt động', 0),
('ND_TS2503', 'ts2503', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phạm Minh Đức',      'Hoạt động', 0),
('ND_TS2504', 'ts2504', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Lê Phương Linh',     'Hoạt động', 0),
('ND_TS2505', 'ts2505', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Võ Thành Đạt',       'Hoạt động', 0),
('ND_TS2506', 'ts2506', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Hoàng Mai Chi',      'Hoạt động', 0);

INSERT INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_TS2501', 'VT_TS'), ('ND_TS2502', 'VT_TS'), ('ND_TS2503', 'VT_TS'),
('ND_TS2504', 'VT_TS'), ('ND_TS2505', 'VT_TS'), ('ND_TS2506', 'VT_TS');

INSERT INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung) VALUES
('TS2501', '079210002501', 'Nguyễn Hoàng Long',  '2010-02-11', 'Nam', 'Tân Bình, TP.HCM',  'THCS01', 'ND_TS2501'),
('TS2502', '079310002502', 'Trần Ngọc Khánh An', '2010-05-19', 'Nữ',  'Quận 3, TP.HCM',    'THCS02', 'ND_TS2502'),
('TS2503', '079210002503', 'Phạm Minh Đức',      '2010-08-03', 'Nam', 'Quận 5, TP.HCM',    'THCS03', 'ND_TS2503'),
('TS2504', '079310002504', 'Lê Phương Linh',     '2010-09-21', 'Nữ',  'Quận 10, TP.HCM',   'THCS04', 'ND_TS2504'),
('TS2505', '079210002505', 'Võ Thành Đạt',       '2010-04-14', 'Nam', 'Quận 7, TP.HCM',    'THCS05', 'ND_TS2505'),
('TS2506', '079310002506', 'Hoàng Mai Chi',      '2010-12-08', 'Nữ',  'Tân Bình, TP.HCM',  'THCS01', 'ND_TS2506');

INSERT INTO KET_QUA_HOC_TAP (maKetQuaHocTap, maThiSinh, namHoc, diemHocTap, xepLoai) VALUES
('KQHT2501', 'TS2501', '2024-2025', 9.20, 'Giỏi'),
('KQHT2502', 'TS2502', '2024-2025', 8.90, 'Giỏi'),
('KQHT2503', 'TS2503', '2024-2025', 8.50, 'Giỏi'),
('KQHT2504', 'TS2504', '2024-2025', 8.10, 'Giỏi'),
('KQHT2505', 'TS2505', '2024-2025', 7.80, 'Khá'),
('KQHT2506', 'TS2506', '2024-2025', 6.90, 'Khá');

INSERT INTO THI_SINH_UU_TIEN (maThiSinh, maDoiTuong) VALUES
('TS2501', 'UT00'), ('TS2502', 'UT01'), ('TS2503', 'UT02'),
('TS2504', 'UT00'), ('TS2505', 'UT00'), ('TS2506', 'UT00');

INSERT INTO HO_SO_DU_THI (maHoSo, maThiSinh, maKyThi, ngayLap, trangThai, ngayDuyet) VALUES
('HS2501', 'TS2501', 'KT2025', '2025-05-10', 'Đã duyệt', '2025-05-12'),
('HS2502', 'TS2502', 'KT2025', '2025-05-10', 'Đã duyệt', '2025-05-12'),
('HS2503', 'TS2503', 'KT2025', '2025-05-10', 'Đã duyệt', '2025-05-12'),
('HS2504', 'TS2504', 'KT2025', '2025-05-11', 'Đã duyệt', '2025-05-12'),
('HS2505', 'TS2505', 'KT2025', '2025-05-11', 'Đã duyệt', '2025-05-12'),
('HS2506', 'TS2506', 'KT2025', '2025-05-11', 'Đã duyệt', '2025-05-12');

INSERT INTO NGUYEN_VONG (maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan) VALUES
('NV2501', 'HS2501', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2025-05-15 08:30:00'),
('NV2502', 'HS2501', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2025-05-15 08:30:00'),
('NV2503', 'HS2502', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2025-05-15 09:00:00'),
('NV2504', 'HS2502', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2025-05-15 09:00:00'),
('NV2505', 'HS2503', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2025-05-15 09:15:00'),
('NV2506', 'HS2503', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2025-05-15 09:15:00'),
('NV2507', 'HS2504', 'THPT02', 'HE_THUONG', 1, 'Đã xác nhận', '2025-05-15 10:00:00'),
('NV2508', 'HS2504', 'THPT03', 'HE_THUONG', 2, 'Đã xác nhận', '2025-05-15 10:00:00'),
('NV2509', 'HS2505', 'THPT03', 'HE_THUONG', 1, 'Đã xác nhận', '2025-05-15 10:20:00'),
('NV2510', 'HS2506', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2025-05-15 11:00:00');

INSERT INTO PHAN_BO_THI_SINH (maPhanBo, maHoSo, maPhong, soBaoDanh, trangThai) VALUES
('PB2501', 'HS2501', 'P001', '250001', 'Đã phân bổ'),
('PB2502', 'HS2502', 'P001', '250002', 'Đã phân bổ'),
('PB2503', 'HS2503', 'P001', '250003', 'Đã phân bổ'),
('PB2504', 'HS2504', 'P001', '250004', 'Đã phân bổ'),
('PB2505', 'HS2505', 'P001', '250005', 'Đã phân bổ'),
('PB2506', 'HS2506', 'P001', '250006', 'Đã phân bổ');

INSERT INTO TUI_BAI_THI (maTuiBaiThi, maKyThi, maMon, maPhong, maBi, trangThai) VALUES
('TUI25_TOAN_P1', 'KT2025', 'MON_TOAN', 'P001', 'BI25_T01', 'Đã chấm xong'),
('TUI25_VAN_P1',  'KT2025', 'MON_VAN',  'P001', 'BI25_V01', 'Đã chấm xong'),
('TUI25_ANH_P1',  'KT2025', 'MON_ANH',  'P001', 'BI25_A01', 'Đã chấm xong');

INSERT INTO PHAN_CONG_CHAM_THI (maTuiBaiThi, maCBCT1, maCBCT2, nguoiThucHien) VALUES
('TUI25_TOAN_P1', 'CB2501', 'CB2502', 'ND_SO01'),
('TUI25_VAN_P1',  'CB2503', 'CB2504', 'ND_SO01'),
('TUI25_ANH_P1',  'CB2505', 'CB2506', 'ND_SO01');

INSERT INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai) VALUES
('B25T01', 'PB2501', 'MON_TOAN', 'TUI25_TOAN_P1', 'PH25T01', 'Đã chấm'),
('B25T02', 'PB2502', 'MON_TOAN', 'TUI25_TOAN_P1', 'PH25T02', 'Đã chấm'),
('B25T03', 'PB2503', 'MON_TOAN', 'TUI25_TOAN_P1', 'PH25T03', 'Đã chấm'),
('B25T04', 'PB2504', 'MON_TOAN', 'TUI25_TOAN_P1', 'PH25T04', 'Đã chấm'),
('B25T05', 'PB2505', 'MON_TOAN', 'TUI25_TOAN_P1', 'PH25T05', 'Đã chấm'),
('B25T06', 'PB2506', 'MON_TOAN', 'TUI25_TOAN_P1', 'PH25T06', 'Đã chấm'),
('B25V01', 'PB2501', 'MON_VAN',  'TUI25_VAN_P1',  'PH25V01', 'Đã chấm'),
('B25V02', 'PB2502', 'MON_VAN',  'TUI25_VAN_P1',  'PH25V02', 'Đã chấm'),
('B25V03', 'PB2503', 'MON_VAN',  'TUI25_VAN_P1',  'PH25V03', 'Đã chấm'),
('B25V04', 'PB2504', 'MON_VAN',  'TUI25_VAN_P1',  'PH25V04', 'Đã chấm'),
('B25V05', 'PB2505', 'MON_VAN',  'TUI25_VAN_P1',  'PH25V05', 'Đã chấm'),
('B25V06', 'PB2506', 'MON_VAN',  'TUI25_VAN_P1',  'PH25V06', 'Đã chấm'),
('B25A01', 'PB2501', 'MON_ANH',  'TUI25_ANH_P1',  'PH25A01', 'Đã chấm'),
('B25A02', 'PB2502', 'MON_ANH',  'TUI25_ANH_P1',  'PH25A02', 'Đã chấm'),
('B25A03', 'PB2503', 'MON_ANH',  'TUI25_ANH_P1',  'PH25A03', 'Đã chấm'),
('B25A04', 'PB2504', 'MON_ANH',  'TUI25_ANH_P1',  'PH25A04', 'Đã chấm'),
('B25A05', 'PB2505', 'MON_ANH',  'TUI25_ANH_P1',  'PH25A05', 'Đã chấm'),
('B25A06', 'PB2506', 'MON_ANH',  'TUI25_ANH_P1',  'PH25A06', 'Đã chấm');

INSERT INTO DIEM_THI (maDiemThi, maBaiThi, diem, trangThai, nguoiCapNhat, thoiGianCapNhat, thoiGianChot) VALUES
('DT2501', 'B25T01', 9.00, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:00:00', '2025-06-16 16:00:00'),
('DT2502', 'B25T02', 8.50, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:00:00', '2025-06-16 16:00:00'),
('DT2503', 'B25T03', 8.00, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:00:00', '2025-06-16 16:00:00'),
('DT2504', 'B25T04', 7.50, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:00:00', '2025-06-16 16:00:00'),
('DT2505', 'B25T05', 7.25, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:00:00', '2025-06-16 16:00:00'),
('DT2506', 'B25T06', 5.00, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:00:00', '2025-06-16 16:00:00'),
('DT2507', 'B25V01', 8.50, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:30:00', '2025-06-16 16:00:00'),
('DT2508', 'B25V02', 8.00, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:30:00', '2025-06-16 16:00:00'),
('DT2509', 'B25V03', 7.75, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:30:00', '2025-06-16 16:00:00'),
('DT2510', 'B25V04', 7.25, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:30:00', '2025-06-16 16:00:00'),
('DT2511', 'B25V05', 7.00, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:30:00', '2025-06-16 16:00:00'),
('DT2512', 'B25V06', 5.25, 'Đã chốt', 'ND_M4HT01', '2025-06-15 09:30:00', '2025-06-16 16:00:00'),
('DT2513', 'B25A01', 9.25, 'Đã chốt', 'ND_M4HT01', '2025-06-15 10:00:00', '2025-06-16 16:00:00'),
('DT2514', 'B25A02', 8.75, 'Đã chốt', 'ND_M4HT01', '2025-06-15 10:00:00', '2025-06-16 16:00:00'),
('DT2515', 'B25A03', 8.00, 'Đã chốt', 'ND_M4HT01', '2025-06-15 10:00:00', '2025-06-16 16:00:00'),
('DT2516', 'B25A04', 7.50, 'Đã chốt', 'ND_M4HT01', '2025-06-15 10:00:00', '2025-06-16 16:00:00'),
('DT2517', 'B25A05', 7.25, 'Đã chốt', 'ND_M4HT01', '2025-06-15 10:00:00', '2025-06-16 16:00:00'),
('DT2518', 'B25A06', 5.00, 'Đã chốt', 'ND_M4HT01', '2025-06-15 10:00:00', '2025-06-16 16:00:00');

INSERT INTO DIEM_PHUC_KHAO (maDiemPhucKhao, maDiemThi, diemBanDau, diemPhucKhao, trangThai, nguoiThucHien, thoiGianCapNhat, bienBanGiaiTrinh) VALUES
('PK2501', 'DT2501', 9.00, 9.25, 'Đã cập nhật', 'ND_M4PK01', '2025-06-18 10:00:00', 'BBPK-2025-01: Cộng thiếu 0.25 điểm câu hình học'),
('PK2502', 'DT2508', 8.00, 8.00, 'Đã cập nhật', 'ND_M4PK01', '2025-06-18 10:15:00', NULL);

INSERT INTO KET_QUA_XET_TUYEN (maKetQua, maHoSo, maTruongTrungTuyen, maQuyTac, tongDiemXetTuyen, nguyenVongTrungTuyen, ketQua, trangThai, nguoiPheDuyet, thoiGianPheDuyet) VALUES
('KQ2501', 'HS2501', 'THPT01', 'QT2026', 27.00, 1, 'Trúng tuyển',       'Đã phê duyệt', 'ND_SO01', '2025-06-20 09:00:00'),
('KQ2502', 'HS2502', 'THPT01', 'QT2026', 26.75, 1, 'Trúng tuyển',       'Đã phê duyệt', 'ND_SO01', '2025-06-20 09:00:00'),
('KQ2503', 'HS2503', 'THPT02', 'QT2026', 24.75, 2, 'Trúng tuyển',       'Đã phê duyệt', 'ND_SO01', '2025-06-20 09:00:00'),
('KQ2504', 'HS2504', 'THPT02', 'QT2026', 22.25, 1, 'Trúng tuyển',       'Đã phê duyệt', 'ND_SO01', '2025-06-20 09:00:00'),
('KQ2505', 'HS2505', 'THPT03', 'QT2026', 21.50, 1, 'Trúng tuyển',       'Đã phê duyệt', 'ND_SO01', '2025-06-20 09:00:00'),
('KQ2506', 'HS2506', NULL,     'QT2026', 15.25, NULL, 'Không trúng tuyển', 'Đã phê duyệt', 'ND_SO01', '2025-06-20 09:00:00');

INSERT INTO DANH_SACH_TRUNG_TUYEN (maDanhSach, maTruongTHPT, maKyThi, trangThaiTiepNhan, nguoiTiepNhan, thoiGianTiepNhan) VALUES
('DS2501', 'THPT01', 'KT2025', 'Đã tiếp nhận',   'ND_THPT01', '2025-06-21 08:30:00'),
('DS2502', 'THPT02', 'KT2025', 'Đã tiếp nhận',   'ND_THPT02', '2025-06-21 09:00:00'),
('DS2503', 'THPT03', 'KT2025', 'Chưa tiếp nhận', NULL,        NULL);

INSERT INTO CHI_TIET_DS_TRUNG_TUYEN (maDanhSach, maKetQua) VALUES
('DS2501', 'KQ2501'), ('DS2501', 'KQ2502'),
('DS2502', 'KQ2503'), ('DS2502', 'KQ2504'),
('DS2503', 'KQ2505');

INSERT INTO HO_SO_NHAP_HOC (maHoSoNhapHoc, maKetQua, tinhTrangHoSo, ngayNop, ghiChu) VALUES
('NH2501', 'KQ2501', 'Hợp lệ',  '2025-06-25', 'Đã nộp đủ học bạ và giấy khai sinh'),
('NH2502', 'KQ2502', 'Chưa nộp', NULL,        'Chờ thí sinh đến nộp hồ sơ nhập học'),
('NH2503', 'KQ2503', 'Hợp lệ',  '2025-06-26', 'Đủ hồ sơ bản cứng'),
('NH2504', 'KQ2504', 'Chưa nộp', NULL,        'Chờ thí sinh đến nộp hồ sơ nhập học');

INSERT INTO XAC_NHAN_NHAP_HOC (maXacNhan, maHoSoNhapHoc, trangThaiNhapHoc, maCanBo, thoiGianXacNhan, ghiChu) VALUES
('XN2501', 'NH2501', 'Đã xác nhận nhập học', 'ND_THPT01', '2025-06-25 10:15:00', 'Xác nhận nhập học trực tiếp tại THPT Nguyễn Thượng Hiền'),
('XN2502', 'NH2503', 'Đã xác nhận nhập học', 'ND_THPT02', '2025-06-26 09:40:00', 'Xác nhận nhập học trực tiếp tại THPT Gia Định');

-- ============================================================================
-- 9. DỮ LIỆU THÍ SINH KỲ 2: KT2026 (ĐÃ CHẤM & CHỐT ĐIỂM -> SẴN SÀNG PHÚC KHẢO & XÉT TUYỂN M5)
--    Tài khoản: ts001 .. ts008 (mật khẩu Demo@2027)
-- ============================================================================
INSERT INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_TS01', 'ts001', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Lê Minh Khôi',         'Hoạt động', 0),
('ND_TS02', 'ts002', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Nguyễn Ngọc Bảo Trân', 'Hoạt động', 0),
('ND_TS03', 'ts003', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phạm Gia Huy',         'Hoạt động', 0),
('ND_TS04', 'ts004', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Võ Hoàng Yến',         'Hoạt động', 0),
('ND_TS05', 'ts005', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Đặng Quốc Bảo',        'Hoạt động', 0),
('ND_TS06', 'ts006', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Hoàng Thảo Vy',        'Hoạt động', 0),
('ND_TS07', 'ts007', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trần Minh Quân',       'Hoạt động', 0),
('ND_TS08', 'ts008', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Nguyễn Thảo Nhi',      'Hoạt động', 0);

INSERT INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_TS01', 'VT_TS'), ('ND_TS02', 'VT_TS'), ('ND_TS03', 'VT_TS'), ('ND_TS04', 'VT_TS'),
('ND_TS05', 'VT_TS'), ('ND_TS06', 'VT_TS'), ('ND_TS07', 'VT_TS'), ('ND_TS08', 'VT_TS');

INSERT INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung) VALUES
('TS01', '079211000001', 'Lê Minh Khôi',         '2011-03-15', 'Nam', 'Tân Bình, TP.HCM',   'THCS01', 'ND_TS01'),
('TS02', '079311000002', 'Nguyễn Ngọc Bảo Trân', '2011-07-22', 'Nữ',  'Quận 3, TP.HCM',     'THCS02', 'ND_TS02'),
('TS03', '079211000003', 'Phạm Gia Huy',         '2011-01-10', 'Nam', 'Tân Bình, TP.HCM',   'THCS01', 'ND_TS03'),
('TS04', '079311000004', 'Võ Hoàng Yến',         '2011-09-05', 'Nữ',  'Phú Nhuận, TP.HCM',  'THCS02', 'ND_TS04'),
('TS05', '079211000005', 'Đặng Quốc Bảo',        '2011-11-18', 'Nam', 'Bình Thạnh, TP.HCM', 'THCS03', 'ND_TS05'),
('TS06', '079311000006', 'Hoàng Thảo Vy',        '2011-05-30', 'Nữ',  'Gò Vấp, TP.HCM',     'THCS04', 'ND_TS06'),
('TS07', '079211000007', 'Trần Minh Quân',       '2011-02-14', 'Nam', 'Quận 5, TP.HCM',     'THCS03', 'ND_TS07'),
('TS08', '079311000008', 'Nguyễn Thảo Nhi',      '2011-04-20', 'Nữ',  'Quận 7, TP.HCM',     'THCS05', 'ND_TS08');

INSERT INTO KET_QUA_HOC_TAP (maKetQuaHocTap, maThiSinh, namHoc, diemHocTap, xepLoai) VALUES
('KQHT01', 'TS01', '2025-2026', 9.10, 'Giỏi'),
('KQHT02', 'TS02', '2025-2026', 8.85, 'Giỏi'),
('KQHT03', 'TS03', '2025-2026', 8.40, 'Giỏi'),
('KQHT04', 'TS04', '2025-2026', 7.90, 'Khá'),
('KQHT05', 'TS05', '2025-2026', 7.50, 'Khá'),
('KQHT06', 'TS06', '2025-2026', 6.80, 'Khá'),
('KQHT07', 'TS07', '2025-2026', 8.20, 'Giỏi'),
('KQHT08', 'TS08', '2025-2026', 7.30, 'Khá');

INSERT INTO THI_SINH_UU_TIEN (maThiSinh, maDoiTuong) VALUES
('TS01', 'UT00'), ('TS02', 'UT01'), ('TS03', 'UT02'), ('TS04', 'UT00'),
('TS05', 'UT00'), ('TS06', 'UT00'), ('TS07', 'UT00'), ('TS08', 'UT00');

INSERT INTO HO_SO_DU_THI (maHoSo, maThiSinh, maKyThi, ngayLap, trangThai, ngayDuyet) VALUES
('HS01', 'TS01', 'KT2026', '2026-05-10', 'Đã duyệt', '2026-05-12'),
('HS02', 'TS02', 'KT2026', '2026-05-10', 'Đã duyệt', '2026-05-12'),
('HS03', 'TS03', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12'),
('HS04', 'TS04', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12'),
('HS05', 'TS05', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12'),
('HS06', 'TS06', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12'),
('HS07', 'TS07', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12'),
('HS08', 'TS08', 'KT2026', '2026-05-11', 'Đã duyệt', '2026-05-12');

INSERT INTO NGUYEN_VONG (maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan) VALUES
('NV01', 'HS01', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 08:30:00'),
('NV02', 'HS01', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 08:30:00'),
('NV03', 'HS02', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 09:00:00'),
('NV04', 'HS02', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 09:00:00'),
('NV05', 'HS03', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 09:15:00'),
('NV06', 'HS03', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 09:15:00'),
('NV07', 'HS04', 'THPT02', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 10:00:00'),
('NV08', 'HS04', 'THPT03', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 10:00:00'),
('NV09', 'HS05', 'THPT03', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 10:20:00'),
('NV10', 'HS06', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 11:00:00'),
('NV11', 'HS07', 'THPT02', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 11:15:00'),
('NV12', 'HS07', 'THPT03', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 11:15:00'),
('NV13', 'HS08', 'THPT03', 'HE_THUONG', 1, 'Đã xác nhận', '2026-05-15 11:30:00'),
('NV14', 'HS08', 'THPT01', 'HE_THUONG', 2, 'Đã xác nhận', '2026-05-15 11:30:00');

INSERT INTO PHAN_BO_THI_SINH (maPhanBo, maHoSo, maPhong, soBaoDanh, trangThai) VALUES
('PB01', 'HS01', 'P001', '020001', 'Đã phân bổ'),
('PB02', 'HS02', 'P001', '020002', 'Đã phân bổ'),
('PB03', 'HS03', 'P001', '020003', 'Đã phân bổ'),
('PB04', 'HS04', 'P001', '020004', 'Đã phân bổ'),
('PB05', 'HS05', 'P001', '020005', 'Đã phân bổ'),
('PB06', 'HS06', 'P001', '020006', 'Đã phân bổ'),
('PB07', 'HS07', 'P004', '020007', 'Đã phân bổ'),
('PB08', 'HS08', 'P004', '020008', 'Đã phân bổ');

INSERT INTO TUI_BAI_THI (maTuiBaiThi, maKyThi, maMon, maPhong, maBi, trangThai) VALUES
('TUI_TOAN',     'KT2026', 'MON_TOAN', 'P001', 'BI_T01',    'Đã chấm xong'),
('TUI_VAN',      'KT2026', 'MON_VAN',  'P001', 'BI_V01',    'Đã chấm xong'),
('TUI_ANH',      'KT2026', 'MON_ANH',  'P001', 'BI_A01',    'Đã chấm xong'),
('TUI26_TOAN_P4','KT2026', 'MON_TOAN', 'P004', 'BI26_T04',  'Đã chấm xong'),
('TUI26_VAN_P4', 'KT2026', 'MON_VAN',  'P004', 'BI26_V04',  'Đã chấm xong'),
('TUI26_ANH_P4', 'KT2026', 'MON_ANH',  'P004', 'BI26_A04',  'Đã chấm xong');

INSERT INTO PHAN_CONG_CHAM_THI (maTuiBaiThi, maCBCT1, maCBCT2, nguoiThucHien) VALUES
('TUI_TOAN',      'CB2601', 'CB2602', 'ND_SO01'),
('TUI_VAN',       'CB2605', 'CB2606', 'ND_SO01'),
('TUI_ANH',       'CB2609', 'CB2610', 'ND_SO01'),
('TUI26_TOAN_P4', 'CB2603', 'CB2604', 'ND_SO01'),
('TUI26_VAN_P4',  'CB2607', 'CB2608', 'ND_SO01'),
('TUI26_ANH_P4',  'CB2611', 'CB2612', 'ND_SO01');

INSERT INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai) VALUES
('BT01', 'PB01', 'MON_TOAN', 'TUI_TOAN',      'PH01', 'Đã chấm'),
('BT02', 'PB01', 'MON_VAN',  'TUI_VAN',       'PH02', 'Đã chấm'),
('BT03', 'PB01', 'MON_ANH',  'TUI_ANH',       'PH03', 'Đã chấm'),
('BT04', 'PB02', 'MON_TOAN', 'TUI_TOAN',      'PH04', 'Đã chấm'),
('BT05', 'PB02', 'MON_VAN',  'TUI_VAN',       'PH05', 'Đã chấm'),
('BT06', 'PB02', 'MON_ANH',  'TUI_ANH',       'PH06', 'Đã chấm'),
('BT07', 'PB03', 'MON_TOAN', 'TUI_TOAN',      'PH07', 'Đã chấm'),
('BT08', 'PB03', 'MON_VAN',  'TUI_VAN',       'PH08', 'Đã chấm'),
('BT09', 'PB03', 'MON_ANH',  'TUI_ANH',       'PH09', 'Đã chấm'),
('BT10', 'PB04', 'MON_TOAN', 'TUI_TOAN',      'PH10', 'Đã chấm'),
('BT11', 'PB04', 'MON_VAN',  'TUI_VAN',       'PH11', 'Đã chấm'),
('BT12', 'PB04', 'MON_ANH',  'TUI_ANH',       'PH12', 'Đã chấm'),
('BT13', 'PB05', 'MON_TOAN', 'TUI_TOAN',      'PH13', 'Đã chấm'),
('BT14', 'PB05', 'MON_VAN',  'TUI_VAN',       'PH14', 'Đã chấm'),
('BT15', 'PB05', 'MON_ANH',  'TUI_ANH',       'PH15', 'Đã chấm'),
('BT16', 'PB06', 'MON_TOAN', 'TUI_TOAN',      'PH16', 'Đã chấm'),
('BT17', 'PB06', 'MON_VAN',  'TUI_VAN',       'PH17', 'Đã chấm'),
('BT18', 'PB06', 'MON_ANH',  'TUI_ANH',       'PH18', 'Đã chấm'),
('BT19', 'PB07', 'MON_TOAN', 'TUI26_TOAN_P4', 'PH19', 'Đã chấm'),
('BT20', 'PB07', 'MON_VAN',  'TUI26_VAN_P4',  'PH20', 'Đã chấm'),
('BT21', 'PB07', 'MON_ANH',  'TUI26_ANH_P4',  'PH21', 'Đã chấm'),
('BT22', 'PB08', 'MON_TOAN', 'TUI26_TOAN_P4', 'PH22', 'Đã chấm'),
('BT23', 'PB08', 'MON_VAN',  'TUI26_VAN_P4',  'PH23', 'Đã chấm'),
('BT24', 'PB08', 'MON_ANH',  'TUI26_ANH_P4',  'PH24', 'Đã chấm');

INSERT INTO DIEM_THI (maDiemThi, maBaiThi, diem, trangThai, nguoiCapNhat, thoiGianCapNhat, thoiGianChot) VALUES
('DT01', 'BT01', 9.25, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT02', 'BT02', 8.50, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT03', 'BT03', 9.50, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT04', 'BT04', 8.75, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT05', 'BT05', 8.25, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT06', 'BT06', 8.50, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT07', 'BT07', 8.00, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT08', 'BT08', 7.75, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT09', 'BT09', 8.00, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT10', 'BT10', 7.50, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT11', 'BT11', 7.50, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT12', 'BT12', 7.25, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT13', 'BT13', 7.00, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT14', 'BT14', 6.75, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT15', 'BT15', 7.25, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT16', 'BT16', 5.00, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT17', 'BT17', 5.25, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT18', 'BT18', 4.75, 'Đã chốt', 'ND_SO01', '2026-06-15 09:00:00', '2026-06-16 15:00:00'),
('DT19', 'BT19', 7.75, 'Đã chốt', 'ND_M4HT01', '2026-06-15 09:30:00', '2026-06-16 15:00:00'),
('DT20', 'BT20', 7.50, 'Đã chốt', 'ND_M4HT01', '2026-06-15 09:30:00', '2026-06-16 15:00:00'),
('DT21', 'BT21', 7.75, 'Đã chốt', 'ND_M4HT01', '2026-06-15 09:30:00', '2026-06-16 15:00:00'),
('DT22', 'BT22', 6.50, 'Đã chốt', 'ND_M4HT01', '2026-06-15 09:30:00', '2026-06-16 15:00:00'),
('DT23', 'BT23', 6.50, 'Đã chốt', 'ND_M4HT01', '2026-06-15 09:30:00', '2026-06-16 15:00:00'),
('DT24', 'BT24', 6.50, 'Đã chốt', 'ND_M4HT01', '2026-06-15 09:30:00', '2026-06-16 15:00:00');

-- ============================================================================
-- 10. DỮ LIỆU THÍ SINH KỲ 3: KT2027 (ĐANG MỞ - PHỤC VỤ TEST MODULE 1, 2, 3, 4)
--     - Nhóm A (TS09..TS14, P002/DD01): Đã phân bổ -> Chờ làm phách & phân công chấm (Module 3)
--     - Nhóm B (TS15..TS18, P005/DD02): Đã làm phách & phân công -> Chờ nhập điểm (Module 4)
--     - Nhóm C (TS19..TS24): Chưa đăng ký NV (Module 1) & Chưa phân bổ phòng thi (Module 2)
--     Tài khoản: ts009 .. ts024 (mật khẩu Demo@2027)
-- ============================================================================
INSERT INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES
('ND_TS09', 'ts009', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Lê Hoàng Phúc',    'Hoạt động', 0),
('ND_TS10', 'ts010', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phạm Ngọc Hân',    'Hoạt động', 0),
('ND_TS11', 'ts011', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Bùi Đức Anh',      'Hoạt động', 0),
('ND_TS12', 'ts012', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Đỗ Khánh Linh',    'Hoạt động', 0),
('ND_TS13', 'ts013', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Vũ Tuấn Kiệt',     'Hoạt động', 0),
('ND_TS14', 'ts014', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Ngô Bảo Ngọc',     'Hoạt động', 0),
('ND_TS15', 'ts015', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Huỳnh Gia Hưng',   'Hoạt động', 0),
('ND_TS16', 'ts016', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Dương Phương Anh', 'Hoạt động', 0),
('ND_TS17', 'ts017', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trương Quang Huy', 'Hoạt động', 0),
('ND_TS18', 'ts018', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phan Minh Thư',    'Hoạt động', 0),
('ND_TS19', 'ts019', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Nguyễn Minh Anh',  'Hoạt động', 0),
('ND_TS20', 'ts020', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Trần Quốc Bình',   'Hoạt động', 0),
('ND_TS21', 'ts021', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Lê Thị Chi',       'Hoạt động', 0),
('ND_TS22', 'ts022', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Phạm Đức Dũng',    'Hoạt động', 0),
('ND_TS23', 'ts023', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Võ Ngọc Hà',       'Hoạt động', 0),
('ND_TS24', 'ts024', '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC', 'Đặng Gia Khang',   'Hoạt động', 0);

INSERT INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES
('ND_TS09', 'VT_TS'), ('ND_TS10', 'VT_TS'), ('ND_TS11', 'VT_TS'), ('ND_TS12', 'VT_TS'),
('ND_TS13', 'VT_TS'), ('ND_TS14', 'VT_TS'), ('ND_TS15', 'VT_TS'), ('ND_TS16', 'VT_TS'),
('ND_TS17', 'VT_TS'), ('ND_TS18', 'VT_TS'), ('ND_TS19', 'VT_TS'), ('ND_TS20', 'VT_TS'),
('ND_TS21', 'VT_TS'), ('ND_TS22', 'VT_TS'), ('ND_TS23', 'VT_TS'), ('ND_TS24', 'VT_TS');

INSERT INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung) VALUES
('TS09', '079212000009', 'Lê Hoàng Phúc',    '2012-06-10', 'Nam', 'Quận 3, TP.HCM',   'THCS02', 'ND_TS09'),
('TS10', '079312000010', 'Phạm Ngọc Hân',    '2012-08-25', 'Nữ',  'Quận 3, TP.HCM',   'THCS02', 'ND_TS10'),
('TS11', '079212000011', 'Bùi Đức Anh',      '2012-01-12', 'Nam', 'Quận 5, TP.HCM',   'THCS03', 'ND_TS11'),
('TS12', '079312000012', 'Đỗ Khánh Linh',    '2012-03-18', 'Nữ',  'Quận 5, TP.HCM',   'THCS03', 'ND_TS12'),
('TS13', '079212000013', 'Vũ Tuấn Kiệt',     '2012-05-22', 'Nam', 'Quận 5, TP.HCM',   'THCS03', 'ND_TS13'),
('TS14', '079312000014', 'Ngô Bảo Ngọc',     '2012-07-30', 'Nữ',  'Quận 10, TP.HCM',  'THCS04', 'ND_TS14'),
('TS15', '079212000015', 'Huỳnh Gia Hưng',   '2012-09-14', 'Nam', 'Quận 10, TP.HCM',  'THCS04', 'ND_TS15'),
('TS16', '079312000016', 'Dương Phương Anh', '2012-11-05', 'Nữ',  'Quận 7, TP.HCM',   'THCS05', 'ND_TS16'),
('TS17', '079212000017', 'Trương Quang Huy', '2012-10-19', 'Nam', 'Quận 7, TP.HCM',   'THCS05', 'ND_TS17'),
('TS18', '079312000018', 'Phan Minh Thư',    '2012-12-01', 'Nữ',  'Quận 7, TP.HCM',   'THCS05', 'ND_TS18'),
('TS19', '079212000019', 'Nguyễn Minh Anh',  '2012-01-20', 'Nam', 'Tân Bình, TP.HCM', 'THCS01', 'ND_TS19'),
('TS20', '079312000020', 'Trần Quốc Bình',   '2012-02-18', 'Nam', 'Tân Bình, TP.HCM', 'THCS01', 'ND_TS20'),
('TS21', '079312000021', 'Lê Thị Chi',       '2012-03-22', 'Nữ',  'Quận 3, TP.HCM',   'THCS02', 'ND_TS21'),
('TS22', '079212000022', 'Phạm Đức Dũng',    '2012-04-09', 'Nam', 'Quận 10, TP.HCM',  'THCS04', 'ND_TS22'),
('TS23', '079312000023', 'Võ Ngọc Hà',       '2012-05-11', 'Nữ',  'Quận 5, TP.HCM',   'THCS03', 'ND_TS23'),
('TS24', '079212000024', 'Đặng Gia Khang',   '2012-06-27', 'Nam', 'Quận 7, TP.HCM',   'THCS05', 'ND_TS24');

INSERT INTO KET_QUA_HOC_TAP (maKetQuaHocTap, maThiSinh, namHoc, diemHocTap, xepLoai) VALUES
('KQHT09', 'TS09', '2026-2027', 8.70, 'Giỏi'),
('KQHT10', 'TS10', '2026-2027', 8.30, 'Giỏi'),
('KQHT11', 'TS11', '2026-2027', 7.90, 'Khá'),
('KQHT12', 'TS12', '2026-2027', 9.00, 'Giỏi'),
('KQHT13', 'TS13', '2026-2027', 8.10, 'Giỏi'),
('KQHT14', 'TS14', '2026-2027', 7.60, 'Khá'),
('KQHT15', 'TS15', '2026-2027', 8.80, 'Giỏi'),
('KQHT16', 'TS16', '2026-2027', 8.40, 'Giỏi'),
('KQHT17', 'TS17', '2026-2027', 9.15, 'Giỏi'),
('KQHT18', 'TS18', '2026-2027', 7.20, 'Khá'),
('KQHT19', 'TS19', '2026-2027', 8.60, 'Giỏi'),
('KQHT20', 'TS20', '2026-2027', 8.00, 'Giỏi'),
('KQHT21', 'TS21', '2026-2027', 7.75, 'Khá'),
('KQHT22', 'TS22', '2026-2027', 8.45, 'Giỏi'),
('KQHT23', 'TS23', '2026-2027', 7.40, 'Khá'),
('KQHT24', 'TS24', '2026-2027', 8.95, 'Giỏi');

INSERT INTO THI_SINH_UU_TIEN (maThiSinh, maDoiTuong) VALUES
('TS09', 'UT00'), ('TS10', 'UT00'), ('TS11', 'UT01'), ('TS12', 'UT00'),
('TS13', 'UT02'), ('TS14', 'UT00'), ('TS15', 'UT00'), ('TS16', 'UT01'),
('TS17', 'UT00'), ('TS18', 'UT00'), ('TS19', 'UT00'), ('TS20', 'UT02'),
('TS21', 'UT00'), ('TS22', 'UT00'), ('TS23', 'UT01'), ('TS24', 'UT00');

INSERT INTO HO_SO_DU_THI (maHoSo, maThiSinh, maKyThi, ngayLap, trangThai, ngayDuyet) VALUES
('HS09', 'TS09', 'KT2027', '2027-05-10', 'Đã duyệt', '2027-05-12'),
('HS10', 'TS10', 'KT2027', '2027-05-10', 'Đã duyệt', '2027-05-12'),
('HS11', 'TS11', 'KT2027', '2027-05-10', 'Đã duyệt', '2027-05-12'),
('HS12', 'TS12', 'KT2027', '2027-05-10', 'Đã duyệt', '2027-05-12'),
('HS13', 'TS13', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12'),
('HS14', 'TS14', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12'),
('HS15', 'TS15', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12'),
('HS16', 'TS16', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12'),
('HS17', 'TS17', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12'),
('HS18', 'TS18', 'KT2027', '2027-05-11', 'Đã duyệt', '2027-05-12'),
('HS19', 'TS19', 'KT2027', '2027-05-12', 'Đã duyệt', '2027-05-13'),
('HS20', 'TS20', 'KT2027', '2027-05-12', 'Đã duyệt', '2027-05-13'),
('HS21', 'TS21', 'KT2027', '2027-05-12', 'Đã duyệt', '2027-05-13'),
('HS22', 'TS22', 'KT2027', '2027-05-12', 'Đã duyệt', '2027-05-13'),
('HS23', 'TS23', 'KT2027', '2027-05-12', 'Đã duyệt', '2027-05-13'),
('HS24', 'TS24', 'KT2027', '2027-05-12', 'Đã duyệt', '2027-05-13');

-- Nguyện vọng đã xác nhận cho Nhóm A & B (TS09..TS18); Nhóm C (TS19..TS24) để trống để test Module 1 đăng ký/cập nhật NV
INSERT INTO NGUYEN_VONG (maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan) VALUES
('NV27_09_1', 'HS09', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 08:30:00'),
('NV27_09_2', 'HS09', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2027-05-15 08:30:00'),
('NV27_10_1', 'HS10', 'THPT02', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 08:40:00'),
('NV27_10_2', 'HS10', 'THPT03', 'HE_THUONG', 2, 'Đã xác nhận', '2027-05-15 08:40:00'),
('NV27_11_1', 'HS11', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 08:50:00'),
('NV27_12_1', 'HS12', 'THPT03', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 09:00:00'),
('NV27_13_1', 'HS13', 'THPT02', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 09:10:00'),
('NV27_14_1', 'HS14', 'THPT03', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 09:20:00'),
('NV27_15_1', 'HS15', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 09:30:00'),
('NV27_15_2', 'HS15', 'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', '2027-05-15 09:30:00'),
('NV27_16_1', 'HS16', 'THPT02', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 09:40:00'),
('NV27_17_1', 'HS17', 'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 09:50:00'),
('NV27_18_1', 'HS18', 'THPT03', 'HE_THUONG', 1, 'Đã xác nhận', '2027-05-15 10:00:00');

-- Phân bổ phòng thi cho Nhóm A (P002/DD01) và Nhóm B (P005/DD02); Nhóm C (HS19..HS24) chưa phân bổ để test Module 2
INSERT INTO PHAN_BO_THI_SINH (maPhanBo, maHoSo, maPhong, soBaoDanh, trangThai) VALUES
('PB2701', 'HS09', 'P002', '270001', 'Đã phân bổ'),
('PB2702', 'HS10', 'P002', '270002', 'Đã phân bổ'),
('PB2703', 'HS11', 'P002', '270003', 'Đã phân bổ'),
('PB2704', 'HS12', 'P002', '270004', 'Đã phân bổ'),
('PB2705', 'HS13', 'P002', '270005', 'Đã phân bổ'),
('PB2706', 'HS14', 'P002', '270006', 'Đã phân bổ'),
('PB2707', 'HS15', 'P005', '270007', 'Đã phân bổ'),
('PB2708', 'HS16', 'P005', '270008', 'Đã phân bổ'),
('PB2709', 'HS17', 'P005', '270009', 'Đã phân bổ'),
('PB2710', 'HS18', 'P005', '270010', 'Đã phân bổ');

-- Túi bài thi KT2027:
--   P002 (DD01): chưa làm phách, chưa phân công chấm (test Module 3)
--   P005 (DD02): đã làm phách, đã phân công chấm, chưa nhập điểm (test Module 4)
INSERT INTO TUI_BAI_THI (maTuiBaiThi, maKyThi, maMon, maPhong, maBi, trangThai) VALUES
('TUI27_TOAN_P2', 'KT2027', 'MON_TOAN', 'P002', '',         'Chờ chấm'),
('TUI27_VAN_P2',  'KT2027', 'MON_VAN',  'P002', '',         'Chờ chấm'),
('TUI27_ANH_P2',  'KT2027', 'MON_ANH',  'P002', '',         'Chờ chấm'),
('TUI27_TOAN_P5', 'KT2027', 'MON_TOAN', 'P005', 'BI27_T05', 'Chờ chấm'),
('TUI27_VAN_P5',  'KT2027', 'MON_VAN',  'P005', 'BI27_V05', 'Chờ chấm'),
('TUI27_ANH_P5',  'KT2027', 'MON_ANH',  'P005', 'BI27_A05', 'Chờ chấm');

INSERT INTO PHAN_CONG_CHAM_THI (maTuiBaiThi, maCBCT1, maCBCT2, nguoiThucHien) VALUES
('TUI27_TOAN_P5', 'CB2701', 'CB2702', 'ND_SO01'),
('TUI27_VAN_P5',  'CB2703', 'CB2704', 'ND_SO01'),
('TUI27_ANH_P5',  'CB2705', 'CB2706', 'ND_SO01');

INSERT INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai) VALUES
-- P002 (chưa làm phách)
('B27T01', 'PB2701', 'MON_TOAN', 'TUI27_TOAN_P2', NULL, 'Chờ làm phách'),
('B27T02', 'PB2702', 'MON_TOAN', 'TUI27_TOAN_P2', NULL, 'Chờ làm phách'),
('B27T03', 'PB2703', 'MON_TOAN', 'TUI27_TOAN_P2', NULL, 'Chờ làm phách'),
('B27T04', 'PB2704', 'MON_TOAN', 'TUI27_TOAN_P2', NULL, 'Chờ làm phách'),
('B27T05', 'PB2705', 'MON_TOAN', 'TUI27_TOAN_P2', NULL, 'Chờ làm phách'),
('B27T06', 'PB2706', 'MON_TOAN', 'TUI27_TOAN_P2', NULL, 'Chờ làm phách'),
('B27V01', 'PB2701', 'MON_VAN',  'TUI27_VAN_P2',  NULL, 'Chờ làm phách'),
('B27V02', 'PB2702', 'MON_VAN',  'TUI27_VAN_P2',  NULL, 'Chờ làm phách'),
('B27V03', 'PB2703', 'MON_VAN',  'TUI27_VAN_P2',  NULL, 'Chờ làm phách'),
('B27V04', 'PB2704', 'MON_VAN',  'TUI27_VAN_P2',  NULL, 'Chờ làm phách'),
('B27V05', 'PB2705', 'MON_VAN',  'TUI27_VAN_P2',  NULL, 'Chờ làm phách'),
('B27V06', 'PB2706', 'MON_VAN',  'TUI27_VAN_P2',  NULL, 'Chờ làm phách'),
('B27A01', 'PB2701', 'MON_ANH',  'TUI27_ANH_P2',  NULL, 'Chờ làm phách'),
('B27A02', 'PB2702', 'MON_ANH',  'TUI27_ANH_P2',  NULL, 'Chờ làm phách'),
('B27A03', 'PB2703', 'MON_ANH',  'TUI27_ANH_P2',  NULL, 'Chờ làm phách'),
('B27A04', 'PB2704', 'MON_ANH',  'TUI27_ANH_P2',  NULL, 'Chờ làm phách'),
('B27A05', 'PB2705', 'MON_ANH',  'TUI27_ANH_P2',  NULL, 'Chờ làm phách'),
('B27A06', 'PB2706', 'MON_ANH',  'TUI27_ANH_P2',  NULL, 'Chờ làm phách'),
-- P005 (đã làm phách, chờ nhập điểm Module 4)
('B27T07', 'PB2707', 'MON_TOAN', 'TUI27_TOAN_P5', 'MP27T07', 'Đã làm phách'),
('B27T08', 'PB2708', 'MON_TOAN', 'TUI27_TOAN_P5', 'MP27T08', 'Đã làm phách'),
('B27T09', 'PB2709', 'MON_TOAN', 'TUI27_TOAN_P5', 'MP27T09', 'Đã làm phách'),
('B27T10', 'PB2710', 'MON_TOAN', 'TUI27_TOAN_P5', 'MP27T10', 'Đã làm phách'),
('B27V07', 'PB2707', 'MON_VAN',  'TUI27_VAN_P5',  'MP27V07', 'Đã làm phách'),
('B27V08', 'PB2708', 'MON_VAN',  'TUI27_VAN_P5',  'MP27V08', 'Đã làm phách'),
('B27V09', 'PB2709', 'MON_VAN',  'TUI27_VAN_P5',  'MP27V09', 'Đã làm phách'),
('B27V10', 'PB2710', 'MON_VAN',  'TUI27_VAN_P5',  'MP27V10', 'Đã làm phách'),
('B27A07', 'PB2707', 'MON_ANH',  'TUI27_ANH_P5',  'MP27A07', 'Đã làm phách'),
('B27A08', 'PB2708', 'MON_ANH',  'TUI27_ANH_P5',  'MP27A08', 'Đã làm phách'),
('B27A09', 'PB2709', 'MON_ANH',  'TUI27_ANH_P5',  'MP27A09', 'Đã làm phách'),
('B27A10', 'PB2710', 'MON_ANH',  'TUI27_ANH_P5',  'MP27A10', 'Đã làm phách');

-- Nhật ký mẫu đồng bộ ban đầu
INSERT INTO NHAT_KY_HE_THONG (maNguoiDung, thoiGian, thaoTac, noiDung, doiTuongTacDong, maBanGhi) VALUES
('ND_SO01',   '2025-06-20 09:00:00', 'PHE_DUYET_KQTS',    'Phê duyệt 6 kết quả xét tuyển kỳ KT2025',                      'KET_QUA_XET_TUYEN',    'KT2025'),
('ND_THPT01', '2025-06-21 08:30:00', 'TIEP_NHAN_DSTT',    'Trường THPT01 xác nhận tiếp nhận danh sách trúng tuyển kỳ KT2025','DANH_SACH_TRUNG_TUYEN','DS2501'),
('ND_THPT01', '2025-06-25 10:15:00', 'XAC_NHAN_NHAP_HOC', 'Xác nhận nhập học hồ sơ NH2501',                              'XAC_NHAN_NHAP_HOC',    'XN2501'),
('ND_SO01',   '2026-05-01 08:00:00', 'PHE_DUYET_CHI_TIEU','Phê duyệt chỉ tiêu tuyển sinh năm 2026 (KH2026) cho 3 trường THPT','CHI_TIEU_TUYEN_SINH',  'KH2026');
