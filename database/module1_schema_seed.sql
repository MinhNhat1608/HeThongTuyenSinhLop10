-- ============================================================================
-- MODULE 1: HỒ SƠ & NGUYỆN VỌNG - BỔ SUNG SCHEMA & DỮ LIỆU MẪU
-- Chạy sau database/module5_schema_seed.sql (tương thích MySQL 8.0+ / MariaDB 10.4+)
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
) ENGINE=InnoDB;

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
