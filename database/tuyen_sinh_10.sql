-- DATABASE CHUAN DUNG CHUNG CHO MODULE 1-5 - tuyen_sinh_10
-- Import duy nhat file nay tren phpMyAdmin de tao database va du lieu kiem thu.
-- Tat ca module ket noi MySQL qua includes/config.php.


-- ============================================================================
-- HỆ THỐNG QUẢN LÝ TUYỂN SINH LỚP 10 - CSDL CHUẨN THEO ĐẶC TẢ MỤC 6
-- Tương thích MySQL 8.0+ / MariaDB 10.4+ (XAMPP)
-- ============================================================================
CREATE DATABASE IF NOT EXISTS tuyen_sinh_10 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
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
    maMon VARCHAR(20) NOT NULL,
    maPhong VARCHAR(20) NOT NULL,
    maBi VARCHAR(30) NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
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

-- ============================================================================
-- 3. THIẾT KẾ PROCEDURE (MỤC 3.9 & 3.10 TRONG ĐẶC TẢ)
-- ============================================================================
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

INSERT IGNORE INTO TRUONG_THPT (maTruongTHPT, tenTruong, diaChi, khaNangTiepNhan) VALUES
('THPT01', 'THPT Nguyễn Thượng Hiền', '649 Hoàng Văn Thụ, Tân Bình, TP.HCM', 500),
('THPT02', 'THPT Gia Định', '44 Võ Oanh, Bình Thạnh, TP.HCM', 600),
('THPT03', 'THPT Phú Nhuận', '5 Hoàng Minh Giám, Phú Nhuận, TP.HCM', 550);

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
('VT_SO',   'Q_LAP_HS'),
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
<<<<<<< HEAD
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
=======
-- MODULE 4 - dung chung MySQL tuyen_sinh_10; schema va du lieu test nam trong file tong hop nay.
-- Khong tao database moi; khong DROP, khong ghi de diem da cap nhat.
-- Bo sung hai tai khoan test vao database dang nhap chung; khong ghi de tai khoan cu.
-- CHI CHAY TREN MYSQL LOCAL DE KIEM THU. Tao 2 tai khoan can bo chung.
-- Khong sua bang diem Module 5, khong ghi de tai khoan hien co.
-- Mat khau hai tai khoan: Module4@2027. Khong dung tai khoan nay khi trien khai that.
USE tuyen_sinh_10;
SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;
START TRANSACTION;
INSERT IGNORE INTO NGUOI_DUNG
(maNguoiDung,tenDangNhap,matKhauHash,hoTen,trangThaiTaiKhoan,soLanDangNhapSai)
VALUES
('ND_M4HT01','m4_hoidongthi','$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq','Cán bộ hội đồng thi (kiểm thử)','Hoạt động',0),
('ND_M4PK01','m4_phuckhao','$2y$12$cZ7NH.gOAxHYWmfqR3W7qeNlDU.eL2zrfmH2MmLgsBUy1wBCEDGfq','Cán bộ hội đồng phúc khảo (kiểm thử)','Hoạt động',0);
INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung,maVaiTro)
SELECT maNguoiDung,'VT_SO' FROM NGUOI_DUNG
WHERE (maNguoiDung='ND_M4HT01' AND tenDangNhap='m4_hoidongthi')
   OR (maNguoiDung='ND_M4PK01' AND tenDangNhap='m4_phuckhao');
COMMIT;
-- Hai tai khoan chua co quyen Module 4. Dang nhap canbo_so de cap quyen.

