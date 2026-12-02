-- ============================================================================
-- MODULE 3: CÔNG TÁC CHẤM THI - BỔ SUNG SCHEMA & DỮ LIỆU MẪU
-- Chạy sau database/module5_schema_seed.sql trên CSDL tuyen_sinh_10.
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
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS PHAN_CONG_CHAM_THI (
    maPhanCong INT AUTO_INCREMENT PRIMARY KEY,
    maTuiBaiThi VARCHAR(20) NOT NULL UNIQUE,
    maCBCT1 VARCHAR(20) NOT NULL,
    maCBCT2 VARCHAR(20) NOT NULL,
    trangThai VARCHAR(30) NOT NULL DEFAULT 'Đã phân công',
    quyenNhapDiem TINYINT NOT NULL DEFAULT 1,
    nguoiThucHien VARCHAR(20) NOT NULL,
    thoiGianPhanCong DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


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

