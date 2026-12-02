-- SCRIPT LEGACY - KHONG DUNG CHO CAC BAN CAI DAT MOI.
-- Schema va phan xac thuc hien duoc quan ly tap trung trong module5_schema_seed.sql.
-- Huong dan chuyen database cu: database/README.md va standardize_existing_db.sql.
CREATE TABLE IF NOT EXISTS VAI_TRO (
    maVaiTro VARCHAR(20) PRIMARY KEY,
    tenVaiTro VARCHAR(100) NOT NULL UNIQUE,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS QUYEN (
    maQuyen VARCHAR(20) PRIMARY KEY,
    tenQuyen VARCHAR(100) NOT NULL UNIQUE,
    moTa VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS VAI_TRO_QUYEN (
    maVaiTro VARCHAR(20) NOT NULL,
    maQuyen VARCHAR(20) NOT NULL,
    PRIMARY KEY (maVaiTro, maQuyen),
    CONSTRAINT fk_auth_vtq_role FOREIGN KEY (maVaiTro) REFERENCES VAI_TRO(maVaiTro),
    CONSTRAINT fk_auth_vtq_permission FOREIGN KEY (maQuyen) REFERENCES QUYEN(maQuyen)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS NGUOI_DUNG_VAI_TRO (
    maNguoiDung VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
    maVaiTro VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    PRIMARY KEY (maNguoiDung, maVaiTro),
    CONSTRAINT fk_auth_user_role_user FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_auth_user_role_role FOREIGN KEY (maVaiTro) REFERENCES VAI_TRO(maVaiTro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS TRUONG_THCS (
    maTruongTHCS VARCHAR(20) PRIMARY KEY,
    tenTruong VARCHAR(150) NOT NULL,
    diaChi VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS NGUOI_DUNG_TRUONG_THPT (
    maNguoiDung VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci PRIMARY KEY,
    maTruongTHPT VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
    CONSTRAINT fk_auth_school_user FOREIGN KEY (maNguoiDung) REFERENCES NGUOI_DUNG(maNguoiDung),
    CONSTRAINT fk_auth_school_highschool FOREIGN KEY (maTruongTHPT) REFERENCES TRUONG_THPT(maTruongTHPT)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO VAI_TRO VALUES
('VT_SO', 'Cán bộ Sở GD&ĐT', 'Quản lý kỳ tuyển sinh cấp Sở'),
('VT_THPT', 'Cán bộ Trường THPT', 'Tiếp nhận danh sách và xác nhận nhập học'),
('VT_TS', 'Thí sinh', 'Đăng ký hồ sơ và tra cứu kết quả');

INSERT IGNORE INTO QUYEN VALUES
('Q_PD_KQTS', 'Phê duyệt kết quả tuyển sinh', 'Phê duyệt kết quả xét tuyển'),
('Q_TN_DSTT', 'Tiếp nhận danh sách trúng tuyển', 'Tiếp nhận danh sách của trường'),
('Q_XN_NH', 'Xác nhận nhập học', 'Xác nhận hồ sơ nhập học'),
('Q_BC_TK', 'Xuất báo cáo thống kê', 'Xem và xuất báo cáo');

INSERT IGNORE INTO VAI_TRO_QUYEN VALUES
('VT_SO', 'Q_PD_KQTS'), ('VT_SO', 'Q_BC_TK'),
('VT_THPT', 'Q_TN_DSTT'), ('VT_THPT', 'Q_XN_NH');

INSERT IGNORE INTO TRUONG_THCS VALUES
('THCS01', 'THCS Ngô Sĩ Liên', 'Quận Tân Bình, TP.HCM'),
('THCS02', 'THCS Lê Quý Đôn', 'Quận 3, TP.HCM');

INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro)
SELECT maNguoiDung, 'VT_SO' FROM NGUOI_DUNG WHERE tenDangNhap IN ('canbo_so', 'canboso');
INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro)
SELECT maNguoiDung, 'VT_THPT' FROM NGUOI_DUNG WHERE tenDangNhap IN ('canbo_thpt', 'thpt_nguyenthuonghien', 'thpt_giadinh');
INSERT IGNORE INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro)
SELECT maNguoiDung, 'VT_TS' FROM NGUOI_DUNG WHERE tenDangNhap REGEXP '^ts[0-9]+';

INSERT IGNORE INTO NGUOI_DUNG_TRUONG_THPT (maNguoiDung, maTruongTHPT)
SELECT nd.maNguoiDung, CASE WHEN nd.tenDangNhap = 'thpt_giadinh' THEN 'THPT02' ELSE 'THPT01' END
FROM NGUOI_DUNG nd JOIN NGUOI_DUNG_VAI_TRO r ON r.maNguoiDung = nd.maNguoiDung AND r.maVaiTro = 'VT_THPT';

-- Chỉ thay mật khẩu mẫu chưa sử dụng; mật khẩu người dùng đã tự đổi được giữ nguyên.
UPDATE NGUOI_DUNG
SET matKhauHash = '$2y$12$HS8YPPE7wwyorQ1Lt78boesacS06wsiPaku5jN7igpt23mhM71kMC'
WHERE matKhauHash LIKE '$2y$%dummyhash';
