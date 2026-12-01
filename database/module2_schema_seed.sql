-- ============================================================================
-- MODULE 2: TỔ CHỨC KỲ THI - BỔ SUNG SCHEMA & DỮ LIỆU MẪU
-- Chạy sau database/module5_schema_seed.sql trên CSDL tuyen_sinh_10.
-- Tương thích MySQL 8.0+ / MariaDB 10.4+ (XAMPP)
-- ============================================================================
USE tuyen_sinh_10;

SET NAMES utf8mb4;

-- 1. HỘI ĐỒNG RA ĐỀ THI
CREATE TABLE IF NOT EXISTS HOI_DONG_RA_DE_THI (
    maHoiDong VARCHAR(20) PRIMARY KEY,
    maKyThi VARCHAR(10) NULL,
    tenHoiDong VARCHAR(150) NOT NULL,
    maMon VARCHAR(10) NOT NULL,
    thoiGianThanhLap DATE NOT NULL,
    ghiChu VARCHAR(255) NULL,
    CONSTRAINT fk_hdrd_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi),
    CONSTRAINT fk_hdrd_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. PHÂN CÔNG CÁN BỘ RA ĐỀ
CREATE TABLE IF NOT EXISTS PHAN_CONG_RA_DE (
    maPhanCong VARCHAR(20) PRIMARY KEY,
    maHoiDong VARCHAR(20) NOT NULL,
    maNhanSu VARCHAR(20) NOT NULL,
    vaiTro VARCHAR(50) NOT NULL,
    CONSTRAINT uq_pcrd_hd_ns UNIQUE (maHoiDong, maNhanSu),
    CONSTRAINT fk_pcrd_hd FOREIGN KEY (maHoiDong) REFERENCES HOI_DONG_RA_DE_THI(maHoiDong),
    CONSTRAINT fk_pcrd_ns FOREIGN KEY (maNhanSu) REFERENCES NHAN_SU(maNhanSu)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. CA THI
CREATE TABLE IF NOT EXISTS CA_THI (
    maCaThi VARCHAR(20) PRIMARY KEY,
    maKyThi VARCHAR(10) NOT NULL,
    maMon VARCHAR(10) NULL,
    tenCa VARCHAR(100) NOT NULL,
    thoiGianBatDau DATETIME NOT NULL,
    thoiGianKetThuc DATETIME NOT NULL,
    CONSTRAINT chk_ct_thoigian CHECK (thoiGianKetThuc > thoiGianBatDau),
    CONSTRAINT fk_ct_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi),
    CONSTRAINT fk_ct_mon FOREIGN KEY (maMon) REFERENCES MON_THI(maMon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. PHÂN CÔNG NHÂN SỰ COI THI
CREATE TABLE IF NOT EXISTS PHAN_CONG_COI_THI (
    maPhanCong VARCHAR(20) PRIMARY KEY,
    maKyThi VARCHAR(10) NOT NULL,
    maDiaDiem VARCHAR(10) NOT NULL,
    maCaThi VARCHAR(20) NOT NULL,
    maPhong VARCHAR(10) NOT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
