-- Du lieu phuc vu kiem thu end-to-end Module 5 cho KT2027.
-- Chay tren CSDL test tuyen_sinh_10 sau khi da import database/tuyen_sinh_10.sql.
-- Bo seed nay tao du lieu dau vao da xac nhan/chot de co the test quy trinh xet tuyen;
-- khong dung bo seed nay neu muon kiem thu nhap diem/nguyen vong tung buoc.
USE tuyen_sinh_10;
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;

-- Ke hoach va chi tieu 2027 da duoc tao san; chuyen ke hoach sang trang thai ban hanh.
UPDATE KE_HOACH_TUYEN_SINH
SET trangThai = 'Đã ban hành'
WHERE maKeHoach = 'KH2027';

-- Chi mot quy tac duoc ap dung tai mot thoi diem; chon quy tac nam 2027 cho bo test nay.
UPDATE QUY_TAC_XET_TUYEN
SET trangThaiApDung = 'Không áp dụng'
WHERE maQuyTac <> 'QT2027' AND trangThaiApDung = 'Đang áp dụng';

INSERT INTO QUY_TAC_XET_TUYEN (maQuyTac, tenQuyTac, noiDungQuyTac, trangThaiApDung)
VALUES (
    'QT2027',
    'Quy tắc xét tuyển lớp 10 năm 2027',
    '{"congThuc":"Toan*heSoToan + Van*heSoVan + Anh*heSoAnh + MonChuyen*heSoMonChuyen + UuTien","heSoToan":1,"heSoVan":1,"heSoAnh":1,"heSoMonChuyen":2,"diemUuTienToiDa":2,"diemLiet":0,"xetTheoThuTuNV":true}',
    'Đang áp dụng'
)
ON DUPLICATE KEY UPDATE
    tenQuyTac = VALUES(tenQuyTac),
    noiDungQuyTac = VALUES(noiDungQuyTac),
    trangThaiApDung = VALUES(trangThaiApDung);

-- Ba nguyen vong da xac nhan cho moi thi sinh, deu co chi tieu HE_THUONG nam 2027.
INSERT IGNORE INTO NGUYEN_VONG
(maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan, thoiGianCapNhat)
SELECT CONCAT('NV27_', LPAD(hs.so, 2, '0'), '_1'), CONCAT('HS', LPAD(hs.so, 2, '0')),
       'THPT01', 'HE_THUONG', 1, 'Đã xác nhận', NOW(), NOW()
FROM (SELECT 7 AS so UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12
      UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16 UNION ALL SELECT 17 UNION ALL SELECT 18) hs;

INSERT IGNORE INTO NGUYEN_VONG
(maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan, thoiGianCapNhat)
SELECT CONCAT('NV27_', LPAD(hs.so, 2, '0'), '_2'), CONCAT('HS', LPAD(hs.so, 2, '0')),
       'THPT02', 'HE_THUONG', 2, 'Đã xác nhận', NOW(), NOW()
FROM (SELECT 7 AS so UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12
      UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16 UNION ALL SELECT 17 UNION ALL SELECT 18) hs;

INSERT IGNORE INTO NGUYEN_VONG
(maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan, thoiGianCapNhat)
SELECT CONCAT('NV27_', LPAD(hs.so, 2, '0'), '_3'), CONCAT('HS', LPAD(hs.so, 2, '0')),
       'THPT03', 'HE_THUONG', 3, 'Đã xác nhận', NOW(), NOW()
FROM (SELECT 7 AS so UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12
      UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16 UNION ALL SELECT 17 UNION ALL SELECT 18) hs;

-- Tao phan bo phong neu CSDL moi chua chay nghiep vu Module 2.
-- INSERT IGNORE cung giu nguyen ma phong/SBD da phan bo truoc do.
INSERT IGNORE INTO PHAN_BO_THI_SINH (maPhanBo, maHoSo, maPhong, soBaoDanh, trangThai)
SELECT CONCAT('PB27_', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 2, '0')),
       hs.maHoSo, 'P001', CONCAT('270', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 3, '0')), 'Đã phân bổ'
FROM HO_SO_DU_THI hs
WHERE hs.maKyThi = 'KT2027';

-- Tao bai thi cho ba mon da xep lich; moi ho so KT2027 da co phan bo phong thi.
INSERT IGNORE INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai)
SELECT CONCAT('BT27T', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 2, '0')),
       pb.maPhanBo, 'MON_TOAN', 'TUI_TOAN',
       CONCAT('P27T', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 4, '0')), 'Đã chấm xong'
FROM HO_SO_DU_THI hs JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
WHERE hs.maKyThi = 'KT2027';

INSERT IGNORE INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai)
SELECT CONCAT('BT27V', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 2, '0')),
       pb.maPhanBo, 'MON_VAN', 'TUI_VAN',
       CONCAT('P27V', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 4, '0')), 'Đã chấm xong'
FROM HO_SO_DU_THI hs JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
WHERE hs.maKyThi = 'KT2027';

INSERT IGNORE INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai)
SELECT CONCAT('BT27A', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 2, '0')),
       pb.maPhanBo, 'MON_ANH', 'TUI_ANH',
       CONCAT('P27A', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 4, '0')), 'Đã chấm xong'
FROM HO_SO_DU_THI hs JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
WHERE hs.maKyThi = 'KT2027';

-- Diem mau da chot, su dung tai khoan hoi dong thi ND_M4HT01.
INSERT IGNORE INTO DIEM_THI
(maDiemThi, maBaiThi, diem, trangThai, nguoiCapNhat, thoiGianCapNhat, thoiGianChot)
SELECT CONCAT('DT27T', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 2, '0')),
       bt.maBaiThi, 6 + MOD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED) * 7, 40) / 10,
       'Đã chốt', 'ND_M4HT01', NOW(), NOW()
FROM HO_SO_DU_THI hs
JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo AND bt.maMon = 'MON_TOAN'
WHERE hs.maKyThi = 'KT2027';

INSERT IGNORE INTO DIEM_THI
(maDiemThi, maBaiThi, diem, trangThai, nguoiCapNhat, thoiGianCapNhat, thoiGianChot)
SELECT CONCAT('DT27V', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 2, '0')),
       bt.maBaiThi, 6 + MOD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED) * 5, 40) / 10,
       'Đã chốt', 'ND_M4HT01', NOW(), NOW()
FROM HO_SO_DU_THI hs
JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo AND bt.maMon = 'MON_VAN'
WHERE hs.maKyThi = 'KT2027';

INSERT IGNORE INTO DIEM_THI
(maDiemThi, maBaiThi, diem, trangThai, nguoiCapNhat, thoiGianCapNhat, thoiGianChot)
SELECT CONCAT('DT27A', LPAD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED), 2, '0')),
       bt.maBaiThi, 6 + MOD(CAST(SUBSTRING(hs.maHoSo, 3) AS UNSIGNED) * 3, 40) / 10,
       'Đã chốt', 'ND_M4HT01', NOW(), NOW()
FROM HO_SO_DU_THI hs
JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo AND bt.maMon = 'MON_ANH'
WHERE hs.maKyThi = 'KT2027';
