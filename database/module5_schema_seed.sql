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
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS QUYEN (
    maQuyen VARCHAR(20) PRIMARY KEY,
    tenQuyen VARCHAR(100) NOT NULL UNIQUE,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS VAI_TRO_QUYEN (
    maVaiTro VARCHAR(20) NOT NULL,
    maQuyen VARCHAR(20) NOT NULL,
    PRIMARY KEY (maVaiTro, maQuyen),
    CONSTRAINT fk_vtq_vaitro FOREIGN KEY (maVaiTro) REFERENCES VAI_TRO(maVaiTro),
    CONSTRAINT fk_vtq_quyen FOREIGN KEY (maQuyen) REFERENCES QUYEN(maQuyen)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS NGUOI_DUNG (
    maNguoiDung VARCHAR(20) PRIMARY KEY,
    tenDangNhap VARCHAR(100) NOT NULL UNIQUE,
    matKhauHash VARCHAR(255) NOT NULL,
    hoTen VARCHAR(100) NOT NULL,
    trangThaiTaiKhoan VARCHAR(30) NOT NULL DEFAULT 'Hoạt động',
    soLanDangNhapSai INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_nd_solansai CHECK (soLanDangNhapSai >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS NGUOI_DUNG_VAI_TRO (
    maNguoiDung VARCHAR(20) NOT NULL,
    maVaiTro VARCHAR(20) NOT NULL,
    PRIMARY KEY (maNguoiDung, maVaiTro),
    CONSTRAINT fk_ndvt_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_ndvt_vt FOREIGN KEY (maVaiTro) REFERENCES VAI_TRO(maVaiTro)
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

-- Gán cán bộ tuyển sinh vào trường THPT phụ trách để giới hạn dữ liệu theo đơn vị.
CREATE TABLE IF NOT EXISTS NGUOI_DUNG_TRUONG_THPT (
    maNguoiDung VARCHAR(20) PRIMARY KEY,
    maTruongTHPT VARCHAR(20) NOT NULL,
    CONSTRAINT fk_ndtt_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_ndtt_thpt FOREIGN KEY (maTruongTHPT) REFERENCES TRUONG_THPT(maTruongTHPT)
) ENGINE=InnoDB;

-- 1.17: KỲ THI
CREATE TABLE IF NOT EXISTS KY_THI (
    maKyThi VARCHAR(20) PRIMARY KEY,
    tenKyThi VARCHAR(150) NOT NULL,
    ngayBatDau DATE NOT NULL,
    ngayKetThuc DATE NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT chk_kt_ngay CHECK (ngayKetThuc >= ngayBatDau)
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS KET_QUA_HOC_TAP (
    maKetQuaHocTap VARCHAR(20) PRIMARY KEY,
    maThiSinh VARCHAR(20) NOT NULL,
    namHoc VARCHAR(9) NOT NULL,
    diemHocTap DECIMAL(5,2) NULL,
    xepLoai VARCHAR(30) NULL,
    CONSTRAINT fk_kqht_ts FOREIGN KEY (maThiSinh) REFERENCES THI_SINH(maThiSinh)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS DOI_TUONG_UU_TIEN (
    maDoiTuong VARCHAR(20) PRIMARY KEY,
    tenDoiTuong VARCHAR(150) NOT NULL,
    mucUuTien DECIMAL(4,2) NOT NULL DEFAULT 0,
    CONSTRAINT chk_dtut_muc CHECK (mucUuTien >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS THI_SINH_UU_TIEN (
    maThiSinh VARCHAR(20) NOT NULL,
    maDoiTuong VARCHAR(20) NOT NULL,
    PRIMARY KEY (maThiSinh, maDoiTuong),
    CONSTRAINT fk_tsut_ts FOREIGN KEY (maThiSinh) REFERENCES THI_SINH(maThiSinh),
    CONSTRAINT fk_tsut_dt FOREIGN KEY (maDoiTuong) REFERENCES DOI_TUONG_UU_TIEN(maDoiTuong)
) ENGINE=InnoDB;

-- 1.13 - 1.16: HỆ XÉT TUYỂN, KẾ HOẠCH, CHỈ TIÊU, NGUYỆN VỌNG
CREATE TABLE IF NOT EXISTS HE_XET_TUYEN (
    maHeXetTuyen VARCHAR(20) PRIMARY KEY,
    tenHeXetTuyen VARCHAR(100) NOT NULL,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS KE_HOACH_TUYEN_SINH (
    maKeHoach VARCHAR(20) PRIMARY KEY,
    namTuyenSinh INT NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Dự kiến'
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS PHONG_THI (
    maPhong VARCHAR(20) PRIMARY KEY,
    maDiaDiem VARCHAR(20) NOT NULL,
    tenPhong VARCHAR(50) NOT NULL,
    sucChua INT NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT chk_pt_succhua CHECK (sucChua BETWEEN 1 AND 24),
    CONSTRAINT fk_pt_ddt FOREIGN KEY (maDiaDiem) REFERENCES DIA_DIEM_THI(maDiaDiem)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS MON_THI (
    maMon VARCHAR(20) PRIMARY KEY,
    tenMon VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS PHAN_BO_THI_SINH (
    maPhanBo VARCHAR(20) PRIMARY KEY,
    maHoSo VARCHAR(20) NOT NULL UNIQUE,
    maPhong VARCHAR(20) NOT NULL,
    soBaoDanh VARCHAR(20) NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT fk_pbts_hs FOREIGN KEY (maHoSo) REFERENCES HO_SO_DU_THI(maHoSo),
    CONSTRAINT fk_pbts_pt FOREIGN KEY (maPhong) REFERENCES PHONG_THI(maPhong)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS TUI_BAI_THI (
    maTuiBaiThi VARCHAR(20) PRIMARY KEY,
    maMon VARCHAR(20) NOT NULL,
    maPhong VARCHAR(20) NOT NULL,
    maBi VARCHAR(30) NOT NULL,
    trangThai VARCHAR(30) NOT NULL,
    CONSTRAINT fk_tbt_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon),
    CONSTRAINT fk_tbt_pt FOREIGN KEY (maPhong) REFERENCES PHONG_THI(maPhong)
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

-- 1.32 - 1.40: MODULE 5 - XÉT TUYỂN, TRÚNG TUYỂN, NHẬP HỌC, NHẬT KÝ & BÁO CÁO
CREATE TABLE IF NOT EXISTS QUY_TAC_XET_TUYEN (
    maQuyTac VARCHAR(20) PRIMARY KEY,
    tenQuyTac VARCHAR(150) NOT NULL,
    noiDungQuyTac TEXT NOT NULL,
    trangThaiApDung VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS CHI_TIET_DS_TRUNG_TUYEN (
    maDanhSach VARCHAR(20) NOT NULL,
    maKetQua VARCHAR(20) NOT NULL,
    PRIMARY KEY (maDanhSach, maKetQua),
    CONSTRAINT fk_ctds_ds FOREIGN KEY (maDanhSach) REFERENCES DANH_SACH_TRUNG_TUYEN(maDanhSach),
    CONSTRAINT fk_ctds_kq FOREIGN KEY (maKetQua) REFERENCES KET_QUA_XET_TUYEN(maKetQua)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS HO_SO_NHAP_HOC (
    maHoSoNhapHoc VARCHAR(20) PRIMARY KEY,
    maKetQua VARCHAR(20) NOT NULL UNIQUE,
    tinhTrangHoSo VARCHAR(30) NOT NULL,
    ngayNop DATE NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_hsnh_kq FOREIGN KEY (maKetQua) REFERENCES KET_QUA_XET_TUYEN(maKetQua)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS XAC_NHAN_NHAP_HOC (
    maXacNhan VARCHAR(20) PRIMARY KEY,
    maHoSoNhapHoc VARCHAR(20) NOT NULL UNIQUE,
    trangThaiNhapHoc VARCHAR(30) NOT NULL,
    maCanBo VARCHAR(20) NOT NULL,
    thoiGianXacNhan DATETIME NOT NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_xnnh_hsnh FOREIGN KEY (maHoSoNhapHoc) REFERENCES HO_SO_NHAP_HOC(maHoSoNhapHoc),
    CONSTRAINT fk_xnnh_nd FOREIGN KEY (maCanBo) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS NHAT_KY_HE_THONG (
    maNhatKy BIGINT AUTO_INCREMENT PRIMARY KEY,
    maNguoiDung VARCHAR(20) NULL,
    thoiGian DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    thaoTac VARCHAR(100) NOT NULL,
    noiDung TEXT NULL,
    doiTuongTacDong VARCHAR(100) NULL,
    maBanGhi VARCHAR(50) NULL,
    CONSTRAINT fk_nk_nd FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS BAO_CAO_THONG_KE (
    maBaoCao VARCHAR(20) PRIMARY KEY,
    loaiBaoCao VARCHAR(100) NOT NULL,
    tieuChiLoc TEXT NULL,
    thoiGianTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    maNguoiTao VARCHAR(20) NOT NULL,
    tenTep VARCHAR(255) NULL,
    duongDanTep VARCHAR(500) NULL,
    CONSTRAINT fk_bctk_nd FOREIGN KEY (maNguoiTao) REFERENCES NGUOI_DUNG(maNguoiDung)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS TEP_DANH_SACH (
    maTep VARCHAR(20) PRIMARY KEY,
    maDanhSach VARCHAR(20) NOT NULL,
    tenTep VARCHAR(255) NOT NULL,
    dinhDangTep VARCHAR(20) NOT NULL,
    duongDanTep VARCHAR(500) NOT NULL,
    thoiGianTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tds_ds FOREIGN KEY (maDanhSach) REFERENCES DANH_SACH_TRUNG_TUYEN(maDanhSach)
) ENGINE=InnoDB;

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