-- Cac bang nghiep vu M4_ trong CSDL chung.
USE tuyen_sinh_10;
SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS M4_PHAN_QUYEN (
    maNguoiDung VARCHAR(10) PRIMARY KEY COMMENT 'Ma tai khoan tu CSDL dang nhap chung',
    vaiTro ENUM('admin','hdt','hdpk','none') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_DIA_DIEM_THI (
    maDiaDiem VARCHAR(10) PRIMARY KEY,
    tenDiaDiem VARCHAR(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_MON_THI (
    maMon VARCHAR(10) PRIMARY KEY,
    tenMon VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_THI_SINH (
    soBaoDanh VARCHAR(20) PRIMARY KEY,
    maNguoiDung VARCHAR(10) UNIQUE NULL,
    hoTen VARCHAR(100) NOT NULL,
    ngaySinh DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_TUI_BAI (
    maTuiBai VARCHAR(30) PRIMARY KEY,
    maDiaDiem VARCHAR(10) NOT NULL,
    maMon VARCHAR(10) NOT NULL,
    maBi VARCHAR(40) NOT NULL,
    FOREIGN KEY (maDiaDiem) REFERENCES M4_DIA_DIEM_THI(maDiaDiem),
    FOREIGN KEY (maMon) REFERENCES M4_MON_THI(maMon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_BAI_THI (
    maBaiThi VARCHAR(10) PRIMARY KEY,
    maPhach VARCHAR(30) UNIQUE NOT NULL,
    soBaoDanh VARCHAR(20) NOT NULL,
    maTuiBai VARCHAR(30) NOT NULL,
    trangThai VARCHAR(40) NOT NULL DEFAULT 'Chưa cập nhật',
    FOREIGN KEY (soBaoDanh) REFERENCES M4_THI_SINH(soBaoDanh),
    FOREIGN KEY (maTuiBai) REFERENCES M4_TUI_BAI(maTuiBai)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_DIEM_THI (
    maBaiThi VARCHAR(10) PRIMARY KEY,
    diem DECIMAL(4,2) NOT NULL CHECK (diem BETWEEN 0 AND 10),
    daChot TINYINT(1) NOT NULL DEFAULT 0,
    trangThai VARCHAR(40) NOT NULL,
    nguoiCapNhat VARCHAR(10) NOT NULL,
    thoiGianCapNhat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (maBaiThi) REFERENCES M4_BAI_THI(maBaiThi)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_DIEM_PHUC_KHAO (
    maBaiThi VARCHAR(10) PRIMARY KEY,
    diemBanDau DECIMAL(4,2) NOT NULL CHECK (diemBanDau BETWEEN 0 AND 10),
    diemPhucKhao DECIMAL(4,2) NULL CHECK (diemPhucKhao BETWEEN 0 AND 10),
    bienBanGiaiTrinh VARCHAR(255) NULL,
    trangThai VARCHAR(40) NOT NULL DEFAULT 'Chờ cập nhật',
    nguoiCapNhat VARCHAR(10) NULL,
    thoiGianCapNhat DATETIME NULL,
    FOREIGN KEY (maBaiThi) REFERENCES M4_DIEM_THI(maBaiThi)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ket qua cong bo la ban chot doc lap; diem phuc khao cho phe duyet lai.
CREATE TABLE IF NOT EXISTS M4_KET_QUA (
    soBaoDanh VARCHAR(20) PRIMARY KEY,
    daCongBo TINYINT(1) NOT NULL DEFAULT 0,
    diemUuTien DECIMAL(4,2) NOT NULL DEFAULT 0,
    truongTrungTuyen VARCHAR(150) NULL,
    nguyenVong VARCHAR(10) NULL,
    ketQua VARCHAR(40) NULL,
    trangThaiNhapHoc VARCHAR(100) NULL,
    FOREIGN KEY (soBaoDanh) REFERENCES M4_THI_SINH(soBaoDanh)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_DIEM_CONG_BO (
    soBaoDanh VARCHAR(20) NOT NULL,
    maMon VARCHAR(10) NOT NULL,
    diem DECIMAL(4,2) NOT NULL CHECK (diem BETWEEN 0 AND 10),
    PRIMARY KEY (soBaoDanh,maMon),
    FOREIGN KEY (soBaoDanh) REFERENCES M4_KET_QUA(soBaoDanh),
    FOREIGN KEY (maMon) REFERENCES M4_MON_THI(maMon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS M4_NHAT_KY (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    maNguoiDung VARCHAR(10) NOT NULL,
    useCase VARCHAR(30) NOT NULL,
    thaoTac VARCHAR(100) NOT NULL,
    noiDung TEXT NOT NULL,
    thoiGian DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Seed co the import lai ma khong ghi de diem da cap nhat.
START TRANSACTION;
-- Tra mã người dùng thật theo tên đăng nhập, không giả định mã cố định.
INSERT IGNORE INTO M4_PHAN_QUYEN (maNguoiDung,vaiTro)
SELECT n.maNguoiDung, 'admin' FROM tuyen_sinh_10.NGUOI_DUNG n
JOIN tuyen_sinh_10.NGUOI_DUNG_VAI_TRO v ON v.maNguoiDung COLLATE utf8mb4_unicode_ci = n.maNguoiDung COLLATE utf8mb4_unicode_ci
WHERE n.tenDangNhap='canbo_so' AND v.maVaiTro='VT_SO';
INSERT IGNORE INTO M4_PHAN_QUYEN (maNguoiDung,vaiTro)
SELECT n.maNguoiDung, 'none' FROM tuyen_sinh_10.NGUOI_DUNG n
JOIN tuyen_sinh_10.NGUOI_DUNG_VAI_TRO v ON v.maNguoiDung COLLATE utf8mb4_unicode_ci = n.maNguoiDung COLLATE utf8mb4_unicode_ci
WHERE n.tenDangNhap IN ('m4_hoidongthi','m4_phuckhao') AND v.maVaiTro='VT_SO';

INSERT IGNORE INTO M4_DIA_DIEM_THI (maDiaDiem,tenDiaDiem) VALUES
('DT01', 'THPT Nguyễn Trãi'),
('DT02', 'THPT Nguyễn Du');

INSERT IGNORE INTO M4_MON_THI (maMon,tenMon) VALUES
('TOAN', 'Toán'),
('VAN', 'Ngữ văn'),
('ANH', 'Tiếng Anh');

INSERT IGNORE INTO M4_THI_SINH (soBaoDanh,maNguoiDung,hoTen,ngaySinh) VALUES
('TS001', NULL, 'Lê Minh Khôi', '2011-03-15'),
('TS002', NULL, 'Nguyễn Ngọc Bảo Trân', '2011-07-22'),
('TS003', NULL, 'Phạm Gia Huy', '2011-01-10'),
('TS004', NULL, 'Võ Hoàng Yến', '2011-09-05'),
('TS005', NULL, 'Đặng Quốc Bảo', '2011-11-18'),
('TS006', NULL, 'Hoàng Thảo Vy', '2011-05-30'),
('TS007', NULL, 'Đỗ Ngọc Linh', '2011-03-17'),
('TS008', NULL, 'Phan Hoàng Long', '2011-03-18');

-- Liên kết đúng tài khoản thí sinh của CSDL chung theo tên đăng nhập.
UPDATE M4_THI_SINH t
JOIN tuyen_sinh_10.NGUOI_DUNG n ON n.tenDangNhap COLLATE utf8mb4_unicode_ci = LOWER(t.soBaoDanh) COLLATE utf8mb4_unicode_ci
JOIN tuyen_sinh_10.NGUOI_DUNG_VAI_TRO v ON v.maNguoiDung COLLATE utf8mb4_unicode_ci = n.maNguoiDung COLLATE utf8mb4_unicode_ci AND v.maVaiTro='VT_TS'
SET t.maNguoiDung=n.maNguoiDung, t.hoTen=n.hoTen
WHERE t.soBaoDanh IN ('TS001','TS002','TS003','TS004','TS005','TS006')
AND t.maNguoiDung IS NULL;

INSERT IGNORE INTO M4_TUI_BAI (maTuiBai,maDiaDiem,maMon,maBi) VALUES
('DT01-TOAN-01', 'DT01', 'TOAN', 'MB-DT01-TOAN-01'),
('DT01-TOAN-02', 'DT01', 'TOAN', 'MB-DT01-TOAN-02'),
('DT01-VAN-01', 'DT01', 'VAN', 'MB-DT01-VAN-01'),
('DT01-VAN-02', 'DT01', 'VAN', 'MB-DT01-VAN-02'),
('DT01-ANH-01', 'DT01', 'ANH', 'MB-DT01-ANH-01'),
('DT01-ANH-02', 'DT01', 'ANH', 'MB-DT01-ANH-02'),
('DT02-TOAN-01', 'DT02', 'TOAN', 'MB-DT02-TOAN-01'),
('DT02-TOAN-02', 'DT02', 'TOAN', 'MB-DT02-TOAN-02'),
('DT02-VAN-01', 'DT02', 'VAN', 'MB-DT02-VAN-01'),
('DT02-VAN-02', 'DT02', 'VAN', 'MB-DT02-VAN-02'),
('DT02-ANH-01', 'DT02', 'ANH', 'MB-DT02-ANH-01'),
('DT02-ANH-02', 'DT02', 'ANH', 'MB-DT02-ANH-02');

INSERT IGNORE INTO M4_BAI_THI (maBaiThi,maPhach,soBaoDanh,maTuiBai,trangThai) VALUES
('BT001', 'MP001', 'TS001', 'DT01-TOAN-02', 'Đã chốt'),
('BT002', 'MP002', 'TS001', 'DT01-VAN-02', 'Đã chốt'),
('BT003', 'MP003', 'TS001', 'DT01-ANH-02', 'Đã chốt'),
('BT004', 'MP004', 'TS002', 'DT01-TOAN-02', 'Đã chốt'),
('BT005', 'MP005', 'TS002', 'DT01-VAN-02', 'Đã chốt'),
('BT006', 'MP006', 'TS002', 'DT01-ANH-02', 'Đã chốt'),
('BT007', 'MP007', 'TS003', 'DT01-TOAN-01', 'Chưa cập nhật'),
('BT008', 'MP008', 'TS003', 'DT01-VAN-01', 'Chưa cập nhật'),
('BT009', 'MP009', 'TS003', 'DT01-ANH-01', 'Chưa cập nhật'),
('BT010', 'MP010', 'TS004', 'DT01-TOAN-01', 'Chưa cập nhật'),
('BT011', 'MP011', 'TS004', 'DT01-VAN-01', 'Chưa cập nhật'),
('BT012', 'MP012', 'TS004', 'DT01-ANH-01', 'Chưa cập nhật'),
('BT013', 'MP013', 'TS005', 'DT02-TOAN-02', 'Đã chốt'),
('BT014', 'MP014', 'TS005', 'DT02-VAN-02', 'Đã chốt'),
('BT015', 'MP015', 'TS005', 'DT02-ANH-02', 'Đã chốt'),
('BT016', 'MP016', 'TS006', 'DT02-TOAN-02', 'Đã chốt'),
('BT017', 'MP017', 'TS006', 'DT02-VAN-02', 'Đã chốt'),
('BT018', 'MP018', 'TS006', 'DT02-ANH-02', 'Đã chốt'),
('BT019', 'MP019', 'TS007', 'DT02-TOAN-01', 'Chưa cập nhật'),
('BT020', 'MP020', 'TS007', 'DT02-VAN-01', 'Chưa cập nhật'),
('BT021', 'MP021', 'TS007', 'DT02-ANH-01', 'Chưa cập nhật'),
('BT022', 'MP022', 'TS008', 'DT02-TOAN-01', 'Chưa cập nhật'),
('BT023', 'MP023', 'TS008', 'DT02-VAN-01', 'Chưa cập nhật'),
('BT024', 'MP024', 'TS008', 'DT02-ANH-01', 'Chưa cập nhật');

SET @m4_seed_actor = COALESCE((SELECT maNguoiDung FROM M4_PHAN_QUYEN WHERE vaiTro='admin' ORDER BY maNguoiDung LIMIT 1), 'SEED');
INSERT IGNORE INTO M4_DIEM_THI (maBaiThi,diem,daChot,trangThai,nguoiCapNhat) VALUES
('BT001', 8.5, 1, 'Đã chốt', @m4_seed_actor),
('BT002', 7.5, 1, 'Đã chốt', @m4_seed_actor),
('BT003', 8.0, 1, 'Đã chốt', @m4_seed_actor),
('BT004', 8.0, 1, 'Đã chốt', @m4_seed_actor),
('BT005', 7.75, 1, 'Đã chốt', @m4_seed_actor),
('BT006', 7.75, 1, 'Đã chốt', @m4_seed_actor),
('BT013', 8.5, 1, 'Đã chốt', @m4_seed_actor),
('BT014', 7.5, 1, 'Đã chốt', @m4_seed_actor),
('BT015', 8.0, 1, 'Đã chốt', @m4_seed_actor),
('BT016', 8.0, 1, 'Đã chốt', @m4_seed_actor),
('BT017', 7.75, 1, 'Đã chốt', @m4_seed_actor),
('BT018', 7.75, 1, 'Đã chốt', @m4_seed_actor);

INSERT IGNORE INTO M4_DIEM_PHUC_KHAO (maBaiThi,diemBanDau) VALUES
('BT001', 8.5),
('BT002', 7.5),
('BT003', 8.0),
('BT004', 8.0),
('BT005', 7.75),
('BT006', 7.75),
('BT013', 8.5),
('BT014', 7.5),
('BT015', 8.0),
('BT016', 8.0),
('BT017', 7.75),
('BT018', 7.75);

INSERT IGNORE INTO M4_KET_QUA (soBaoDanh,daCongBo,diemUuTien,truongTrungTuyen,nguyenVong,ketQua,trangThaiNhapHoc) VALUES
('TS001', 1, 0.5, 'THPT Nguyễn Trãi', 'NV1', 'Trúng tuyển', 'Đã xác nhận nhập học'),
('TS002', 1, 0, 'THPT Nguyễn Trãi', 'NV2', 'Trúng tuyển', NULL),
('TS003', 0, 0, NULL, NULL, NULL, NULL),
('TS004', 0, 0, NULL, NULL, NULL, NULL),
('TS005', 1, 0.5, 'THPT Nguyễn Du', 'NV1', 'Trúng tuyển', 'Đã xác nhận nhập học'),
('TS006', 1, 0, 'THPT Nguyễn Du', 'NV2', 'Trúng tuyển', NULL),
('TS007', 0, 0, NULL, NULL, NULL, NULL),
('TS008', 0, 0, NULL, NULL, NULL, NULL);

INSERT IGNORE INTO M4_DIEM_CONG_BO (soBaoDanh,maMon,diem) VALUES
('TS001', 'TOAN', 8.5),
('TS001', 'VAN', 7.5),
('TS001', 'ANH', 8.0),
('TS002', 'TOAN', 8.0),
('TS002', 'VAN', 7.75),
('TS002', 'ANH', 7.75),
('TS005', 'TOAN', 8.5),
('TS005', 'VAN', 7.5),
('TS005', 'ANH', 8.0),
('TS006', 'TOAN', 8.0),
('TS006', 'VAN', 7.75),
('TS006', 'ANH', 7.75);

COMMIT;

-- Kết quả kiểm tra: ts001 phải có daCongBo=1, 3 môn và tổng điểm 24.50.
SELECT n.tenDangNhap,t.soBaoDanh,t.maNguoiDung,k.daCongBo,COUNT(d.maMon) AS soMon,
       SUM(d.diem)+k.diemUuTien AS tongDiem
FROM M4_THI_SINH t LEFT JOIN tuyen_sinh_10.NGUOI_DUNG n ON n.maNguoiDung COLLATE utf8mb4_unicode_ci = t.maNguoiDung COLLATE utf8mb4_unicode_ci
JOIN M4_KET_QUA k ON k.soBaoDanh=t.soBaoDanh
LEFT JOIN M4_DIEM_CONG_BO d ON d.soBaoDanh=t.soBaoDanh
GROUP BY n.tenDangNhap,t.soBaoDanh,t.maNguoiDung,k.daCongBo,k.diemUuTien
ORDER BY t.soBaoDanh;
SELECT n.tenDangNhap,p.vaiTro FROM M4_PHAN_QUYEN p
JOIN tuyen_sinh_10.NGUOI_DUNG n ON n.maNguoiDung COLLATE utf8mb4_unicode_ci = p.maNguoiDung COLLATE utf8mb4_unicode_ci;
>>>>>>> origin/main
