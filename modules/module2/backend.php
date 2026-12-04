<?php
// modules/module2/backend.php
// Tầng Control & Entity - Module 2: Tổ chức kỳ thi

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$configPath = __DIR__ . '/../../includes/config.php';
if (file_exists($configPath)) {
    require_once $configPath;
}
require_once __DIR__ . '/excel_helper.php';

function getModule2PDO(): PDO
{
    return getDatabaseConnection();
}

function generateModule2Id(string $prefix, int $maxLen = 10): string
{
    $suffixLen = max(2, $maxLen - strlen($prefix));
    $rand = strtoupper(substr(bin2hex(random_bytes(8)), 0, $suffixLen));
    return $prefix . $rand;
}

function logModule2Audit(PDO $db, string $maNguoiDung, string $thaoTac, string $noiDung, string $doiTuong, string $maBanGhi): void
{
    try {
        $stmt = $db->prepare(
            'INSERT INTO NHAT_KY_HE_THONG (maNguoiDung, thaoTac, noiDung, doiTuongTacDong, maBanGhi) VALUES (?, ?, ?, ?, ?)'
        );
        $stmt->execute([$maNguoiDung, $thaoTac, $noiDung, $doiTuong, $maBanGhi]);
    } catch (Throwable $e) {
        // Không làm gián đoạn nghiệp vụ chính nếu bảng nhật ký chưa tồn tại trên môi trường cũ
    }
}

function isModule2ConnectionError(Throwable $e): bool
{
    if (!($e instanceof PDOException)) {
        return false;
    }
    $msg = $e->getMessage();
    return stripos($msg, 'gone away') !== false
        || stripos($msg, 'Connection') !== false
        || stripos($msg, 'refused') !== false
        || stripos($msg, 'Access denied') !== false
        || stripos($msg, 'Lost connection') !== false;
}

/**
 * ============================================================================
 * CONTROL 1: XL_DiaDiemThi (Use Case: Quản lý danh sách địa điểm thi)
 * ============================================================================
 */
