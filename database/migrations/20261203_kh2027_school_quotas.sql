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
