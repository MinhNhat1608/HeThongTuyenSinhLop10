-- Đồng bộ bảng túi bài thi với các truy vấn phân tách dữ liệu theo kỳ thi.
-- Có thể chạy lại an toàn trên database tuyen_sinh_10.
USE tuyen_sinh_10;

-- Chỉ thêm cột khi database hiện tại chưa có.
SET @tbt_ddl = IF(
    (SELECT COUNT(*) FROM information_schema.COLUMNS
     WHERE TABLE_SCHEMA = DATABASE()
       AND TABLE_NAME = 'TUI_BAI_THI'
       AND COLUMN_NAME = 'maKyThi') = 0,
    'ALTER TABLE TUI_BAI_THI ADD COLUMN maKyThi VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL AFTER maTuiBaiThi',
    'SELECT 1'
);
PREPARE tbt_stmt FROM @tbt_ddl;
EXECUTE tbt_stmt;
DEALLOCATE PREPARE tbt_stmt;

-- Gán kỳ thi cho các túi đã có bài thi thuộc duy nhất một kỳ.
UPDATE TUI_BAI_THI t
JOIN (
    SELECT bt.maTuiBaiThi, MIN(hs.maKyThi) AS maKyThi
    FROM BAI_THI bt
    JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
    JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
    GROUP BY bt.maTuiBaiThi
    HAVING COUNT(DISTINCT hs.maKyThi) = 1
) AS ky ON ky.maTuiBaiThi = t.maTuiBaiThi
SET t.maKyThi = ky.maKyThi
WHERE t.maKyThi IS NULL;

-- Thêm index khi chưa có index mang tên chuẩn.
SET @tbt_ddl = IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = DATABASE()
       AND TABLE_NAME = 'TUI_BAI_THI'
       AND INDEX_NAME = 'idx_tbt_kythi') = 0,
    'ALTER TABLE TUI_BAI_THI ADD INDEX idx_tbt_kythi (maKyThi)',
    'SELECT 1'
);
PREPARE tbt_stmt FROM @tbt_ddl;
EXECUTE tbt_stmt;
DEALLOCATE PREPARE tbt_stmt;

-- Chỉ thêm khóa ngoại khi cột chưa được tham chiếu tới KY_THI.
SET @tbt_ddl = IF(
    (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE
     WHERE TABLE_SCHEMA = DATABASE()
       AND TABLE_NAME = 'TUI_BAI_THI'
       AND COLUMN_NAME = 'maKyThi'
       AND REFERENCED_TABLE_NAME = 'KY_THI'
       AND REFERENCED_COLUMN_NAME = 'maKyThi') = 0,
    'ALTER TABLE TUI_BAI_THI ADD CONSTRAINT fk_tbt_kt FOREIGN KEY (maKyThi) REFERENCES KY_THI(maKyThi)',
    'SELECT 1'
);
PREPARE tbt_stmt FROM @tbt_ddl;
EXECUTE tbt_stmt;
DEALLOCATE PREPARE tbt_stmt;