class XL_DiaDiemThi
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layDanhSachDiaDiemThi(string $tuKhoa = '', string $maKyThi = ''): array
    {
        if ($maKyThi === '') {
            return [];
        }
        $sql = "
            SELECT dd.*,
                   COUNT(DISTINCT pt.maPhong) AS soPhongThucTe,
                   COALESCE(SUM(pt.sucChua), 0) AS tongSucChuaPhong,
                   (
                       SELECT COUNT(*) FROM PHAN_BO_THI_SINH pb
                       JOIN PHONG_THI p2 ON p2.maPhong = pb.maPhong
                       JOIN HO_SO_DU_THI hs2 ON hs2.maHoSo = pb.maHoSo
                       WHERE p2.maDiaDiem = dd.maDiaDiem
                         AND (? = '' OR hs2.maKyThi = ?)
                   ) AS soThiSinhPhanBo,
                   (
                       SELECT COUNT(*) FROM PHAN_CONG_COI_THI pc
                       WHERE pc.maDiaDiem = dd.maDiaDiem
                         AND (? = '' OR pc.maKyThi = ?)
                   ) AS soPhanCongCoiThi,
                   (
                       SELECT COUNT(*) FROM TUI_BAI_THI tb
                       JOIN PHONG_THI p3 ON p3.maPhong = tb.maPhong
                       WHERE p3.maDiaDiem = dd.maDiaDiem
                         AND (? = '' OR tb.maKyThi = ?)
                   ) AS soTuiBaiThi
            FROM DIA_DIEM_THI dd
            LEFT JOIN PHONG_THI pt ON pt.maDiaDiem = dd.maDiaDiem
            WHERE 1=1
        ";
        $params = [$maKyThi, $maKyThi, $maKyThi, $maKyThi, $maKyThi, $maKyThi];
        if ($maKyThi !== '') {
            $sql .= " AND EXISTS (
                SELECT 1 FROM DIA_DIEM_KY_THI dkt
                WHERE dkt.maDiaDiem = dd.maDiaDiem AND dkt.maKyThi = ?
            )";
            $params[] = $maKyThi;
        }
        if ($tuKhoa !== '') {
            $sql .= ' AND (dd.maDiaDiem LIKE ? OR dd.tenDiaDiem LIKE ? OR dd.diaChi LIKE ?)';
            $like = '%' . $tuKhoa . '%';
            array_push($params, $like, $like, $like);
        }
        $sql .= ' GROUP BY dd.maDiaDiem ORDER BY dd.maDiaDiem ASC';
        $stmt = $this->db->prepare($sql);
        $stmt->execute($params);
        $rows = $stmt->fetchAll();
        foreach ($rows as &$r) {
            $r['dangSuDung'] = ((int)$r['soThiSinhPhanBo'] > 0)
                || ((int)$r['soPhanCongCoiThi'] > 0)
                || ((int)$r['soTuiBaiThi'] > 0);
        }
        return $rows;
    }

    public function layThongTinDiaDiem(string $maDiaDiem): ?array
    {
        $stmt = $this->db->prepare('SELECT * FROM DIA_DIEM_THI WHERE maDiaDiem = ? LIMIT 1');
        $stmt->execute([$maDiaDiem]);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public function layDanhSachPhongTheoDiaDiem(string $maDiaDiem): array
    {
        $stmt = $this->db->prepare('SELECT * FROM PHONG_THI WHERE maDiaDiem = ? ORDER BY maPhong ASC');
        $stmt->execute([$maDiaDiem]);
        return $stmt->fetchAll();
    }

    public function docFileDiaDiem(array $file): array
    {
        $rawRows = m2_read_spreadsheet_upload($file);
        $headers = array_shift($rawRows);

        $colMap = [];
        foreach ($headers as $idx => $h) {
            $norm = m2_normalize_header($h);
            if (in_array($norm, ['madiadiem', 'madd', 'ma'], true)) {
                $colMap['maDiaDiem'] = $idx;
            } elseif (in_array($norm, ['tendiadiem', 'tendd', 'ten'], true)) {
                $colMap['tenDiaDiem'] = $idx;
            } elseif (in_array($norm, ['diachi'], true)) {
                $colMap['diaChi'] = $idx;
            } elseif (in_array($norm, ['sophongthi', 'sophong'], true)) {
                $colMap['soPhongThi'] = $idx;
            } elseif (in_array($norm, ['succhua'], true)) {
                $colMap['sucChua'] = $idx;
            } elseif (in_array($norm, ['ghichu'], true)) {
                $colMap['ghiChu'] = $idx;
            }
        }

        if (!isset($colMap['maDiaDiem'], $colMap['tenDiaDiem'], $colMap['diaChi'], $colMap['soPhongThi'], $colMap['sucChua'])) {
            throw new RuntimeException('Cấu trúc cột file Excel chưa đúng. Cần đủ các cột: Mã địa điểm, Tên địa điểm, Địa chỉ, Số phòng thi, Sức chứa, Ghi chú.');
        }

        $existingCodes = $this->db->query('SELECT maDiaDiem FROM DIA_DIEM_THI')->fetchAll(PDO::FETCH_COLUMN);
        $seen = [];
        $parsed = [];

        foreach ($rawRows as $lineOffset => $r) {
            $item = [
                'dong'       => $lineOffset + 2,
                'maDiaDiem'  => strtoupper(trim((string)($r[$colMap['maDiaDiem']] ?? ''))),
                'tenDiaDiem' => trim((string)($r[$colMap['tenDiaDiem']] ?? '')),
                'diaChi'     => trim((string)($r[$colMap['diaChi']] ?? '')),
                'soPhongThi' => trim((string)($r[$colMap['soPhongThi']] ?? '')),
                'sucChua'    => trim((string)($r[$colMap['sucChua']] ?? '')),
                'ghiChu'     => isset($colMap['ghiChu']) ? trim((string)($r[$colMap['ghiChu']] ?? '')) : '',
            ];
            $errors = $this->kiemTraThongTinDiaDiem($item, false, $seen, $existingCodes);
            $item['hopLe'] = empty($errors);
            $item['loi'] = implode('; ', $errors);
            if ($item['maDiaDiem'] !== '') {
                $seen[] = $item['maDiaDiem'];
            }
            $parsed[] = $item;
        }

        return $parsed;
    }

    public function kiemTraThongTinDiaDiem(array $item, bool $isUpdate = false, array $seenCodes = [], ?array $existingCodes = null): array
    {
        $errors = [];
        $ma = trim((string)($item['maDiaDiem'] ?? ''));
        $ten = trim((string)($item['tenDiaDiem'] ?? ''));
        $diaChi = trim((string)($item['diaChi'] ?? ''));
        $soPhongRaw = (string)($item['soPhongThi'] ?? '');
        $sucChuaRaw = (string)($item['sucChua'] ?? '');
        $ghiChu = trim((string)($item['ghiChu'] ?? ''));

        if ($ma === '' || mb_strlen($ma) > 10 || !preg_match('/^[A-Za-z0-9_-]+$/', $ma)) {
            $errors[] = 'Mã địa điểm không hợp lệ (1–10 ký tự chữ, số, _ hoặc -)';
        } elseif (!$isUpdate) {
            if (in_array($ma, $seenCodes, true)) {
                $errors[] = 'Trùng mã địa điểm trong file';
            }
            if ($existingCodes === null) {
                $stmt = $this->db->prepare('SELECT COUNT(*) FROM DIA_DIEM_THI WHERE maDiaDiem = ?');
                $stmt->execute([$ma]);
                if ((int)$stmt->fetchColumn() > 0) {
                    $errors[] = 'Mã địa điểm đã tồn tại trong hệ thống';
                }
            } elseif (in_array($ma, $existingCodes, true)) {
                $errors[] = 'Mã địa điểm đã tồn tại trong hệ thống';
            }
        }

        if ($ten === '' || mb_strlen($ten) > 150) {
            $errors[] = 'Tên địa điểm thi không hợp lệ (tối đa 150 ký tự)';
        }
        if ($diaChi === '' || mb_strlen($diaChi) > 255) {
            $errors[] = 'Địa chỉ không hợp lệ (tối đa 255 ký tự)';
        }
        if (!preg_match('/^\d+$/', $soPhongRaw) || (int)$soPhongRaw < 0 || (int)$soPhongRaw > 200) {
            $errors[] = 'Số phòng thi phải là số nguyên từ 0 đến 200';
        }
        if (!preg_match('/^\d+$/', $sucChuaRaw) || (int)$sucChuaRaw < 0) {
            $errors[] = 'Sức chứa phải là số nguyên >= 0';
        }
        if (mb_strlen($ghiChu) > 255) {
            $errors[] = 'Ghi chú tối đa 255 ký tự';
        }

        return $errors;
    }

    public function themDiaDiemTuDanhSach(array $rows, string $maNguoiDung, string $maKyThi): int
    {
        if ($maKyThi === '') {
            throw new RuntimeException('Vui lòng chọn kỳ thi trước khi thêm địa điểm.');
        }
        if (empty($rows)) {
            throw new RuntimeException('Thông tin địa điểm thi không hợp lệ: danh sách trống.');
        }

        $existingCodes = $this->db->query('SELECT maDiaDiem FROM DIA_DIEM_THI')->fetchAll(PDO::FETCH_COLUMN);
        $seen = [];
        $allErrors = [];
        foreach ($rows as $idx => $row) {
            $errs = $this->kiemTraThongTinDiaDiem($row, false, $seen, $existingCodes);
            if (!empty($errs)) {
                $allErrors[] = 'Dòng ' . ($row['dong'] ?? ($idx + 1)) . ' (' . ($row['maDiaDiem'] ?: '?') . '): ' . implode(', ', $errs);
            }
            $seen[] = strtoupper(trim((string)($row['maDiaDiem'] ?? '')));
        }
        if (!empty($allErrors)) {
            throw new RuntimeException('Thông tin địa điểm thi không hợp lệ. ' . implode(' | ', $allErrors));
        }

        $existingRoomIds = $this->db->query('SELECT maPhong FROM PHONG_THI')->fetchAll(PDO::FETCH_COLUMN);
        $roomNumSeq = 1;
        foreach ($existingRoomIds as $rid) {
            if (preg_match('/^P(\d+)$/i', $rid, $m)) {
                $roomNumSeq = max($roomNumSeq, (int)$m[1] + 1);
            }
        }

        $this->db->beginTransaction();
        try {
            $stmtExam = $this->db->prepare('SELECT COUNT(*) FROM KY_THI WHERE maKyThi = ?');
            $stmtExam->execute([$maKyThi]);
            if ((int)$stmtExam->fetchColumn() !== 1) {
                throw new RuntimeException('Kỳ thi được chọn không tồn tại.');
            }
            $stmtDD = $this->db->prepare(
                'INSERT INTO DIA_DIEM_THI (maDiaDiem, tenDiaDiem, diaChi, soPhongThi, sucChua, ghiChu) VALUES (?, ?, ?, ?, ?, ?)'
            );
            $stmtPT = $this->db->prepare(
                'INSERT INTO PHONG_THI (maPhong, maDiaDiem, tenPhong, sucChua, trangThai) VALUES (?, ?, ?, ?, ?)'
            );
            $stmtScope = $this->db->prepare('INSERT INTO DIA_DIEM_KY_THI (maDiaDiem, maKyThi) VALUES (?, ?)');

            $count = 0;
            foreach ($rows as $row) {
                $maDD = strtoupper(trim((string)$row['maDiaDiem']));
                $soPhong = (int)$row['soPhongThi'];
                $sucChua = (int)$row['sucChua'];
                $ghiChu = trim((string)($row['ghiChu'] ?? '')) ?: null;

                $stmtDD->execute([
                    $maDD,
                    trim((string)$row['tenDiaDiem']),
                    trim((string)$row['diaChi']),
                    $soPhong,
                    $sucChua,
                    $ghiChu,
                ]);
                $stmtScope->execute([$maDD, $maKyThi]);

                // Khởi tạo phòng thi mặc định theo quy định tối đa 24 thí sinh/phòng để phục vụ phân bổ ngay
                if ($soPhong > 0 && $sucChua > 0) {
                    $perRoom = max(1, min(24, (int)ceil($sucChua / $soPhong)));
                    for ($i = 1; $i <= $soPhong; $i++) {
                        $maPhong = sprintf('P%03d', $roomNumSeq++);
                        while (in_array($maPhong, $existingRoomIds, true) || strlen($maPhong) > 10) {
                            $maPhong = generateModule2Id('PT', 10);
                        }
                        $existingRoomIds[] = $maPhong;
                        $tenPhong = sprintf('Phòng %02d', $i);
                        $stmtPT->execute([$maPhong, $maDD, $tenPhong, $perRoom, 'Sẵn sàng']);
                    }
                }

                logModule2Audit(
                    $this->db,
                    $maNguoiDung,
                    'THEM_DIA_DIEM_THI',
                    "Thêm địa điểm thi {$maDD} ({$soPhong} phòng, sức chứa {$sucChua})",
                    'DIA_DIEM_THI',
                    $maDD
                );
                $count++;
            }

            $this->db->commit();
            return $count;
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function capNhatDiaDiem(string $maDiaDiem, array $data, string $maNguoiDung): void
    {
        $existing = $this->layThongTinDiaDiem($maDiaDiem);
        if (!$existing) {
            throw new RuntimeException('Không tìm thấy địa điểm thi cần cập nhật.');
        }

        $data['maDiaDiem'] = $maDiaDiem;
        $errors = $this->kiemTraThongTinDiaDiem($data, true);
        if (!empty($errors)) {
            throw new RuntimeException('Thông tin địa điểm thi không hợp lệ: ' . implode('; ', $errors));
        }

        $this->db->beginTransaction();
        try {
            $stmt = $this->db->prepare(
                'UPDATE DIA_DIEM_THI SET tenDiaDiem = ?, diaChi = ?, soPhongThi = ?, sucChua = ?, ghiChu = ? WHERE maDiaDiem = ?'
            );
            $stmt->execute([
                trim((string)$data['tenDiaDiem']),
                trim((string)$data['diaChi']),
                (int)$data['soPhongThi'],
                (int)$data['sucChua'],
                trim((string)($data['ghiChu'] ?? '')) ?: null,
                $maDiaDiem,
            ]);

            logModule2Audit(
                $this->db,
                $maNguoiDung,
                'CAP_NHAT_DIA_DIEM_THI',
                "Cập nhật địa điểm thi {$maDiaDiem}",
                'DIA_DIEM_THI',
                $maDiaDiem
            );
            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function kiemTraDieuKienXoa(string $maDiaDiem): bool
    {
        $stmt = $this->db->prepare("
            SELECT
                (SELECT COUNT(*) FROM PHAN_BO_THI_SINH pb JOIN PHONG_THI pt ON pt.maPhong = pb.maPhong WHERE pt.maDiaDiem = ?)
                + (SELECT COUNT(*) FROM PHAN_CONG_COI_THI pc WHERE pc.maDiaDiem = ?)
                + (SELECT COUNT(*) FROM TUI_BAI_THI tb JOIN PHONG_THI pt2 ON pt2.maPhong = tb.maPhong WHERE pt2.maDiaDiem = ?)
                + (SELECT COUNT(*) FROM PHONG_THI pt3 WHERE pt3.maDiaDiem = ? AND pt3.trangThai <> 'Sẵn sàng')
            AS total_used
        ");
        $stmt->execute([$maDiaDiem, $maDiaDiem, $maDiaDiem, $maDiaDiem]);
        return (int)$stmt->fetchColumn() === 0;
    }

    public function xoaDiaDiem(string $maDiaDiem, string $maNguoiDung): void
    {
        if (!$this->layThongTinDiaDiem($maDiaDiem)) {
            throw new RuntimeException('Không tìm thấy địa điểm thi cần xóa.');
        }
        if (!$this->kiemTraDieuKienXoa($maDiaDiem)) {
            throw new RuntimeException('Không thể xóa địa điểm thi đang được sử dụng.');
        }

        $this->db->beginTransaction();
        try {
            $delRooms = $this->db->prepare('DELETE FROM PHONG_THI WHERE maDiaDiem = ?');
            $delRooms->execute([$maDiaDiem]);

            $delSite = $this->db->prepare('DELETE FROM DIA_DIEM_THI WHERE maDiaDiem = ?');
            $delSite->execute([$maDiaDiem]);

            logModule2Audit(
                $this->db,
                $maNguoiDung,
                'XOA_DIA_DIEM_THI',
                "Xóa địa điểm thi {$maDiaDiem}",
                'DIA_DIEM_THI',
                $maDiaDiem
            );
            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }
}

/**
 * ============================================================================
 * CONTROL 2: XL_HoiDongRaDe (Use Case: Quản lý Hội đồng Ra đề thi)
 * ============================================================================
 */
class XL_HoiDongRaDe
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layDanhSachHoiDong(string $maKyThi = ''): array
    {
        $sql = "
            SELECT hd.*, m.tenMon, kt.tenKyThi,
                   COUNT(pc.maPhanCong) AS soCanBoPhanCong
            FROM HOI_DONG_RA_DE_THI hd
            JOIN MON_THI m ON m.maMon = hd.maMon
            LEFT JOIN KY_THI kt ON kt.maKyThi = hd.maKyThi
            LEFT JOIN PHAN_CONG_RA_DE pc ON pc.maHoiDong = hd.maHoiDong
            WHERE 1=1
        ";
        $params = [];
        if ($maKyThi !== '') {
            $sql .= ' AND hd.maKyThi = ?';
            $params[] = $maKyThi;
        }
        $sql .= ' GROUP BY hd.maHoiDong ORDER BY hd.maHoiDong ASC';
        $stmt = $this->db->prepare($sql);
        $stmt->execute($params);
        $rows = $stmt->fetchAll();
        foreach ($rows as &$r) {
            $r['dangSuDung'] = (int)$r['soCanBoPhanCong'] > 0;
        }
        return $rows;
    }

    public function layThongTinHoiDong(string $maHoiDong): ?array
    {
        $stmt = $this->db->prepare(
            'SELECT hd.*, m.tenMon FROM HOI_DONG_RA_DE_THI hd JOIN MON_THI m ON m.maMon = hd.maMon WHERE hd.maHoiDong = ? LIMIT 1'
        );
        $stmt->execute([$maHoiDong]);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public function layDanhSachMonThi(): array
    {
        return $this->db->query('SELECT maMon, tenMon FROM MON_THI ORDER BY maMon ASC')->fetchAll();
    }

    public function layDanhSachNhanSuRaDe(string $maKyThi): array
    {
        $stmt = $this->db->prepare(
            "SELECT ns.* FROM NHAN_SU ns
             JOIN NHAN_SU_KY_THI nkt ON nkt.maNhanSu = ns.maNhanSu AND nkt.maKyThi = ?
             WHERE ns.loaiNhanSu IN ('Cán bộ ra đề', 'Cả hai')
               AND nkt.trangThai = 'Đang hoạt động'
             ORDER BY ns.hoTen ASC"
        );
        $stmt->execute([$maKyThi]);
        return $stmt->fetchAll();
    }

    public function layPhanCongTheoHoiDong(string $maHoiDong): array
    {
        $stmt = $this->db->prepare("
            SELECT pc.maPhanCong, pc.maHoiDong, pc.maKyThi, pc.maNhanSu, pc.vaiTro,
                   ns.hoTen, ns.chuyenMon, ns.soDienThoai, ns.email
            FROM PHAN_CONG_RA_DE pc
            JOIN HOI_DONG_RA_DE_THI hd ON hd.maHoiDong = pc.maHoiDong
            JOIN NHAN_SU ns ON ns.maNhanSu = pc.maNhanSu
            JOIN NHAN_SU_KY_THI nkt ON nkt.maNhanSu = ns.maNhanSu AND nkt.maKyThi = pc.maKyThi
            WHERE pc.maKyThi = hd.maKyThi
              AND pc.maHoiDong = ?
            ORDER BY CASE pc.vaiTro
                WHEN 'Chủ tịch hội đồng' THEN 1
                WHEN 'Phó chủ tịch' THEN 2
                WHEN 'Thư ký' THEN 3
                ELSE 4 END, ns.hoTen ASC
        ");
        $stmt->execute([$maHoiDong]);
        return $stmt->fetchAll();
    }

    private function resolveMonThi(string $rawSubject, array $monThiList): ?array
    {
        $needle = m2_normalize_header($rawSubject);
        if ($needle === '') {
            return null;
        }
        foreach ($monThiList as $m) {
            if (m2_normalize_header($m['maMon']) === $needle || m2_normalize_header($m['tenMon']) === $needle) {
                return $m;
            }
        }
        return null;
    }

    public function docFileHoiDong(array $file): array
    {
        $rawRows = m2_read_spreadsheet_upload($file);
        $headers = array_shift($rawRows);

        $colMap = [];
        foreach ($headers as $idx => $h) {
            $norm = m2_normalize_header($h);
            if (in_array($norm, ['mahoidong', 'mahd', 'ma'], true)) {
                $colMap['maHoiDong'] = $idx;
            } elseif (in_array($norm, ['tenhoidong', 'tenhd', 'ten'], true)) {
                $colMap['tenHoiDong'] = $idx;
            } elseif (in_array($norm, ['monthi', 'mamon', 'tenmon'], true)) {
                $colMap['monThi'] = $idx;
            } elseif (in_array($norm, ['thoigianthanhlap', 'ngaythanhlap', 'thoigian'], true)) {
                $colMap['thoiGianThanhLap'] = $idx;
            } elseif (in_array($norm, ['ghichu'], true)) {
                $colMap['ghiChu'] = $idx;
            } elseif (in_array($norm, ['makythi', 'makt', 'kythi'], true)) {
                $colMap['maKyThi'] = $idx;
            }
        }

        if (!isset($colMap['maHoiDong'], $colMap['tenHoiDong'], $colMap['monThi'], $colMap['thoiGianThanhLap'])) {
            throw new RuntimeException('Cấu trúc cột file Excel chưa đúng. Cần đủ các cột: Mã Hội đồng, Tên Hội đồng, Môn thi, Thời gian thành lập, Ghi chú.');
        }

        $monThiList = $this->layDanhSachMonThi();
        $existingCodes = $this->db->query('SELECT maHoiDong FROM HOI_DONG_RA_DE_THI')->fetchAll(PDO::FETCH_COLUMN);
        $seen = [];
        $parsed = [];

        foreach ($rawRows as $lineOffset => $r) {
            $monRaw = trim((string)($r[$colMap['monThi']] ?? ''));
            $monMatched = $this->resolveMonThi($monRaw, $monThiList);
            $ngayRaw = trim((string)($r[$colMap['thoiGianThanhLap']] ?? ''));
            $ngayNorm = m2_normalize_import_date($ngayRaw);

            $item = [
                'dong'             => $lineOffset + 2,
                'maHoiDong'        => strtoupper(trim((string)($r[$colMap['maHoiDong']] ?? ''))),
                'tenHoiDong'       => trim((string)($r[$colMap['tenHoiDong']] ?? '')),
                'monThiHienThi'    => $monMatched ? $monMatched['tenMon'] : $monRaw,
                'maMon'            => $monMatched ? $monMatched['maMon'] : '',
                'thoiGianThanhLap' => $ngayNorm ?? $ngayRaw,
                'ghiChu'           => isset($colMap['ghiChu']) ? trim((string)($r[$colMap['ghiChu']] ?? '')) : '',
                'maKyThi'          => isset($colMap['maKyThi']) ? strtoupper(trim((string)($r[$colMap['maKyThi']] ?? ''))) : '',
            ];
            $errors = $this->kiemTraThongTinHoiDong($item, false, $seen, $existingCodes, $monThiList);
            $item['hopLe'] = empty($errors);
            $item['loi'] = implode('; ', $errors);
            if ($item['maHoiDong'] !== '') {
                $seen[] = $item['maHoiDong'];
            }
            $parsed[] = $item;
        }

        return $parsed;
    }

    public function kiemTraThongTinHoiDong(array $item, bool $isUpdate = false, array $seenCodes = [], ?array $existingCodes = null, ?array $monThiList = null): array
    {
        $errors = [];
        $ma = trim((string)($item['maHoiDong'] ?? ''));
        $ten = trim((string)($item['tenHoiDong'] ?? ''));
        $maMon = trim((string)($item['maMon'] ?? ''));
        $ngay = m2_normalize_import_date((string)($item['thoiGianThanhLap'] ?? ''));
        $ghiChu = trim((string)($item['ghiChu'] ?? ''));

        if ($ma === '' || mb_strlen($ma) > 20 || !preg_match('/^[A-Za-z0-9_-]+$/', $ma)) {
            $errors[] = 'Mã Hội đồng không hợp lệ (1–20 ký tự chữ, số, _ hoặc -)';
        } elseif (!$isUpdate) {
            if (in_array($ma, $seenCodes, true)) {
                $errors[] = 'Trùng mã Hội đồng trong file';
            }
            if ($existingCodes === null) {
                $stmt = $this->db->prepare('SELECT COUNT(*) FROM HOI_DONG_RA_DE_THI WHERE maHoiDong = ?');
                $stmt->execute([$ma]);
                if ((int)$stmt->fetchColumn() > 0) {
                    $errors[] = 'Mã Hội đồng đã tồn tại';
                }
            } elseif (in_array($ma, $existingCodes, true)) {
                $errors[] = 'Mã Hội đồng đã tồn tại';
            }
        }

        if ($ten === '' || mb_strlen($ten) > 150) {
            $errors[] = 'Tên Hội đồng không hợp lệ (tối đa 150 ký tự)';
        }

        $monThiList ??= $this->layDanhSachMonThi();
        $validMonIds = array_column($monThiList, 'maMon');
        if ($maMon === '' || !in_array($maMon, $validMonIds, true)) {
            $errors[] = 'Môn thi không tồn tại trong hệ thống';
        }

        if ($ngay === null) {
            $errors[] = 'Thời gian thành lập không hợp lệ (dùng YYYY-MM-DD hoặc DD/MM/YYYY)';
        }

        if (mb_strlen($ghiChu) > 255) {
            $errors[] = 'Ghi chú tối đa 255 ký tự';
        }

        return $errors;
    }

    public function themHoiDongTuDanhSach(array $rows, ?string $maKyThiDefault, string $maNguoiDung): int
    {
        if (!$maKyThiDefault) {
            throw new RuntimeException('Vui lòng chọn kỳ thi trước khi nhập Hội đồng ra đề.');
        }
        if (empty($rows)) {
            throw new RuntimeException('Thông tin Hội đồng không hợp lệ: danh sách trống.');
        }

        $monThiList = $this->layDanhSachMonThi();
        $existingCodes = $this->db->query('SELECT maHoiDong FROM HOI_DONG_RA_DE_THI')->fetchAll(PDO::FETCH_COLUMN);
        $validExams = $this->db->query('SELECT maKyThi FROM KY_THI')->fetchAll(PDO::FETCH_COLUMN);

        $seen = [];
        $allErrors = [];
        foreach ($rows as $idx => $row) {
            $errs = $this->kiemTraThongTinHoiDong($row, false, $seen, $existingCodes, $monThiList);
            $kt = trim((string)($row['maKyThi'] ?? '')) ?: ($maKyThiDefault ?: '');
            if ($kt === '') {
                $errs[] = 'Mỗi Hội đồng phải thuộc một kỳ thi';
            }
            if ($kt !== '' && !in_array($kt, $validExams, true)) {
                $errs[] = "Kỳ thi {$kt} không tồn tại";
            }
            if (!empty($errs)) {
                $allErrors[] = 'Dòng ' . ($row['dong'] ?? ($idx + 1)) . ' (' . ($row['maHoiDong'] ?: '?') . '): ' . implode(', ', $errs);
            }
            $seen[] = strtoupper(trim((string)($row['maHoiDong'] ?? '')));
        }
        if (!empty($allErrors)) {
            throw new RuntimeException('Thông tin Hội đồng không hợp lệ. ' . implode(' | ', $allErrors));
        }

        $this->db->beginTransaction();
        try {
            $stmt = $this->db->prepare(
                'INSERT INTO HOI_DONG_RA_DE_THI (maHoiDong, maKyThi, tenHoiDong, maMon, thoiGianThanhLap, ghiChu) VALUES (?, ?, ?, ?, ?, ?)'
            );
            $count = 0;
            foreach ($rows as $row) {
                $maHD = strtoupper(trim((string)$row['maHoiDong']));
                $kt = trim((string)($row['maKyThi'] ?? '')) ?: $maKyThiDefault;
                $ngay = m2_normalize_import_date((string)$row['thoiGianThanhLap']);
                $ghiChu = trim((string)($row['ghiChu'] ?? '')) ?: null;

                $stmt->execute([
                    $maHD,
                    $kt,
                    trim((string)$row['tenHoiDong']),
                    $row['maMon'],
                    $ngay,
                    $ghiChu,
                ]);

                logModule2Audit(
                    $this->db,
                    $maNguoiDung,
                    'THEM_HOI_DONG_RA_DE',
                    "Thêm Hội đồng ra đề thi {$maHD}",
                    'HOI_DONG_RA_DE_THI',
                    $maHD
                );
                $count++;
            }
            $this->db->commit();
            return $count;
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function capNhatHoiDong(string $maHoiDong, array $data, string $maNguoiDung): void
    {
        if (!$this->layThongTinHoiDong($maHoiDong)) {
            throw new RuntimeException('Không tìm thấy Hội đồng Ra đề thi cần cập nhật.');
        }

        $data['maHoiDong'] = $maHoiDong;
        $errors = $this->kiemTraThongTinHoiDong($data, true);
        if (!empty($errors)) {
            throw new RuntimeException('Thông tin cập nhật không hợp lệ: ' . implode('; ', $errors));
        }

        $ngay = m2_normalize_import_date((string)$data['thoiGianThanhLap']);
        $maKyThi = trim((string)($data['maKyThi'] ?? ''));
        if ($maKyThi === '') {
            throw new RuntimeException('Hội đồng ra đề phải thuộc một kỳ thi.');
        }

        $this->db->beginTransaction();
        try {
            $stmt = $this->db->prepare(
                'UPDATE HOI_DONG_RA_DE_THI SET maKyThi = ?, tenHoiDong = ?, maMon = ?, thoiGianThanhLap = ?, ghiChu = ? WHERE maHoiDong = ?'
            );
            $stmt->execute([
                $maKyThi,
                trim((string)$data['tenHoiDong']),
                $data['maMon'],
                $ngay,
                trim((string)($data['ghiChu'] ?? '')) ?: null,
                $maHoiDong,
            ]);

            logModule2Audit(
                $this->db,
                $maNguoiDung,
                'CAP_NHAT_HOI_DONG_RA_DE',
                "Cập nhật Hội đồng ra đề thi {$maHoiDong}",
                'HOI_DONG_RA_DE_THI',
                $maHoiDong
            );
            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function kiemTraDieuKienXoa(string $maHoiDong): bool
    {
        $stmt = $this->db->prepare('SELECT COUNT(*) FROM PHAN_CONG_RA_DE WHERE maHoiDong = ?');
        $stmt->execute([$maHoiDong]);
        return (int)$stmt->fetchColumn() === 0;
    }

    public function xoaHoiDong(string $maHoiDong, string $maNguoiDung): void
    {
        if (!$this->layThongTinHoiDong($maHoiDong)) {
            throw new RuntimeException('Không tìm thấy Hội đồng Ra đề thi cần xóa.');
        }
        if (!$this->kiemTraDieuKienXoa($maHoiDong)) {
            throw new RuntimeException('Không thể xóa Hội đồng Ra đề thi đang được sử dụng.');
        }

        $this->db->beginTransaction();
        try {
            $stmt = $this->db->prepare('DELETE FROM HOI_DONG_RA_DE_THI WHERE maHoiDong = ?');
            $stmt->execute([$maHoiDong]);

            logModule2Audit(
                $this->db,
                $maNguoiDung,
                'XOA_HOI_DONG_RA_DE',
                "Xóa Hội đồng ra đề thi {$maHoiDong}",
                'HOI_DONG_RA_DE_THI',
                $maHoiDong
            );
            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function phanCongCanBoRaDe(string $maHoiDong, string $maNhanSu, string $vaiTro, string $maNguoiDung, string $maKyThi): void
    {
        $hoiDong = $this->layThongTinHoiDong($maHoiDong);
        if (!$hoiDong || ($hoiDong['maKyThi'] ?? '') !== $maKyThi) {
            throw new RuntimeException('Hội đồng Ra đề thi không tồn tại.');
        }
        $allowedRoles = ['Chủ tịch hội đồng', 'Phó chủ tịch', 'Cán bộ ra đề', 'Thư ký'];
        if (!in_array($vaiTro, $allowedRoles, true)) {
            throw new RuntimeException('Vai trò phân công không hợp lệ.');
        }

        $stmtNS = $this->db->prepare("SELECT ns.* FROM NHAN_SU ns
            JOIN NHAN_SU_KY_THI nkt ON nkt.maNhanSu = ns.maNhanSu AND nkt.maKyThi = ?
            WHERE ns.maNhanSu = ? AND ns.loaiNhanSu IN ('Cán bộ ra đề', 'Cả hai')
              AND nkt.trangThai = 'Đang hoạt động' LIMIT 1");
        $stmtNS->execute([$maKyThi, $maNhanSu]);
        if (!$stmtNS->fetch()) {
            throw new RuntimeException('Cán bộ ra đề không tồn tại hoặc không thuộc nhóm cán bộ ra đề.');
        }

        $stmtCheck = $this->db->prepare('SELECT COUNT(*) FROM PHAN_CONG_RA_DE WHERE maHoiDong = ? AND maNhanSu = ?');
        $stmtCheck->execute([$maHoiDong, $maNhanSu]);
        if ((int)$stmtCheck->fetchColumn() > 0) {
            throw new RuntimeException('Cán bộ này đã được phân công vào Hội đồng Ra đề thi này.');
        }

        $maPC = generateModule2Id('PCRD', 12);
        $this->db->beginTransaction();
        try {
            $stmt = $this->db->prepare('INSERT INTO PHAN_CONG_RA_DE (maPhanCong, maHoiDong, maKyThi, maNhanSu, vaiTro) VALUES (?, ?, ?, ?, ?)');
            $stmt->execute([$maPC, $maHoiDong, $maKyThi, $maNhanSu, $vaiTro]);

            logModule2Audit(
                $this->db,
                $maNguoiDung,
                'PHAN_CONG_RA_DE',
                "Phân công {$maNhanSu} ({$vaiTro}) vào hội đồng {$maHoiDong}",
                'PHAN_CONG_RA_DE',
                $maPC
            );
            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function goPhanCongCanBoRaDe(string $maPhanCong, string $maNguoiDung): void
    {
        $this->db->beginTransaction();
        try {
            $stmt = $this->db->prepare('DELETE FROM PHAN_CONG_RA_DE WHERE maPhanCong = ?');
            $stmt->execute([$maPhanCong]);
            if ($stmt->rowCount() === 0) {
                throw new RuntimeException('Không tìm thấy phân công cán bộ ra đề cần gỡ.');
            }
            logModule2Audit(
                $this->db,
                $maNguoiDung,
                'GO_PHAN_CONG_RA_DE',
                "Gỡ phân công cán bộ ra đề {$maPhanCong}",
                'PHAN_CONG_RA_DE',
                $maPhanCong
            );
            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }
}

/**
 * ============================================================================
 * CONTROL 3: XL_PhanCongNhanSu (Use Case: Phân công nhân sự coi thi)
 * ============================================================================
 */
class XL_PhanCongNhanSu
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layDanhSachKyThiVaDiaDiem(string $maKyThi): array
    {
        $kyThi = $this->db->query(
            "SELECT * FROM KY_THI ORDER BY CASE WHEN trangThai = 'Đang chuẩn bị' THEN 0 WHEN trangThai IN ('Đang diễn ra','Đang xét tuyển') THEN 1 ELSE 2 END, ngayBatDau DESC, maKyThi DESC"
        )->fetchAll();
        $stmt = $this->db->prepare('SELECT dd.* FROM DIA_DIEM_THI dd
            JOIN DIA_DIEM_KY_THI dkt ON dkt.maDiaDiem = dd.maDiaDiem
            WHERE dkt.maKyThi = ? ORDER BY dd.maDiaDiem ASC');
        $stmt->execute([$maKyThi]);
        $diaDiem = $stmt->fetchAll();
        return ['kyThi' => $kyThi, 'diaDiem' => $diaDiem];
    }

    public function layDanhSachCaThi(string $maKyThi): array
    {
        $stmt = $this->db->prepare(
            'SELECT ca.*, m.tenMon FROM CA_THI ca LEFT JOIN MON_THI m ON m.maMon = ca.maMon WHERE ca.maKyThi = ? ORDER BY ca.thoiGianBatDau ASC, ca.maCaThi ASC'
        );
        $stmt->execute([$maKyThi]);
        return $stmt->fetchAll();
    }

    public function layPhongThiVaGiamThi(string $maKyThi, string $maDiaDiem, string $maCaThi): array
    {
        $stmtPhong = $this->db->prepare("
            SELECT pt.*,
                   MAX(CASE WHEN pc.vaiTro = 'Giám thị 1' THEN pc.maNhanSu END) AS gt1Ma,
                   MAX(CASE WHEN pc.vaiTro = 'Giám thị 1' THEN ns.hoTen END) AS gt1Ten,
                   MAX(CASE WHEN pc.vaiTro = 'Giám thị 2' THEN pc.maNhanSu END) AS gt2Ma,
                   MAX(CASE WHEN pc.vaiTro = 'Giám thị 2' THEN ns.hoTen END) AS gt2Ten
            FROM PHONG_THI pt
            LEFT JOIN PHAN_CONG_COI_THI pc
                   ON pc.maPhong = pt.maPhong AND pc.maCaThi = ? AND pc.maKyThi = ?
            LEFT JOIN NHAN_SU ns ON ns.maNhanSu = pc.maNhanSu
            JOIN DIA_DIEM_KY_THI dkt ON dkt.maDiaDiem = pt.maDiaDiem AND dkt.maKyThi = ?
            WHERE pt.maDiaDiem = ?
            GROUP BY pt.maPhong
            ORDER BY pt.maPhong ASC
        ");
        $stmtPhong->execute([$maCaThi, $maKyThi, $maKyThi, $maDiaDiem]);
        $allRooms = $stmtPhong->fetchAll();

        $phongChuaPhanCong = array_values(array_filter(
            $allRooms,
            static fn($r) => empty($r['gt1Ma']) || empty($r['gt2Ma'])
        ));

        $stmtGT = $this->db->prepare("
            SELECT ns.*
            FROM NHAN_SU ns
            JOIN NHAN_SU_KY_THI nkt ON nkt.maNhanSu = ns.maNhanSu AND nkt.maKyThi = ?
            WHERE ns.loaiNhanSu IN ('Giám thị', 'Cả hai')
              AND nkt.trangThai = 'Đang hoạt động'
              AND NOT EXISTS (
                  SELECT 1 FROM PHAN_CONG_COI_THI pc
                  WHERE pc.maKyThi = ? AND pc.maCaThi = ? AND pc.maNhanSu = ns.maNhanSu
              )
            ORDER BY ns.hoTen ASC
        ");
        $stmtGT->execute([$maKyThi, $maKyThi, $maCaThi]);
        $giamThiChuaPhanCong = $stmtGT->fetchAll();

        return [
            'tatCaPhong'           => $allRooms,
            'phongCanPhanCong'     => $phongChuaPhanCong,
            'giamThiChuaPhanCong'  => $giamThiChuaPhanCong,
        ];
    }

    /**
     * Kiểm tra hợp lệ (Alt 6.1, Alt 6.2) và ghi nhận danh sách phân công tạm thời để xác nhận
     */
    public function kiemTraVaGhiNhanTamThoi(string $maKyThi, string $maDiaDiem, string $maCaThi, array $selections): array
    {
        $stmtDD = $this->db->prepare('SELECT dd.tenDiaDiem FROM DIA_DIEM_THI dd
            JOIN DIA_DIEM_KY_THI dkt ON dkt.maDiaDiem = dd.maDiaDiem AND dkt.maKyThi = ?
            WHERE dd.maDiaDiem = ? LIMIT 1');
        $stmtDD->execute([$maKyThi, $maDiaDiem]);
        $tenDiaDiem = $stmtDD->fetchColumn();
        if (!$tenDiaDiem) {
            throw new RuntimeException('Địa điểm thi không tồn tại.');
        }

        $stmtCA = $this->db->prepare('SELECT tenCa FROM CA_THI WHERE maCaThi = ? AND maKyThi = ? LIMIT 1');
        $stmtCA->execute([$maCaThi, $maKyThi]);
        $tenCa = $stmtCA->fetchColumn();
        if (!$tenCa) {
            throw new RuntimeException('Ca thi không thuộc kỳ thi đã chọn.');
        }

        $data = $this->layPhongThiVaGiamThi($maKyThi, $maDiaDiem, $maCaThi);
        if (empty($data['phongCanPhanCong'])) {
            throw new RuntimeException('Không có phòng thi cần phân công.');
        }

        $roomMap = [];
        foreach ($data['phongCanPhanCong'] as $r) {
            $roomMap[$r['maPhong']] = $r['tenPhong'];
        }

        $stmtStaff = $this->db->prepare("SELECT ns.maNhanSu, ns.hoTen FROM NHAN_SU ns
            JOIN NHAN_SU_KY_THI nkt ON nkt.maNhanSu = ns.maNhanSu AND nkt.maKyThi = ?
            WHERE ns.loaiNhanSu IN ('Giám thị', 'Cả hai') AND nkt.trangThai = 'Đang hoạt động'");
        $stmtStaff->execute([$maKyThi]);
        $allStaff = $stmtStaff->fetchAll();
        $staffMap = [];
        foreach ($allStaff as $s) {
            $staffMap[$s['maNhanSu']] = $s['hoTen'];
        }

        $stmtAssigned = $this->db->prepare('SELECT maNhanSu FROM PHAN_CONG_COI_THI WHERE maKyThi = ? AND maCaThi = ?');
        $stmtAssigned->execute([$maKyThi, $maCaThi]);
        $alreadyAssignedInSession = $stmtAssigned->fetchAll(PDO::FETCH_COLUMN);

        $chosenInBatch = [];
        $preview = [];

        foreach ($selections as $maPhong => $pair) {
            if (!isset($roomMap[$maPhong])) {
                continue;
            }
            $gt1 = trim((string)($pair['gt1'] ?? ''));
            $gt2 = trim((string)($pair['gt2'] ?? ''));
            if ($gt1 === '' && $gt2 === '') {
                continue;
            }
            if ($gt1 === '' || $gt2 === '') {
                throw new RuntimeException("Vui lòng chọn đủ Giám thị 1 và Giám thị 2 cho {$roomMap[$maPhong]}.");
            }
            if (!isset($staffMap[$gt1], $staffMap[$gt2])) {
                throw new RuntimeException("Nhân sự giám thị được chọn không hợp lệ.");
            }
            if ($gt1 === $gt2) {
                throw new RuntimeException('Giám thị 1 và Giám thị 2 phải là hai nhân sự khác nhau.');
            }
            if (in_array($gt1, $alreadyAssignedInSession, true) || in_array($gt2, $alreadyAssignedInSession, true)
                || in_array($gt1, $chosenInBatch, true) || in_array($gt2, $chosenInBatch, true)) {
                throw new RuntimeException('Giám thị đã được phân công trong ca thi này.');
            }

            $chosenInBatch[] = $gt1;
            $chosenInBatch[] = $gt2;

            $preview[] = [
                'maKyThi'    => $maKyThi,
                'maDiaDiem'  => $maDiaDiem,
                'tenDiaDiem' => $tenDiaDiem,
                'maCaThi'    => $maCaThi,
                'tenCa'      => $tenCa,
                'maPhong'    => $maPhong,
                'tenPhong'   => $roomMap[$maPhong],
                'maGiamThi1' => $gt1,
                'tenGiamThi1'=> $staffMap[$gt1],
                'maGiamThi2' => $gt2,
                'tenGiamThi2'=> $staffMap[$gt2],
            ];
        }

        if (empty($preview)) {
            throw new RuntimeException('Vui lòng chọn Giám thị 1 và Giám thị 2 cho ít nhất một phòng thi trước khi xem kết quả phân công.');
        }

        return $preview;
    }

    public function xacNhanPhanCong(array $previewRows, string $maNguoiDung): int
    {
        if (empty($previewRows)) {
            throw new RuntimeException('Không có dữ liệu phân công để xác nhận.');
        }

        $this->db->beginTransaction();
        try {
            $stmtCheckRoom = $this->db->prepare('SELECT COUNT(*) FROM PHAN_CONG_COI_THI WHERE maCaThi = ? AND maPhong = ?');
            $stmtCheckStaff = $this->db->prepare('SELECT COUNT(*) FROM PHAN_CONG_COI_THI WHERE maCaThi = ? AND maNhanSu = ?');
            $stmtIns = $this->db->prepare(
                'INSERT INTO PHAN_CONG_COI_THI (maPhanCong, maKyThi, maDiaDiem, maCaThi, maPhong, maNhanSu, vaiTro, trangThai) VALUES (?, ?, ?, ?, ?, ?, ?, ?)'
            );
            $stmtUpdNS = $this->db->prepare("UPDATE NHAN_SU SET trangThai = 'Đã phân công' WHERE maNhanSu = ?");

            $savedRooms = 0;
            foreach ($previewRows as $row) {
                $maCa = $row['maCaThi'];
                $maPhong = $row['maPhong'];
                $gt1 = $row['maGiamThi1'];
                $gt2 = $row['maGiamThi2'];

                if ($gt1 === $gt2) {
                    throw new RuntimeException('Giám thị 1 và Giám thị 2 phải là hai nhân sự khác nhau.');
                }

                $stmtCheckRoom->execute([$maCa, $maPhong]);
                if ((int)$stmtCheckRoom->fetchColumn() > 0) {
                    throw new RuntimeException("Phòng {$row['tenPhong']} đã có phân công trong ca thi này.");
                }

                foreach ([$gt1, $gt2] as $gt) {
                    $stmtCheckStaff->execute([$maCa, $gt]);
                    if ((int)$stmtCheckStaff->fetchColumn() > 0) {
                        throw new RuntimeException('Giám thị đã được phân công trong ca thi này.');
                    }
                }

                $pc1 = generateModule2Id('PC', 12);
                $pc2 = generateModule2Id('PC', 12);
                $stmtIns->execute([$pc1, $row['maKyThi'], $row['maDiaDiem'], $maCa, $maPhong, $gt1, 'Giám thị 1', 'Đã phân công']);
                $stmtIns->execute([$pc2, $row['maKyThi'], $row['maDiaDiem'], $maCa, $maPhong, $gt2, 'Giám thị 2', 'Đã phân công']);

                $stmtUpdNS->execute([$gt1]);
                $stmtUpdNS->execute([$gt2]);

                logModule2Audit(
                    $this->db,
                    $maNguoiDung,
                    'PHAN_CONG_COI_THI',
                    "Phân công GT1 {$gt1} và GT2 {$gt2} cho phòng {$maPhong} ca {$maCa}",
                    'PHAN_CONG_COI_THI',
                    $maPhong
                );
                $savedRooms++;
            }

            $this->db->commit();
            return $savedRooms;
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function layDanhSachDaPhanCong(string $maKyThi = '', string $maDiaDiem = '', string $maCaThi = ''): array
    {
        $sql = "
            SELECT pc.maKyThi, pc.maDiaDiem, dd.tenDiaDiem, pc.maCaThi, ca.tenCa,
                   pc.maPhong, pt.tenPhong,
                   MAX(CASE WHEN pc.vaiTro = 'Giám thị 1' THEN pc.maNhanSu END) AS maGT1,
                   MAX(CASE WHEN pc.vaiTro = 'Giám thị 1' THEN ns.hoTen END) AS tenGT1,
                   MAX(CASE WHEN pc.vaiTro = 'Giám thị 2' THEN pc.maNhanSu END) AS maGT2,
                   MAX(CASE WHEN pc.vaiTro = 'Giám thị 2' THEN ns.hoTen END) AS tenGT2
            FROM PHAN_CONG_COI_THI pc
            JOIN DIA_DIEM_THI dd ON dd.maDiaDiem = pc.maDiaDiem
            JOIN DIA_DIEM_KY_THI dkt ON dkt.maDiaDiem = dd.maDiaDiem AND dkt.maKyThi = pc.maKyThi
            JOIN CA_THI ca ON ca.maCaThi = pc.maCaThi
            JOIN PHONG_THI pt ON pt.maPhong = pc.maPhong
            JOIN NHAN_SU ns ON ns.maNhanSu = pc.maNhanSu
            JOIN NHAN_SU_KY_THI nkt ON nkt.maNhanSu = ns.maNhanSu AND nkt.maKyThi = pc.maKyThi
            WHERE 1=1
        ";
        $params = [];
        if ($maKyThi !== '') {
            $sql .= ' AND pc.maKyThi = ?';
            $params[] = $maKyThi;
        }
        if ($maDiaDiem !== '') {
            $sql .= ' AND pc.maDiaDiem = ?';
            $params[] = $maDiaDiem;
        }
        if ($maCaThi !== '') {
            $sql .= ' AND pc.maCaThi = ?';
            $params[] = $maCaThi;
        }
        $sql .= ' GROUP BY pc.maKyThi, pc.maDiaDiem, dd.tenDiaDiem, pc.maCaThi, ca.tenCa, pc.maPhong, pt.tenPhong ORDER BY ca.thoiGianBatDau ASC, dd.maDiaDiem ASC, pt.maPhong ASC';
        $stmt = $this->db->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll();
    }

    public function huyPhanCongPhong(string $maCaThi, string $maPhong, string $maNguoiDung): void
    {
        $this->db->beginTransaction();
        try {
            $stmtFind = $this->db->prepare('SELECT maNhanSu FROM PHAN_CONG_COI_THI WHERE maCaThi = ? AND maPhong = ?');
            $stmtFind->execute([$maCaThi, $maPhong]);
            $staffIds = $stmtFind->fetchAll(PDO::FETCH_COLUMN);

            if (empty($staffIds)) {
                throw new RuntimeException('Không tìm thấy phân công cần hủy.');
            }

            $stmtDel = $this->db->prepare('DELETE FROM PHAN_CONG_COI_THI WHERE maCaThi = ? AND maPhong = ?');
            $stmtDel->execute([$maCaThi, $maPhong]);

            $stmtCount = $this->db->prepare('SELECT COUNT(*) FROM PHAN_CONG_COI_THI WHERE maNhanSu = ?');
            $stmtReset = $this->db->prepare("UPDATE NHAN_SU SET trangThai = 'Chưa phân công' WHERE maNhanSu = ? AND loaiNhanSu IN ('Giám thị', 'Cả hai')");
            foreach ($staffIds as $sid) {
                $stmtCount->execute([$sid]);
                if ((int)$stmtCount->fetchColumn() === 0) {
                    $stmtReset->execute([$sid]);
                }
            }

            logModule2Audit(
                $this->db,
                $maNguoiDung,
                'HUY_PHAN_CONG_COI_THI',
                "Hủy phân công coi thi phòng {$maPhong} ca {$maCaThi}",
                'PHAN_CONG_COI_THI',
                $maPhong
            );
            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }
}

/**
 * ============================================================================
 * CONTROL 4: XL_PhanBoThiSinh (Use Case: Phân bổ thí sinh vào phòng thi)
 * ============================================================================
 */
class XL_PhanBoThiSinh
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function demThiSinhTheoTruong(string $maKyThi): array
    {
        $stmt = $this->db->prepare("
            SELECT tr.maTruongTHCS, tr.tenTruong, tr.diaChi,
                   COUNT(DISTINCT hs.maHoSo) AS tongHoSoDuDuyet,
                   COUNT(DISTINCT pb.maPhanBo) AS daPhanBo,
                   COUNT(DISTINCT CASE WHEN pb.maPhanBo IS NULL THEN hs.maHoSo END) AS chuaPhanBo
            FROM TRUONG_THCS tr
            LEFT JOIN THI_SINH ts ON ts.maTruongTHCS = tr.maTruongTHCS
            LEFT JOIN HO_SO_DU_THI hs
                   ON hs.maThiSinh = ts.maThiSinh AND hs.maKyThi = ? AND hs.trangThai = 'Đã duyệt'
            LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
            GROUP BY tr.maTruongTHCS, tr.tenTruong, tr.diaChi
            HAVING tongHoSoDuDuyet > 0
            ORDER BY tr.maTruongTHCS ASC
        ");
        $stmt->execute([$maKyThi]);
        return $stmt->fetchAll();
    }

    public function kiemTraDieuKienPhongThi(string $maKyThi): array
    {
        $stmt = $this->db->prepare("
            SELECT dd.maDiaDiem, dd.tenDiaDiem, dd.diaChi,
                   COUNT(DISTINCT pt.maPhong) AS soPhongSanSang,
                   COALESCE(SUM(pt.sucChua), 0) AS tongSucChua,
                   COALESCE(SUM(COALESCE(used.soDaXep, 0)), 0) AS daSuDung,
                   COALESCE(SUM(GREATEST(0, pt.sucChua - COALESCE(used.soDaXep, 0))), 0) AS choConTrong
            FROM DIA_DIEM_THI dd
            JOIN DIA_DIEM_KY_THI dkt ON dkt.maDiaDiem = dd.maDiaDiem AND dkt.maKyThi = ?
            JOIN PHONG_THI pt ON pt.maDiaDiem = dd.maDiaDiem AND pt.trangThai = 'Sẵn sàng'
            LEFT JOIN (
                SELECT pb.maPhong, COUNT(*) AS soDaXep
                FROM PHAN_BO_THI_SINH pb
                JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                WHERE hs.maKyThi = ?
                GROUP BY pb.maPhong
            ) used ON used.maPhong = pt.maPhong
            GROUP BY dd.maDiaDiem, dd.tenDiaDiem, dd.diaChi
            ORDER BY dd.maDiaDiem ASC
        ");
        $stmt->execute([$maKyThi, $maKyThi]);
        return $stmt->fetchAll();
    }

    public function layTruongVaDiaDiemPhuHop(string $maKyThi): array
    {
        $truong = $this->demThiSinhTheoTruong($maKyThi);
        $diaDiem = $this->kiemTraDieuKienPhongThi($maKyThi);
        $tongChuaPhanBo = array_sum(array_map(static fn($r) => (int)$r['chuaPhanBo'], $truong));
        $tongChoTrong = array_sum(array_map(static fn($r) => (int)$r['choConTrong'], $diaDiem));

        return [
            'truongTHCS'     => $truong,
            'diaDiemThi'     => $diaDiem,
            'tongChuaPhanBo' => $tongChuaPhanBo,
            'tongChoTrong'   => $tongChoTrong,
            'duDieuKien'     => $tongChuaPhanBo > 0 && $tongChoTrong >= $tongChuaPhanBo,
        ];
    }

    /**
     * Thực hiện phân bổ thử & đánh số báo danh tự động (chưa lưu vào DB)
     */
    public function phanBoThiSinh(string $maKyThi): array
    {
        $info = $this->layTruongVaDiaDiemPhuHop($maKyThi);
        if (!$info['duDieuKien']) {
            throw new RuntimeException('Không đủ điều kiện để phân bổ thí sinh vào phòng thi.');
        }

        // Lấy danh sách thí sinh chưa phân bổ thuộc kỳ thi (hồ sơ đã duyệt)
        $stmtTS = $this->db->prepare("
            SELECT hs.maHoSo, ts.maThiSinh, ts.hoTen, ts.ngaySinh, ts.gioiTinh,
                   tr.maTruongTHCS, tr.tenTruong
            FROM HO_SO_DU_THI hs
            JOIN THI_SINH ts ON ts.maThiSinh = hs.maThiSinh
            JOIN TRUONG_THCS tr ON tr.maTruongTHCS = ts.maTruongTHCS
            LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
            WHERE hs.maKyThi = ? AND hs.trangThai = 'Đã duyệt' AND pb.maPhanBo IS NULL
            ORDER BY tr.maTruongTHCS ASC, ts.hoTen ASC, ts.maThiSinh ASC
        ");
        $stmtTS->execute([$maKyThi]);
        $candidates = $stmtTS->fetchAll();

        // Lấy danh sách phòng thi còn chỗ trống
        $stmtRooms = $this->db->prepare("
            SELECT pt.maPhong, pt.tenPhong, pt.sucChua, dd.maDiaDiem, dd.tenDiaDiem,
                   COALESCE(used.soDaXep, 0) AS soDaXep,
                   GREATEST(0, pt.sucChua - COALESCE(used.soDaXep, 0)) AS conTrong
            FROM PHONG_THI pt
            JOIN DIA_DIEM_THI dd ON dd.maDiaDiem = pt.maDiaDiem
            JOIN DIA_DIEM_KY_THI dkt ON dkt.maDiaDiem = dd.maDiaDiem AND dkt.maKyThi = ?
            LEFT JOIN (
                SELECT pb.maPhong, COUNT(*) AS soDaXep
                FROM PHAN_BO_THI_SINH pb
                JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                WHERE hs.maKyThi = ?
                GROUP BY pb.maPhong
            ) used ON used.maPhong = pt.maPhong
            WHERE pt.trangThai = 'Sẵn sàng'
            HAVING conTrong > 0
            ORDER BY dd.maDiaDiem ASC, pt.maPhong ASC
        ");
        $stmtRooms->execute([$maKyThi, $maKyThi]);
        $rooms = $stmtRooms->fetchAll();

        $totalCapacity = array_sum(array_map(static fn($r) => (int)$r['conTrong'], $rooms));
        if (empty($candidates) || $totalCapacity < count($candidates)) {
            throw new RuntimeException('Không đủ điều kiện để phân bổ thí sinh vào phòng thi.');
        }

        // Xác định tiền tố và thứ tự SBD tiếp theo để đảm bảo duy nhất toàn kỳ thi
        $stmtExamSbds = $this->db->prepare('SELECT pb.soBaoDanh
            FROM PHAN_BO_THI_SINH pb
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
            WHERE hs.maKyThi = ?');
        $stmtExamSbds->execute([$maKyThi]);
        $examSbds = $stmtExamSbds->fetchAll(PDO::FETCH_COLUMN);
        $prefixCounts = [];
        foreach ($examSbds as $examSbd) {
            if (preg_match('/^(\d{2})/', (string)$examSbd, $prefixMatch)) {
                $prefixCounts[$prefixMatch[1]] = ($prefixCounts[$prefixMatch[1]] ?? 0) + 1;
            }
        }
        if ($prefixCounts) {
            uksort($prefixCounts, static fn($a, $b) => ($prefixCounts[$b] <=> $prefixCounts[$a]) ?: strcmp($a, $b));
            $prefixDigits = (string)array_key_first($prefixCounts);
        } else {
            $stmtExamYear = $this->db->prepare("SELECT DATE_FORMAT(ngayBatDau, '%y') FROM KY_THI WHERE maKyThi = ?");
            $stmtExamYear->execute([$maKyThi]);
            $prefixDigits = (string)($stmtExamYear->fetchColumn() ?: '00');
        }
        $existingSbds = $this->db->query('SELECT soBaoDanh FROM PHAN_BO_THI_SINH')->fetchAll(PDO::FETCH_COLUMN);
        $nextSeq = 1;
        foreach ($existingSbds as $sbd) {
            if (strpos((string)$sbd, $prefixDigits) === 0 && ctype_digit((string)$sbd)) {
                $num = (int)substr((string)$sbd, strlen($prefixDigits));
                $nextSeq = max($nextSeq, $num + 1);
            }
        }

        $assignments = [];
        $roomsUsed = [];
        $roomIdx = 0;
        $roomUsedCount = 0;

        foreach ($candidates as $cand) {
            while ($roomIdx < count($rooms) && $roomUsedCount >= (int)$rooms[$roomIdx]['conTrong']) {
                $roomIdx++;
                $roomUsedCount = 0;
            }
            if ($roomIdx >= count($rooms)) {
                throw new RuntimeException('Không đủ điều kiện để phân bổ thí sinh vào phòng thi.');
            }

            $room = $rooms[$roomIdx];
            do {
                $sbd = $prefixDigits . sprintf('%04d', $nextSeq++);
            } while (in_array($sbd, $existingSbds, true));
            $existingSbds[] = $sbd;

            $assignments[] = [
                'maHoSo'       => $cand['maHoSo'],
                'maThiSinh'    => $cand['maThiSinh'],
                'hoTen'        => $cand['hoTen'],
                'maTruongTHCS' => $cand['maTruongTHCS'],
                'tenTruong'    => $cand['tenTruong'],
                'maDiaDiem'    => $room['maDiaDiem'],
                'tenDiaDiem'   => $room['tenDiaDiem'],
                'maPhong'      => $room['maPhong'],
                'tenPhong'     => $room['tenPhong'],
                'soBaoDanh'    => $sbd,
            ];
            $roomsUsed[$room['maPhong']] = $room['tenDiaDiem'] . ' - ' . $room['tenPhong'];
            $roomUsedCount++;
        }

        return [
            'maKyThi'          => $maKyThi,
            'soPhongSuDung'    => count($roomsUsed),
            'tongThiSinh'      => count($assignments),
            'danhSachPhanBo'   => $assignments,
        ];
    }

    public function xacNhanPhanBo(string $maKyThi, array $danhSachPhanBo, string $maNguoiDung): int
    {
        if (empty($danhSachPhanBo)) {
            throw new RuntimeException('Không có kết quả phân bổ để xác nhận.');
        }

        $this->db->beginTransaction();
        try {
            $stmtCheckHS = $this->db->prepare('SELECT COUNT(*) FROM PHAN_BO_THI_SINH WHERE maHoSo = ?');
            $stmtCheckSBD = $this->db->prepare('SELECT COUNT(*) FROM PHAN_BO_THI_SINH WHERE soBaoDanh = ?');
            $stmtCheckRoomCap = $this->db->prepare("
                SELECT pt.sucChua - COALESCE((
                    SELECT COUNT(*) FROM PHAN_BO_THI_SINH pb
                    JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                    WHERE pb.maPhong = pt.maPhong AND hs.maKyThi = ?
                ), 0) AS conTrong
                FROM PHONG_THI pt
                JOIN DIA_DIEM_KY_THI dkt ON dkt.maDiaDiem = pt.maDiaDiem AND dkt.maKyThi = ?
                WHERE pt.maPhong = ? FOR UPDATE
            ");
            $stmtIns = $this->db->prepare(
                'INSERT INTO PHAN_BO_THI_SINH (maPhanBo, maHoSo, maPhong, soBaoDanh, trangThai) VALUES (?, ?, ?, ?, ?)'
            );

            // Lấy danh sách môn thi của kỳ thi từ CA_THI (mặc định 3 môn chuẩn nếu chưa xếp ca thi)
            $stmtMons = $this->db->prepare(
                'SELECT DISTINCT maMon FROM CA_THI WHERE maKyThi = ? AND maMon IS NOT NULL ORDER BY maMon'
            );
            $stmtMons->execute([$maKyThi]);
            $examSubjects = $stmtMons->fetchAll(PDO::FETCH_COLUMN);
            if (empty($examSubjects)) {
                $examSubjects = ['MON_TOAN', 'MON_VAN', 'MON_ANH'];
            }

            $stmtFindTui = $this->db->prepare("
                SELECT t.maTuiBaiThi
                FROM TUI_BAI_THI t
                LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
                LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
                LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                WHERE t.maPhong = ? AND t.maMon = ? AND t.maKyThi = ?
                LIMIT 1
            ");
            $stmtInsTui = $this->db->prepare(
                "INSERT INTO TUI_BAI_THI (maTuiBaiThi, maKyThi, maMon, maPhong, maBi, trangThai) VALUES (?, ?, ?, ?, '', 'Chờ chấm')"
            );
            $stmtInsBai = $this->db->prepare(
                "INSERT INTO BAI_THI (maBaiThi, maPhanBo, maMon, maTuiBaiThi, maPhach, trangThai) VALUES (?, ?, ?, ?, NULL, 'Chờ làm phách')"
            );

            $tuiCache = [];
            $count = 0;
            foreach ($danhSachPhanBo as $row) {
                $stmtCheckHS->execute([$row['maHoSo']]);
                if ((int)$stmtCheckHS->fetchColumn() > 0) {
                    throw new RuntimeException("Thí sinh {$row['hoTen']} đã được phân bổ trước đó.");
                }
                $stmtCheckSBD->execute([$row['soBaoDanh']]);
                if ((int)$stmtCheckSBD->fetchColumn() > 0) {
                    throw new RuntimeException("Số báo danh {$row['soBaoDanh']} bị trùng.");
                }
                $stmtCheckRoomCap->execute([$maKyThi, $maKyThi, $row['maPhong']]);
                $conTrong = (int)$stmtCheckRoomCap->fetchColumn();
                if ($conTrong <= 0) {
                    throw new RuntimeException("Phòng {$row['tenPhong']} đã hết chỗ trống.");
                }

                $maPB = generateModule2Id('PB', 10);
                $stmtIns->execute([$maPB, $row['maHoSo'], $row['maPhong'], $row['soBaoDanh'], 'Đã phân bổ']);

                // Tự động tạo túi bài thi & bài thi để đồng bộ ngay sang Module 3 và Module 4
                foreach ($examSubjects as $maMon) {
                    $cacheKey = $row['maPhong'] . '|' . $maMon;
                    if (!isset($tuiCache[$cacheKey])) {
                        $stmtFindTui->execute([$row['maPhong'], $maMon, $maKyThi]);
                        $existingTui = $stmtFindTui->fetchColumn();
                        if ($existingTui) {
                            $tuiCache[$cacheKey] = (string)$existingTui;
                        } else {
                            $newTui = generateModule2Id('TUI', 12);
                            $stmtInsTui->execute([$newTui, $maKyThi, $maMon, $row['maPhong']]);
                            $tuiCache[$cacheKey] = $newTui;
                        }
                    }
                    $maBaiThi = generateModule2Id('BT', 12);
                    $stmtInsBai->execute([$maBaiThi, $maPB, $maMon, $tuiCache[$cacheKey]]);
                }
                $count++;
            }

            logModule2Audit(
                $this->db,
                $maNguoiDung,
                'PHAN_BO_THI_SINH',
                "Phân bổ {$count} thí sinh vào phòng thi và đánh SBD cho kỳ thi {$maKyThi}",
                'PHAN_BO_THI_SINH',
                $maKyThi
            );
            $this->db->commit();
            return $count;
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function layDanhSachDaPhanBo(string $maKyThi, string $maDiaDiem = '', string $maTruongTHCS = ''): array
    {
        $sql = "
            SELECT pb.maPhanBo, pb.soBaoDanh, pb.trangThai,
                   ts.maThiSinh, ts.hoTen, ts.ngaySinh, ts.gioiTinh,
                   tr.maTruongTHCS, tr.tenTruong,
                   dd.maDiaDiem, dd.tenDiaDiem,
                   pt.maPhong, pt.tenPhong
            FROM PHAN_BO_THI_SINH pb
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
            JOIN THI_SINH ts ON ts.maThiSinh = hs.maThiSinh
            JOIN TRUONG_THCS tr ON tr.maTruongTHCS = ts.maTruongTHCS
            JOIN PHONG_THI pt ON pt.maPhong = pb.maPhong
            JOIN DIA_DIEM_THI dd ON dd.maDiaDiem = pt.maDiaDiem
            JOIN DIA_DIEM_KY_THI dkt ON dkt.maDiaDiem = dd.maDiaDiem AND dkt.maKyThi = hs.maKyThi
            WHERE hs.maKyThi = ?
        ";
        $params = [$maKyThi];
        if ($maDiaDiem !== '') {
            $sql .= ' AND dd.maDiaDiem = ?';
            $params[] = $maDiaDiem;
        }
        if ($maTruongTHCS !== '') {
            $sql .= ' AND tr.maTruongTHCS = ?';
            $params[] = $maTruongTHCS;
        }
        $sql .= ' ORDER BY pb.soBaoDanh ASC';
        $stmt = $this->db->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll();
    }
}
