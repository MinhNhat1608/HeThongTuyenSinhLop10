-- MODULE 4 - DUNG CHUNG tuyen_sinh_10 - CHI KIEM THU LOCALHOST. Import module5_schema_seed.sql TRUOC.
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
