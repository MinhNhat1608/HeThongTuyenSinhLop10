<?php
// modules/module4/backend.php
// Tầng Control & xử lý nghiệp vụ - Module 4: Điểm thi & Phúc khảo

$configPath = __DIR__ . '/../../includes/config.php';
if (file_exists($configPath)) {
    require_once $configPath;
} elseif (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$excelHelperPath = __DIR__ . '/../module2/excel_helper.php';
if (file_exists($excelHelperPath)) {
    require_once $excelHelperPath;
}

function getModule4PDO(): PDO
{
    return getDatabaseConnection();
}

function m4GenerateShortId(string $prefix): string
{
    $maxLen = max(1, 10 - strlen($prefix));
    $rand = strtoupper(substr(bin2hex(random_bytes(5)), 0, $maxLen));
    return $prefix . $rand;
}

function m4Log(
    PDO $db,
    ?string $maNguoiDung,
    string $thaoTac,
    string $noiDung,
    ?string $doiTuong = null,
    ?string $maBanGhi = null
): void {
    $stmt = $db->prepare(
        "INSERT INTO NHAT_KY_HE_THONG (maNguoiDung, thaoTac, noiDung, doiTuongTacDong, maBanGhi)
         VALUES (?, ?, ?, ?, ?)"
    );
    $stmt->execute([$maNguoiDung ?: null, $thaoTac, $noiDung, $doiTuong, $maBanGhi]);
}

function m4NormalizeHeaderKey(string $text): string
{
    if (function_exists('m2_normalize_header')) {
        return m2_normalize_header($text);
    }
    return preg_replace('/[^a-z0-9]+/', '', strtolower(trim($text))) ?? '';
}

function m4ReadSpreadsheet(array $file): array
{
    if (function_exists('m2_read_spreadsheet_upload')) {
        return m2_read_spreadsheet_upload($file);
    }
    if (($file['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_OK) {
        throw new RuntimeException('Vui lòng chọn file dữ liệu để tải lên.');
    }
    $ext = strtolower(pathinfo($file['name'] ?? '', PATHINFO_EXTENSION));
    if ($ext !== 'csv') {
        throw new RuntimeException('Không thể đọc file. Vui lòng sử dụng định dạng .csv hoặc .xlsx.');
    }
    $content = file_get_contents($file['tmp_name']);
    if ($content === false || $content === '') {
        throw new RuntimeException('File rỗng hoặc không đọc được.');
    }
    $content = preg_replace('/^\xEF\xBB\xBF/', '', $content) ?? $content;
    $rows = [];
    $stream = fopen('php://temp', 'r+');
    fwrite($stream, $content);
    rewind($stream);
    while (($row = fgetcsv($stream, 0, ',')) !== false) {
        $cleaned = array_map(static fn($v) => trim((string)$v), $row);
        if (implode('', $cleaned) !== '') {
            $rows[] = $cleaned;
        }
    }
    fclose($stream);
    if (count($rows) < 2) {
        throw new RuntimeException('File không có dữ liệu.');
    }
    return $rows;
}

function m4BuildXlsx(array $headers, array $rows): string
{
    if (function_exists('m2_build_simple_xlsx')) {
        return m2_build_simple_xlsx($headers, $rows);
    }
    throw new RuntimeException('Không hỗ trợ xuất file .xlsx trên môi trường hiện tại.');
}

function m4RemoveVietnameseAccents(string $str): string
{
    $map = [
        'à'=>'a','á'=>'a','ạ'=>'a','ả'=>'a','ã'=>'a','â'=>'a','ầ'=>'a','ấ'=>'a','ậ'=>'a','ẩ'=>'a','ẫ'=>'a','ă'=>'a','ằ'=>'a','ắ'=>'a','ặ'=>'a','ẳ'=>'a','ẵ'=>'a',
        'À'=>'A','Á'=>'A','Ạ'=>'A','Ả'=>'A','Ã'=>'A','Â'=>'A','Ầ'=>'A','Ấ'=>'A','Ậ'=>'A','Ẩ'=>'A','Ẫ'=>'A','Ă'=>'A','Ằ'=>'A','Ắ'=>'A','Ặ'=>'A','Ẳ'=>'A','Ẵ'=>'A',
        'è'=>'e','é'=>'e','ẹ'=>'e','ẻ'=>'e','ẽ'=>'e','ê'=>'e','ề'=>'e','ế'=>'e','ệ'=>'e','ể'=>'e','ễ'=>'e',
        'È'=>'E','É'=>'E','Ẹ'=>'E','Ẻ'=>'E','Ẽ'=>'E','Ê'=>'E','Ề'=>'E','Ế'=>'E','Ệ'=>'E','Ể'=>'E','Ễ'=>'E',
        'ì'=>'i','í'=>'i','ị'=>'i','ỉ'=>'i','ĩ'=>'i',
        'Ì'=>'I','Í'=>'I','Ị'=>'I','Ỉ'=>'I','Ĩ'=>'I',
        'ò'=>'o','ó'=>'o','ọ'=>'o','ỏ'=>'o','õ'=>'o','ô'=>'o','ồ'=>'o','ố'=>'o','ộ'=>'o','ổ'=>'o','ỗ'=>'o','ơ'=>'o','ờ'=>'o','ớ'=>'o','ợ'=>'o','ở'=>'o','ỡ'=>'o',
        'Ò'=>'O','Ó'=>'O','Ọ'=>'O','Ỏ'=>'O','Õ'=>'O','Ô'=>'O','Ồ'=>'O','Ố'=>'O','Ộ'=>'O','Ổ'=>'O','Ỗ'=>'O','Ơ'=>'O','Ờ'=>'O','Ớ'=>'O','Ợ'=>'O','Ở'=>'O','Ỡ'=>'O',
        'ù'=>'u','ú'=>'u','ụ'=>'u','ủ'=>'u','ũ'=>'u','ư'=>'u','ừ'=>'u','ứ'=>'u','ự'=>'u','ử'=>'u','ữ'=>'u',
        'Ù'=>'U','Ú'=>'U','Ụ'=>'U','Ủ'=>'U','Ũ'=>'U','Ư'=>'U','Ừ'=>'U','Ứ'=>'U','Ự'=>'U','Ử'=>'U','Ữ'=>'U',
        'ỳ'=>'y','ý'=>'y','ỵ'=>'y','ỷ'=>'y','ỹ'=>'y',
        'Ỳ'=>'Y','Ý'=>'Y','Ỵ'=>'Y','Ỷ'=>'Y','Ỹ'=>'Y',
        'đ'=>'d','Đ'=>'D',
        '–'=>'-','—'=>'-',
    ];
    return strtr($str, $map);
}

function m4PdfEscape(string $text): string
{
    $ascii = m4RemoveVietnameseAccents($text);
    $ascii = preg_replace('/[^\x20-\x7E]/', ' ', $ascii) ?? $ascii;
    return str_replace(['\\', '(', ')'], ['\\\\', '\\(', '\\)'], $ascii);
}

/**
 * Tạo tệp PDF 1.4 chuẩn (thuần PHP, không phụ thuộc thư viện ngoài nếu chưa cài Dompdf)
 */
function m4BuildPurePdf(array $lines): string
{
    $stream = "BT\n";
    $y = 785;
    foreach ($lines as $idx => $item) {
        $font = ($item['bold'] ?? false) ? '/F2' : '/F1';
        $size = (int)($item['size'] ?? 11);
        $text = m4PdfEscape((string)($item['text'] ?? ''));
        $x = (int)($item['x'] ?? 52);
        if ($y < 55) {
            break;
        }
        $stream .= sprintf("%s %d Tf\n1 0 0 1 %d %d Tm\n(%s) Tj\n", $font, $size, $x, $y, $text);
        $y -= (int)($item['gap'] ?? 18);
    }
    $stream .= "ET\n";

    $objects = [];
    $objects[] = "1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n";
    $objects[] = "2 0 obj\n<< /Type /Pages /Kids [3 0 R] /Count 1 >>\nendobj\n";
    $objects[] = "3 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 4 0 R /F2 5 0 R >> >> /Contents 6 0 R >>\nendobj\n";
    $objects[] = "4 0 obj\n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>\nendobj\n";
    $objects[] = "5 0 obj\n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold >>\nendobj\n";
    $objects[] = "6 0 obj\n<< /Length " . strlen($stream) . " >>\nstream\n" . $stream . "endstream\nendobj\n";

    $pdf = "%PDF-1.4\n";
    $offsets = [0];
    foreach ($objects as $obj) {
        $offsets[] = strlen($pdf);
        $pdf .= $obj;
    }
    $xrefOffset = strlen($pdf);
    $pdf .= "xref\n0 " . (count($objects) + 1) . "\n";
    $pdf .= "0000000000 65535 f \n";
    for ($i = 1; $i <= count($objects); $i++) {
        $pdf .= sprintf("%010d 00000 n \n", $offsets[$i]);
    }
    $pdf .= "trailer\n<< /Size " . (count($objects) + 1) . " /Root 1 0 R >>\n";
    $pdf .= "startxref\n" . $xrefOffset . "\n%%EOF";

    return $pdf;
}

/* ============================================================================
 * CONTROL 1: Ctrl_PhanQuyen (Use Case: Phân quyền người dùng)
 * ============================================================================ */
class Ctrl_PhanQuyen
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function LayQuyenCuaNguoiDung(string $maNguoiDung): array
    {
        if ($maNguoiDung === '') {
            return ['vaiTro' => [], 'tenVaiTro' => [], 'quyen' => [], 'tenQuyen' => []];
        }
        $stmtUser = $this->db->prepare(
            "SELECT trangThaiTaiKhoan FROM NGUOI_DUNG WHERE maNguoiDung = ? LIMIT 1"
        );
        $stmtUser->execute([$maNguoiDung]);
        $status = $stmtUser->fetchColumn();
        if ($status !== 'Hoạt động') {
            return ['vaiTro' => [], 'tenVaiTro' => [], 'quyen' => [], 'tenQuyen' => []];
        }

        $stmtRoles = $this->db->prepare(
            "SELECT vt.maVaiTro, vt.tenVaiTro
             FROM NGUOI_DUNG_VAI_TRO ndvt
             JOIN VAI_TRO vt ON vt.maVaiTro = ndvt.maVaiTro
             WHERE ndvt.maNguoiDung = ?
             ORDER BY vt.maVaiTro"
        );
        $stmtRoles->execute([$maNguoiDung]);
        $roleRows = $stmtRoles->fetchAll();

        $stmtPerms = $this->db->prepare(
            "SELECT DISTINCT q.maQuyen, q.tenQuyen
             FROM NGUOI_DUNG_VAI_TRO ndvt
             JOIN VAI_TRO_QUYEN vtq ON vtq.maVaiTro = ndvt.maVaiTro
             JOIN QUYEN q ON q.maQuyen = vtq.maQuyen
             WHERE ndvt.maNguoiDung = ?
             ORDER BY q.maQuyen"
        );
        $stmtPerms->execute([$maNguoiDung]);
        $permRows = $stmtPerms->fetchAll();

        return [
            'vaiTro'    => array_column($roleRows, 'maVaiTro'),
            'tenVaiTro' => array_column($roleRows, 'tenVaiTro'),
            'quyen'     => array_column($permRows, 'maQuyen'),
            'tenQuyen'  => array_column($permRows, 'tenQuyen'),
        ];
    }

    public function LayDSNguoiDung(): array
    {
        $users = $this->db->query(
            "SELECT nd.maNguoiDung, nd.tenDangNhap, nd.hoTen, nd.trangThaiTaiKhoan,
                    ndtt.maTruongTHPT, thpt.tenTruong AS tenTruongTHPT,
                    ndthcs.maTruongTHCS, thcs.tenTruong AS tenTruongTHCS
             FROM NGUOI_DUNG nd
             LEFT JOIN NGUOI_DUNG_TRUONG_THPT ndtt ON ndtt.maNguoiDung = nd.maNguoiDung
             LEFT JOIN TRUONG_THPT thpt ON thpt.maTruongTHPT = ndtt.maTruongTHPT
             LEFT JOIN NGUOI_DUNG_TRUONG_THCS ndthcs ON ndthcs.maNguoiDung = nd.maNguoiDung
             LEFT JOIN TRUONG_THCS thcs ON thcs.maTruongTHCS = ndthcs.maTruongTHCS
             ORDER BY nd.maNguoiDung ASC"
        )->fetchAll();

        $roleRows = $this->db->query(
            "SELECT ndvt.maNguoiDung, vt.maVaiTro, vt.tenVaiTro
             FROM NGUOI_DUNG_VAI_TRO ndvt
             JOIN VAI_TRO vt ON vt.maVaiTro = ndvt.maVaiTro"
        )->fetchAll();
        $rolesByUser = [];
        foreach ($roleRows as $r) {
            $rolesByUser[$r['maNguoiDung']][] = $r;
        }

        $permRows = $this->db->query(
            "SELECT DISTINCT ndvt.maNguoiDung, q.maQuyen, q.tenQuyen
             FROM NGUOI_DUNG_VAI_TRO ndvt
             JOIN VAI_TRO_QUYEN vtq ON vtq.maVaiTro = ndvt.maVaiTro
             JOIN QUYEN q ON q.maQuyen = vtq.maQuyen
             ORDER BY q.maQuyen"
        )->fetchAll();
        $permsByUser = [];
        foreach ($permRows as $p) {
            $permsByUser[$p['maNguoiDung']][] = $p;
        }

        foreach ($users as &$u) {
            $id = $u['maNguoiDung'];
            $u['dsVaiTro'] = $rolesByUser[$id] ?? [];
            $u['maVaiTroChinh'] = $u['dsVaiTro'][0]['maVaiTro'] ?? '';
            $u['tenVaiTroChinh'] = $u['dsVaiTro'][0]['tenVaiTro'] ?? 'Chưa phân quyền';
            $u['dsQuyen'] = $permsByUser[$id] ?? [];
        }
        unset($u);

        return $users;
    }

    public function LayDSVaiTro(): array
    {
        $roles = $this->db->query(
            "SELECT maVaiTro, tenVaiTro, moTa FROM VAI_TRO ORDER BY maVaiTro"
        )->fetchAll();

        $permRows = $this->db->query(
            "SELECT vtq.maVaiTro, q.maQuyen, q.tenQuyen, q.moTa
             FROM VAI_TRO_QUYEN vtq
             JOIN QUYEN q ON q.maQuyen = vtq.maQuyen
             ORDER BY q.maQuyen"
        )->fetchAll();

        $byRole = [];
        foreach ($permRows as $p) {
            $byRole[$p['maVaiTro']][] = $p;
        }
        foreach ($roles as &$r) {
            $r['dsQuyen'] = $byRole[$r['maVaiTro']] ?? [];
        }
        unset($r);
        return $roles;
    }

    public function LayDSQuyen(): array
    {
        return $this->db->query("SELECT maQuyen, tenQuyen, moTa FROM QUYEN ORDER BY maQuyen")->fetchAll();
    }

    public function LayThongTinPhanQuyen(string $maNguoiDung): ?array
    {
        $stmt = $this->db->prepare(
            "SELECT nd.maNguoiDung, nd.tenDangNhap, nd.hoTen, nd.trangThaiTaiKhoan,
                    ndtt.maTruongTHPT, ndthcs.maTruongTHCS
             FROM NGUOI_DUNG nd
             LEFT JOIN NGUOI_DUNG_TRUONG_THPT ndtt ON ndtt.maNguoiDung = nd.maNguoiDung
             LEFT JOIN NGUOI_DUNG_TRUONG_THCS ndthcs ON ndthcs.maNguoiDung = nd.maNguoiDung
             WHERE nd.maNguoiDung = ?
             LIMIT 1"
        );
        $stmt->execute([$maNguoiDung]);
        $user = $stmt->fetch();
        if (!$user) {
            return null;
        }
        $info = $this->LayQuyenCuaNguoiDung($maNguoiDung);
        $user['dsVaiTro'] = $info['vaiTro'];
        $user['maVaiTroChinh'] = $info['vaiTro'][0] ?? '';
        $user['tenVaiTroChinh'] = $info['tenVaiTro'][0] ?? 'Chưa phân quyền';
        $user['dsQuyen'] = $info['quyen'];
        $user['dsTenQuyen'] = $info['tenQuyen'];
        return $user;
    }

    public function LayQuyenTheoVaiTro(string $maVaiTro): array
    {
        $stmt = $this->db->prepare(
            "SELECT q.maQuyen, q.tenQuyen, q.moTa
             FROM VAI_TRO_QUYEN vtq
             JOIN QUYEN q ON q.maQuyen = vtq.maQuyen
             WHERE vtq.maVaiTro = ?
             ORDER BY q.maQuyen"
        );
        $stmt->execute([$maVaiTro]);
        return $stmt->fetchAll();
    }

    public function KiemTraPhanQuyen(
        string $maNguoiDung,
        string $maVaiTro,
        string $actorId,
        string $maTruongTHPT = '',
        string $maTruongTHCS = ''
    ): array {
        if ($maNguoiDung === '') {
            throw new RuntimeException('Vui lòng chọn người dùng cần phân quyền.');
        }
        if ($maVaiTro === '') {
            throw new RuntimeException('Vui lòng chọn vai trò cần phân quyền.');
        }
        if ($maNguoiDung === $actorId) {
            throw new RuntimeException('Không thể tự thay đổi phân quyền của tài khoản đang đăng nhập.');
        }

        $user = $this->LayThongTinPhanQuyen($maNguoiDung);
        if (!$user) {
            throw new RuntimeException('Không tìm thấy tài khoản người dùng trong hệ thống.');
        }
        if ($user['trangThaiTaiKhoan'] !== 'Hoạt động') {
            throw new RuntimeException('Tài khoản đang bị khóa hoặc ngừng hoạt động, không thể phân quyền.');
        }

        $stmtRole = $this->db->prepare("SELECT * FROM VAI_TRO WHERE maVaiTro = ? LIMIT 1");
        $stmtRole->execute([$maVaiTro]);
        $roleRow = $stmtRole->fetch();
        if (!$roleRow) {
            throw new RuntimeException('Vai trò được chọn không tồn tại trong hệ thống.');
        }

        $perms = $this->LayQuyenTheoVaiTro($maVaiTro);
        if (!$perms) {
            throw new RuntimeException('Thông tin phân quyền chưa đầy đủ: Vai trò này chưa được cấu hình quyền tương ứng.');
        }

        if ($maVaiTro === 'VT_THPT') {
            $schoolId = $maTruongTHPT !== '' ? $maTruongTHPT : (string)($user['maTruongTHPT'] ?? '');
            if ($schoolId === '') {
                throw new RuntimeException('Thông tin phân quyền chưa đầy đủ: Vui lòng chọn trường THPT phụ trách.');
            }
            $chk = $this->db->prepare("SELECT 1 FROM TRUONG_THPT WHERE maTruongTHPT = ? LIMIT 1");
            $chk->execute([$schoolId]);
            if (!$chk->fetchColumn()) {
                throw new RuntimeException('Trường THPT được chọn không hợp lệ.');
            }
        }

        if ($maVaiTro === 'VT_THCS') {
            $schoolId = $maTruongTHCS !== '' ? $maTruongTHCS : (string)($user['maTruongTHCS'] ?? '');
            if ($schoolId === '') {
                throw new RuntimeException('Thông tin phân quyền chưa đầy đủ: Vui lòng chọn trường THCS phụ trách.');
            }
            $chk = $this->db->prepare("SELECT 1 FROM TRUONG_THCS WHERE maTruongTHCS = ? LIMIT 1");
            $chk->execute([$schoolId]);
            if (!$chk->fetchColumn()) {
                throw new RuntimeException('Trường THCS được chọn không hợp lệ.');
            }
        }

        return ['user' => $user, 'role' => $roleRow, 'perms' => $perms];
    }

    public function CapNhatPhanQuyen(
        string $maNguoiDung,
        string $maVaiTro,
        string $actorId,
        string $maTruongTHPT = '',
        string $maTruongTHCS = ''
    ): array {
        $checked = $this->KiemTraPhanQuyen($maNguoiDung, $maVaiTro, $actorId, $maTruongTHPT, $maTruongTHCS);

        try {
            $this->db->beginTransaction();

            $del = $this->db->prepare("DELETE FROM NGUOI_DUNG_VAI_TRO WHERE maNguoiDung = ?");
            $del->execute([$maNguoiDung]);

            $ins = $this->db->prepare("INSERT INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES (?, ?)");
            $ins->execute([$maNguoiDung, $maVaiTro]);

            if ($maVaiTro === 'VT_THPT' && $maTruongTHPT !== '') {
                $up = $this->db->prepare(
                    "INSERT INTO NGUOI_DUNG_TRUONG_THPT (maNguoiDung, maTruongTHPT)
                     VALUES (?, ?)
                     ON DUPLICATE KEY UPDATE maTruongTHPT = VALUES(maTruongTHPT)"
                );
                $up->execute([$maNguoiDung, $maTruongTHPT]);
            }
            if ($maVaiTro === 'VT_THCS' && $maTruongTHCS !== '') {
                $up = $this->db->prepare(
                    "INSERT INTO NGUOI_DUNG_TRUONG_THCS (maNguoiDung, maTruongTHCS)
                     VALUES (?, ?)
                     ON DUPLICATE KEY UPDATE maTruongTHCS = VALUES(maTruongTHCS)"
                );
                $up->execute([$maNguoiDung, $maTruongTHCS]);
            }

            $tenVaiTro = $checked['role']['tenVaiTro'];
            $tenNguoiDung = $checked['user']['hoTen'];
            m4Log(
                $this->db,
                $actorId,
                'PHAN_QUYEN_NGUOI_DUNG',
                "Cấp vai trò '{$tenVaiTro}' ({$maVaiTro}) cho {$tenNguoiDung} ({$maNguoiDung})",
                'NGUOI_DUNG_VAI_TRO',
                $maNguoiDung
            );

            $this->db->commit();
            return $checked;
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }
    }

    public function CapNhatQuyenVaiTro(string $maVaiTro, array $maQuyenList, string $actorId): void
    {
        if ($maVaiTro === '') {
            throw new RuntimeException('Vui lòng chọn vai trò cần cấu hình quyền.');
        }
        $maQuyenList = array_values(array_unique(array_filter(array_map('trim', $maQuyenList))));
        if (!$maQuyenList) {
            throw new RuntimeException('Thông tin phân quyền chưa đầy đủ: Vai trò phải có ít nhất một quyền.');
        }
        if ($maVaiTro === 'VT_SO' && !in_array('Q_PQ_ND', $maQuyenList, true)) {
            throw new RuntimeException('Vai trò Cán bộ Sở GD&ĐT bắt buộc giữ quyền Phân quyền người dùng.');
        }

        $stmtRole = $this->db->prepare("SELECT tenVaiTro FROM VAI_TRO WHERE maVaiTro = ? LIMIT 1");
        $stmtRole->execute([$maVaiTro]);
        $tenVaiTro = $stmtRole->fetchColumn();
        if (!$tenVaiTro) {
            throw new RuntimeException('Vai trò không tồn tại.');
        }

        $validPerms = array_column($this->LayDSQuyen(), 'maQuyen');
        foreach ($maQuyenList as $q) {
            if (!in_array($q, $validPerms, true)) {
                throw new RuntimeException("Mã quyền không hợp lệ: {$q}");
            }
        }

        try {
            $this->db->beginTransaction();

            $this->db->prepare("DELETE FROM VAI_TRO_QUYEN WHERE maVaiTro = ?")->execute([$maVaiTro]);
            $ins = $this->db->prepare("INSERT INTO VAI_TRO_QUYEN (maVaiTro, maQuyen) VALUES (?, ?)");
            foreach ($maQuyenList as $q) {
                $ins->execute([$maVaiTro, $q]);
            }

            m4Log(
                $this->db,
                $actorId,
                'CAP_NHAT_QUYEN_VAI_TRO',
                "Cập nhật quyền vai trò {$tenVaiTro} ({$maVaiTro}): " . implode(', ', $maQuyenList),
                'VAI_TRO_QUYEN',
                $maVaiTro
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

/* ============================================================================
 * CONTROL 2: Ctrl_TraCuu (Use Case: Tra cứu điểm thi & kết quả)
 * ============================================================================ */
class Ctrl_TraCuu
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function LayCacKyThiCuaThiSinh(string $maNguoiDung): array
    {
        $stmt = $this->db->prepare(
            "SELECT hs.maHoSo, hs.maKyThi, kt.tenKyThi, kt.ngayBatDau, kt.ngayKetThuc, kt.trangThai AS trangThaiKyThi,
                    kq.trangThai AS trangThaiKetQua
             FROM THI_SINH ts
             JOIN HO_SO_DU_THI hs ON hs.maThiSinh = ts.maThiSinh
             JOIN KY_THI kt ON kt.maKyThi = hs.maKyThi
             LEFT JOIN KET_QUA_XET_TUYEN kq ON kq.maHoSo = hs.maHoSo
             WHERE ts.maNguoiDung = ?
             ORDER BY CASE WHEN kq.trangThai = 'Đã phê duyệt' THEN 0 ELSE 1 END,
                      kt.ngayBatDau DESC, hs.maHoSo DESC"
        );
        $stmt->execute([$maNguoiDung]);
        return $stmt->fetchAll();
    }

    public function KiemTraTrangThaiCongBo(string $maNguoiDung, ?string $maKyThi = null): array
    {
        $stmtTS = $this->db->prepare("SELECT maThiSinh FROM THI_SINH WHERE maNguoiDung = ? LIMIT 1");
        $stmtTS->execute([$maNguoiDung]);
        if (!$stmtTS->fetchColumn()) {
            return [
                'congBo' => false,
                'lyDo'   => 'Tài khoản hiện tại chưa được liên kết với hồ sơ thí sinh trong hệ thống.',
                'hoSo'   => null,
            ];
        }

        $sql = "SELECT hs.maHoSo, hs.maKyThi, kt.tenKyThi, kq.maKetQua, kq.trangThai AS trangThaiKetQua
                FROM THI_SINH ts
                JOIN HO_SO_DU_THI hs ON hs.maThiSinh = ts.maThiSinh
                JOIN KY_THI kt ON kt.maKyThi = hs.maKyThi
                LEFT JOIN KET_QUA_XET_TUYEN kq ON kq.maHoSo = hs.maHoSo
                WHERE ts.maNguoiDung = ?";
        $params = [$maNguoiDung];
        if ($maKyThi !== null && $maKyThi !== '') {
            $sql .= " AND hs.maKyThi = ?";
            $params[] = $maKyThi;
        }
        $sql .= " ORDER BY CASE WHEN kq.trangThai = 'Đã phê duyệt' THEN 0 ELSE 1 END, kt.ngayBatDau DESC LIMIT 1";

        $stmt = $this->db->prepare($sql);
        $stmt->execute($params);
        $hoSo = $stmt->fetch();

        if (!$hoSo) {
            return [
                'congBo' => false,
                'lyDo'   => 'Thí sinh chưa có hồ sơ dự thi trong kỳ tuyển sinh được chọn.',
                'hoSo'   => null,
            ];
        }
        if (($hoSo['trangThaiKetQua'] ?? '') !== 'Đã phê duyệt') {
            return [
                'congBo' => false,
                'lyDo'   => 'Sở GD&ĐT chưa phê duyệt và công bố chính thức điểm thi & kết quả tuyển sinh cho kỳ thi này.',
                'hoSo'   => $hoSo,
            ];
        }

        return [
            'congBo' => true,
            'lyDo'   => '',
            'hoSo'   => $hoSo,
        ];
    }

    public function LayThongTinThiSinh(string $maNguoiDung, ?string $maKyThi = null): ?array
    {
        $sql = "SELECT ts.maThiSinh, ts.cccdMaDinhDanh, ts.hoTen, ts.ngaySinh, ts.gioiTinh, ts.diaChi,
                       thcs.tenTruong AS tenTruongTHCS,
                       hs.maHoSo, hs.maKyThi, kt.tenKyThi,
                       pb.soBaoDanh, pt.tenPhong, dd.tenDiaDiem
                FROM THI_SINH ts
                JOIN TRUONG_THCS thcs ON thcs.maTruongTHCS = ts.maTruongTHCS
                JOIN HO_SO_DU_THI hs ON hs.maThiSinh = ts.maThiSinh
                JOIN KY_THI kt ON kt.maKyThi = hs.maKyThi
                LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
                LEFT JOIN PHONG_THI pt ON pt.maPhong = pb.maPhong
                LEFT JOIN DIA_DIEM_THI dd ON dd.maDiaDiem = pt.maDiaDiem
                WHERE ts.maNguoiDung = ?";
        $params = [$maNguoiDung];
        if ($maKyThi !== null && $maKyThi !== '') {
            $sql .= " AND hs.maKyThi = ?";
            $params[] = $maKyThi;
        }
        $sql .= " ORDER BY kt.ngayBatDau DESC LIMIT 1";

        $stmt = $this->db->prepare($sql);
        $stmt->execute($params);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public function LayDanhSachDiemThi(string $maHoSo): array
    {
        $stmt = $this->db->prepare(
            "SELECT m.maMon, m.tenMon, bt.maBaiThi, bt.maPhach,
                    dt.diem AS diemBanDau,
                    dpk.diemPhucKhao,
                    dpk.trangThai AS trangThaiPhucKhao,
                    dpk.bienBanGiaiTrinh,
                    COALESCE(CASE WHEN dpk.trangThai = 'Đã cập nhật' THEN dpk.diemPhucKhao END, dt.diem) AS diemHieuLuc
             FROM PHAN_BO_THI_SINH pb
             JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo
             JOIN MON_THI m ON m.maMon = bt.maMon
             JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
             LEFT JOIN DIEM_PHUC_KHAO dpk ON dpk.maDiemThi = dt.maDiemThi
             WHERE pb.maHoSo = ?
             ORDER BY FIELD(m.maMon, 'MON_TOAN', 'MON_VAN', 'MON_ANH', 'MON_CHUYEN'), m.tenMon"
        );
        $stmt->execute([$maHoSo]);
        return $stmt->fetchAll();
    }

    public function LayThongTinXetTuyen(string $maHoSo): ?array
    {
        $stmtKQ = $this->db->prepare(
            "SELECT kq.maKetQua, kq.tongDiemXetTuyen, kq.nguyenVongTrungTuyen, kq.ketQua, kq.trangThai,
                    kq.thoiGianPheDuyet, qt.tenQuyTac, qt.noiDungQuyTac,
                    thpt.maTruongTHPT, thpt.tenTruong AS tenTruongTrungTuyen
             FROM KET_QUA_XET_TUYEN kq
             JOIN QUY_TAC_XET_TUYEN qt ON qt.maQuyTac = kq.maQuyTac
             LEFT JOIN TRUONG_THPT thpt ON thpt.maTruongTHPT = kq.maTruongTrungTuyen
             WHERE kq.maHoSo = ?
             LIMIT 1"
        );
        $stmtKQ->execute([$maHoSo]);
        $kq = $stmtKQ->fetch();
        if (!$kq) {
            return null;
        }

        $stmtUT = $this->db->prepare(
            "SELECT dtut.tenDoiTuong, dtut.mucUuTien
             FROM HO_SO_DU_THI hs
             JOIN THI_SINH_UU_TIEN tsut ON tsut.maThiSinh = hs.maThiSinh
             JOIN DOI_TUONG_UU_TIEN dtut ON dtut.maDoiTuong = tsut.maDoiTuong
             WHERE hs.maHoSo = ?"
        );
        $stmtUT->execute([$maHoSo]);
        $utRows = $stmtUT->fetchAll();

        $tongUuTien = 0.0;
        $tenDoiTuong = [];
        foreach ($utRows as $u) {
            $tongUuTien += (float)$u['mucUuTien'];
            if ((float)$u['mucUuTien'] > 0) {
                $tenDoiTuong[] = $u['tenDoiTuong'] . ' (+' . number_format((float)$u['mucUuTien'], 2) . ')';
            }
        }
        $ruleJson = json_decode((string)$kq['noiDungQuyTac'], true);
        if (is_array($ruleJson) && isset($ruleJson['diemUuTienToiDa']) && $ruleJson['diemUuTienToiDa'] !== null) {
            $tongUuTien = min($tongUuTien, (float)$ruleJson['diemUuTienToiDa']);
        }

        $kq['diemUuTien'] = $tongUuTien;
        $kq['doiTuongUuTien'] = $tenDoiTuong ? implode(', ', $tenDoiTuong) : 'Không ưu tiên';
        return $kq;
    }

    public function LayKetQuaTrungTuyen(string $maHoSo): ?array
    {
        $stmt = $this->db->prepare(
            "SELECT kq.maKetQua, kq.tongDiemXetTuyen, kq.nguyenVongTrungTuyen, kq.ketQua, kq.trangThai,
                    kq.thoiGianPheDuyet, thpt.maTruongTHPT, thpt.tenTruong AS tenTruongTrungTuyen,
                    nv.maHeXetTuyen, he.tenHeXetTuyen
             FROM KET_QUA_XET_TUYEN kq
             LEFT JOIN TRUONG_THPT thpt ON thpt.maTruongTHPT = kq.maTruongTrungTuyen
             LEFT JOIN NGUYEN_VONG nv ON nv.maHoSo = kq.maHoSo AND nv.thuTuUuTien = kq.nguyenVongTrungTuyen
             LEFT JOIN HE_XET_TUYEN he ON he.maHeXetTuyen = nv.maHeXetTuyen
             WHERE kq.maHoSo = ?
             LIMIT 1"
        );
        $stmt->execute([$maHoSo]);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public function KiemTraTrangThaiNhapHoc(string $maKetQua): ?array
    {
        $stmt = $this->db->prepare(
            "SELECT xnnh.trangThaiNhapHoc, xnnh.thoiGianXacNhan, xnnh.ghiChu, hsnh.tinhTrangHoSo
             FROM HO_SO_NHAP_HOC hsnh
             JOIN XAC_NHAN_NHAP_HOC xnnh ON xnnh.maHoSoNhapHoc = hsnh.maHoSoNhapHoc
             WHERE hsnh.maKetQua = ?
             LIMIT 1"
        );
        $stmt->execute([$maKetQua]);
        $row = $stmt->fetch();
        if (!$row || empty($row['trangThaiNhapHoc'])) {
            return null;
        }
        return $row;
    }

    public function LayDuLieuPhieuBaoDiem(string $maNguoiDung, ?string $maKyThi = null): array
    {
        $check = $this->KiemTraTrangThaiCongBo($maNguoiDung, $maKyThi);
        if (!$check['congBo']) {
            throw new RuntimeException($check['lyDo']);
        }
        $thiSinh = $this->LayThongTinThiSinh($maNguoiDung, $check['hoSo']['maKyThi']);
        if (!$thiSinh) {
            throw new RuntimeException('Không thể truy xuất dữ liệu thí sinh.');
        }
        $maHoSo = $thiSinh['maHoSo'];
        $diemThi = $this->LayDanhSachDiemThi($maHoSo);
        $xetTuyen = $this->LayThongTinXetTuyen($maHoSo);
        $trungTuyen = $this->LayKetQuaTrungTuyen($maHoSo);
        $nhapHoc = $trungTuyen ? $this->KiemTraTrangThaiNhapHoc($trungTuyen['maKetQua']) : null;

        return [
            'thiSinh'    => $thiSinh,
            'diemThi'    => $diemThi,
            'xetTuyen'   => $xetTuyen,
            'trungTuyen' => $trungTuyen,
            'nhapHoc'    => $nhapHoc,
        ];
    }

    public function TaiPhieuBaoDiem(string $maNguoiDung, ?string $maKyThi = null): void
    {
        $data = $this->LayDuLieuPhieuBaoDiem($maNguoiDung, $maKyThi);
        $ts = $data['thiSinh'];
        $xt = $data['xetTuyen'];
        $tt = $data['trungTuyen'];
        $nh = $data['nhapHoc'];
        $sbd = $ts['soBaoDanh'] ?: $ts['maThiSinh'];
        $fileName = 'PhieuBaoDiem_' . preg_replace('/[^A-Za-z0-9_-]/', '', $sbd) . '.pdf';

        $autoload = __DIR__ . '/../../vendor/autoload.php';
        if (is_file($autoload)) {
            require_once $autoload;
        }

        if (class_exists('Dompdf\\Dompdf')) {
            $html = '<meta charset="UTF-8"><style>body{font-family:DejaVu Sans,sans-serif;font-size:12px}h2{text-align:center}table{border-collapse:collapse;width:100%;margin-top:12px}th,td{border:1px solid #999;padding:8px;text-align:left}</style>';
            $html .= '<h2>PHIẾU BÁO ĐIỂM TUYỂN SINH LỚP 10</h2>';
            $html .= '<p><strong>Kỳ thi:</strong> ' . htmlspecialchars($ts['tenKyThi']) . '</p>';
            $html .= '<table>';
            $html .= '<tr><th>Số báo danh</th><td>' . htmlspecialchars((string)$ts['soBaoDanh']) . '</td></tr>';
            $html .= '<tr><th>Họ và tên</th><td>' . htmlspecialchars($ts['hoTen']) . '</td></tr>';
            $html .= '<tr><th>Ngày sinh</th><td>' . htmlspecialchars(date('d/m/Y', strtotime($ts['ngaySinh']))) . '</td></tr>';
            $html .= '<tr><th>Trường THCS</th><td>' . htmlspecialchars($ts['tenTruongTHCS']) . '</td></tr>';
            foreach ($data['diemThi'] as $d) {
                $scoreLabel = number_format((float)$d['diemHieuLuc'], 2);
                if (($d['trangThaiPhucKhao'] ?? '') === 'Đã cập nhật' && (float)$d['diemPhucKhao'] !== (float)$d['diemBanDau']) {
                    $scoreLabel .= ' (Phúc khảo từ ' . number_format((float)$d['diemBanDau'], 2) . ')';
                }
                $html .= '<tr><th>Môn ' . htmlspecialchars($d['tenMon']) . '</th><td>' . htmlspecialchars($scoreLabel) . '</td></tr>';
            }
            $html .= '<tr><th>Điểm ưu tiên</th><td>' . number_format((float)($xt['diemUuTien'] ?? 0), 2) . '</td></tr>';
            $html .= '<tr><th>Tổng điểm xét tuyển</th><td><strong>' . number_format((float)($tt['tongDiemXetTuyen'] ?? 0), 2) . '</strong></td></tr>';
            $html .= '<tr><th>Kết quả xét tuyển</th><td>' . htmlspecialchars((string)($tt['ketQua'] ?? '')) . '</td></tr>';
            if (!empty($tt['tenTruongTrungTuyen'])) {
                $html .= '<tr><th>Trường trúng tuyển</th><td>' . htmlspecialchars($tt['tenTruongTrungTuyen']) . ' (NV' . (int)$tt['nguyenVongTrungTuyen'] . ')</td></tr>';
            }
            if ($nh) {
                $html .= '<tr><th>Trạng thái nhập học</th><td>' . htmlspecialchars($nh['trangThaiNhapHoc']) . '</td></tr>';
            }
            $html .= '</table>';

            $dompdf = new \Dompdf\Dompdf();
            $dompdf->loadHtml($html, 'UTF-8');
            $dompdf->setPaper('A4');
            $dompdf->render();
            $dompdf->stream($fileName, ['Attachment' => true]);
            exit;
        }

        // Fallback thuần PHP tạo file PDF 1.4 hợp lệ
        $lines = [
            ['text' => 'SO GIAO DUC VA DAO TAO', 'bold' => true, 'size' => 12, 'x' => 52, 'gap' => 18],
            ['text' => 'PHIEU BAO DIEM VA KET QUA TUYEN SINH LOP 10', 'bold' => true, 'size' => 14, 'x' => 52, 'gap' => 24],
            ['text' => 'Ky thi: ' . $ts['tenKyThi'], 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 22],
            ['text' => '-----------------------------------------------------------------------', 'bold' => false, 'size' => 10, 'x' => 52, 'gap' => 16],
            ['text' => 'So bao danh       : ' . ($ts['soBaoDanh'] ?: '--'), 'bold' => true, 'size' => 11, 'x' => 52, 'gap' => 18],
            ['text' => 'Ho va ten         : ' . $ts['hoTen'], 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 18],
            ['text' => 'Ngay sinh         : ' . date('d/m/Y', strtotime($ts['ngaySinh'])), 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 18],
            ['text' => 'Truong THCS       : ' . $ts['tenTruongTHCS'], 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 22],
            ['text' => 'BANG DIEM CHI TIET', 'bold' => true, 'size' => 12, 'x' => 52, 'gap' => 18],
        ];
        foreach ($data['diemThi'] as $d) {
            $txt = sprintf('  - %-22s: %s', m4RemoveVietnameseAccents($d['tenMon']), number_format((float)$d['diemHieuLuc'], 2));
            if (($d['trangThaiPhucKhao'] ?? '') === 'Đã cập nhật' && (float)$d['diemPhucKhao'] !== (float)$d['diemBanDau']) {
                $txt .= ' (Phuc khao tu ' . number_format((float)$d['diemBanDau'], 2) . ')';
            }
            $lines[] = ['text' => $txt, 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 17];
        }
        $lines[] = ['text' => '  - Diem uu tien          : ' . number_format((float)($xt['diemUuTien'] ?? 0), 2), 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 18];
        $lines[] = ['text' => '  - Tong diem xet tuyen   : ' . number_format((float)($tt['tongDiemXetTuyen'] ?? 0), 2), 'bold' => true, 'size' => 12, 'x' => 52, 'gap' => 24];
        $lines[] = ['text' => 'KET QUA TUYEN SINH', 'bold' => true, 'size' => 12, 'x' => 52, 'gap' => 18];
        $lines[] = ['text' => '  - Ket qua               : ' . ($tt['ketQua'] ?? '--'), 'bold' => true, 'size' => 11, 'x' => 52, 'gap' => 18];
        if (!empty($tt['tenTruongTrungTuyen'])) {
            $lines[] = ['text' => '  - Truong trung tuyen    : ' . $tt['tenTruongTrungTuyen'], 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 18];
            $lines[] = ['text' => '  - Nguyen vong           : NV' . (int)$tt['nguyenVongTrungTuyen'], 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 18];
        }
        if ($nh) {
            $lines[] = ['text' => '  - Trang thai nhap hoc   : ' . $nh['trangThaiNhapHoc'], 'bold' => false, 'size' => 11, 'x' => 52, 'gap' => 18];
        }
        $lines[] = ['text' => '-----------------------------------------------------------------------', 'bold' => false, 'size' => 10, 'x' => 52, 'gap' => 18];
        $lines[] = ['text' => 'Ngay xuat phieu: ' . date('d/m/Y H:i:s'), 'bold' => false, 'size' => 10, 'x' => 52, 'gap' => 16];

        $pdfBin = m4BuildPurePdf($lines);
        header('Content-Type: application/pdf');
        header('Content-Disposition: attachment; filename="' . $fileName . '"');
        header('Content-Length: ' . strlen($pdfBin));
        echo $pdfBin;
        exit;
    }
}

/* ============================================================================
 * CONTROL 3: Ctrl_CapNhat (Use Case: Cập nhật điểm thi)
 * ============================================================================ */
class Ctrl_CapNhat
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layDanhSachKyThi(): array
    {
        return $this->db->query(
            "SELECT DISTINCT kt.maKyThi, kt.tenKyThi, kt.trangThai, kt.ngayBatDau
             FROM KY_THI kt
             JOIN HO_SO_DU_THI hs ON hs.maKyThi = kt.maKyThi
             JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
             JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo
             ORDER BY CASE WHEN kt.trangThai IN ('Đang mở', 'Đang chuẩn bị', 'Đang diễn ra', 'Đang xét tuyển') THEN 0 ELSE 1 END,
                      kt.ngayBatDau DESC, kt.maKyThi DESC"
        )->fetchAll();
    }

    public function layDanhSachDiemThi(string $maKyThi = ''): array
    {
        $stmt = $this->db->prepare(
            "SELECT DISTINCT dd.maDiaDiem, dd.tenDiaDiem, dd.diaChi
             FROM DIA_DIEM_THI dd
             JOIN PHONG_THI pt ON pt.maDiaDiem = dd.maDiaDiem
             JOIN TUI_BAI_THI t ON t.maPhong = pt.maPhong
             LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
             LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
             LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
             WHERE (? = '' OR COALESCE(t.maKyThi, hs.maKyThi) = ?)
             ORDER BY dd.maDiaDiem ASC"
        );
        $stmt->execute([$maKyThi, $maKyThi]);
        return $stmt->fetchAll();
    }

    public function layDanhSachMonThi(string $maDiaDiem, string $maKyThi = ''): array
    {
        if ($maDiaDiem === '') {
            return [];
        }
        $stmt = $this->db->prepare(
            "SELECT DISTINCT m.maMon, m.tenMon
             FROM TUI_BAI_THI t
             JOIN PHONG_THI pt ON pt.maPhong = t.maPhong
             JOIN MON_THI m ON m.maMon = t.maMon
             LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
             LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
             LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
             WHERE pt.maDiaDiem = ?
               AND (? = '' OR COALESCE(t.maKyThi, hs.maKyThi) = ?)
             ORDER BY FIELD(m.maMon, 'MON_TOAN', 'MON_VAN', 'MON_ANH', 'MON_CHUYEN'), m.tenMon"
        );
        $stmt->execute([$maDiaDiem, $maKyThi, $maKyThi]);
        return $stmt->fetchAll();
    }

    public function layDanhSachTuiBai(string $maDiaDiem, string $maMon, string $maKyThi = ''): array
    {
        if ($maDiaDiem === '' || $maMon === '') {
            return [];
        }
        $stmt = $this->db->prepare(
            "SELECT t.maTuiBaiThi, t.maBi, t.trangThai, pt.tenPhong,
                    COUNT(DISTINCT bt.maBaiThi) AS soBai,
                    COUNT(DISTINCT dt.maDiemThi) AS soDaNhap,
                    SUM(CASE WHEN dt.trangThai = 'Đã chốt' THEN 1 ELSE 0 END) AS soDaChot
             FROM TUI_BAI_THI t
             JOIN PHONG_THI pt ON pt.maPhong = t.maPhong
             LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
             LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
             LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
             LEFT JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
             WHERE pt.maDiaDiem = ? AND t.maMon = ?
               AND (? = '' OR COALESCE(t.maKyThi, hs.maKyThi) = ?)
             GROUP BY t.maTuiBaiThi, t.maBi, t.trangThai, pt.tenPhong
             ORDER BY t.maTuiBaiThi ASC"
        );
        $stmt->execute([$maDiaDiem, $maMon, $maKyThi, $maKyThi]);
        return $stmt->fetchAll();
    }

    public function layThongTinCapNhat(string $maTuiBaiThi, bool $lock = false): array
    {
        if ($maTuiBaiThi === '') {
            return [];
        }
        $sql = "SELECT bt.maBaiThi, bt.maPhach, bt.trangThai AS trangThaiBaiThi,
                       t.maTuiBaiThi, t.maBi, t.trangThai AS trangThaiTui, t.maKyThi,
                       kt.tenKyThi,
                       pt.maPhong, pt.tenPhong, dd.maDiaDiem, dd.tenDiaDiem,
                       m.maMon, m.tenMon,
                       dt.maDiemThi, dt.diem, dt.trangThai AS trangThaiDiem,
                       dt.nguoiCapNhat, dt.thoiGianCapNhat, dt.thoiGianChot
                FROM BAI_THI bt
                JOIN TUI_BAI_THI t ON t.maTuiBaiThi = bt.maTuiBaiThi
                LEFT JOIN KY_THI kt ON kt.maKyThi = t.maKyThi
                JOIN PHONG_THI pt ON pt.maPhong = t.maPhong
                JOIN DIA_DIEM_THI dd ON dd.maDiaDiem = pt.maDiaDiem
                JOIN MON_THI m ON m.maMon = bt.maMon
                LEFT JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
                WHERE bt.maTuiBaiThi = ?
                ORDER BY COALESCE(bt.maPhach, bt.maBaiThi) ASC";
        if ($lock) {
            $sql .= " FOR UPDATE";
        }
        $stmt = $this->db->prepare($sql);
        $stmt->execute([$maTuiBaiThi]);
        $rows = $stmt->fetchAll();
        return array_column($rows, null, 'maBaiThi');
    }

    public function kiemTraDiem(string $scoreRaw): bool
    {
        $scoreRaw = str_replace(',', '.', trim($scoreRaw));
        if (!preg_match('/^\d{1,2}(\.\d{1,2})?$/D', $scoreRaw)) {
            return false;
        }
        $val = (float)$scoreRaw;
        return $val >= 0.0 && $val <= 10.0;
    }

    public function kiemTraMaPhach(array $rows, array $papersByBaiThi): array
    {
        $byPhach = [];
        foreach ($papersByBaiThi as $p) {
            if (!empty($p['maPhach'])) {
                $byPhach[strtoupper(trim($p['maPhach']))] = $p;
            }
        }

        $counts = [];
        foreach ($rows as $r) {
            $mp = strtoupper(trim((string)($r['mp'] ?? '')));
            if ($mp !== '') {
                $counts[$mp] = ($counts[$mp] ?? 0) + 1;
            }
        }

        $out = [];
        $seen = [];
        foreach ($rows as $r) {
            $mpRaw = trim((string)($r['mp'] ?? ''));
            $mpKey = strtoupper($mpRaw);
            $scoreNorm = str_replace(',', '.', trim((string)($r['score'] ?? '')));
            $paper = $byPhach[$mpKey] ?? null;
            $errs = [];

            if ($mpRaw === '') {
                $errs[] = 'Thiếu mã phách';
            } elseif (!$paper) {
                $errs[] = 'Mã phách không tồn tại trong túi bài';
            }
            if ($mpKey !== '' && ($counts[$mpKey] ?? 0) > 1) {
                $errs[] = 'Mã phách bị trùng trong file';
            }
            if (!$this->kiemTraDiem($scoreNorm)) {
                $errs[] = 'Điểm không hợp lệ (0–10, tối đa 2 chữ số thập phân)';
            }
            if ($paper && ($paper['trangThaiDiem'] ?? '') === 'Đã chốt') {
                $errs[] = 'Điểm đã chốt, không được phép sửa';
            }

            if ($paper) {
                $seen[$paper['maBaiThi']] = true;
            }

            $out[] = [
                'maBaiThi' => $paper['maBaiThi'] ?? '',
                'mp'       => $mpRaw,
                'score'    => $scoreNorm,
                'error'    => implode('; ', $errs),
            ];
        }

        foreach ($papersByBaiThi as $id => $p) {
            if (!isset($seen[$id])) {
                $errs = [];
                if (empty($p['maPhach'])) {
                    $errs[] = 'Bài thi chưa được làm phách trên hệ thống';
                } else {
                    $errs[] = 'Thiếu điểm trong file tải lên';
                }
                $out[] = [
                    'maBaiThi' => $id,
                    'mp'       => (string)($p['maPhach'] ?? '--'),
                    'score'    => '',
                    'error'    => implode('; ', $errs),
                ];
            }
        }

        return $out;
    }

    public function docVaKiemTraFile(array $file, array $papersByBaiThi): array
    {
        if (!$papersByBaiThi) {
            throw new RuntimeException('Vui lòng chọn Điểm thi, Môn thi và Túi bài trước khi tải file.');
        }
        $rawRows = m4ReadSpreadsheet($file);
        $header = array_map('m4NormalizeHeaderKey', $rawRows[0]);
        $colPhach = array_search('maphach', $header, true);
        $colDiem = array_search('diem', $header, true);
        if ($colPhach === false || $colDiem === false) {
            throw new RuntimeException('File không đúng định dạng mẫu (yêu cầu cột: maPhach, diem).');
        }

        $parsed = [];
        for ($i = 1, $n = count($rawRows); $i < $n; $i++) {
            $r = $rawRows[$i];
            $parsed[] = [
                'mp'    => trim((string)($r[$colPhach] ?? '')),
                'score' => trim((string)($r[$colDiem] ?? '')),
            ];
            if (count($parsed) > 10000) {
                throw new RuntimeException('File vượt quá giới hạn số dòng cho phép.');
            }
        }
        if (!$parsed) {
            throw new RuntimeException('File không có dữ liệu điểm.');
        }

        return $this->kiemTraMaPhach($parsed, $papersByBaiThi);
    }

    public function capNhatDiemThi(array $previewRows, string $maTuiBaiThi, string $actorId): int
    {
        if ($maTuiBaiThi === '' || !$previewRows) {
            throw new RuntimeException('Không có dữ liệu điểm hợp lệ để lưu.');
        }

        try {
            $this->db->beginTransaction();

            $papers = $this->layThongTinCapNhat($maTuiBaiThi, true);
            if (!$papers) {
                throw new RuntimeException('Không tìm thấy danh sách bài thi của túi bài đã chọn.');
            }

            $simpleRows = array_map(
                static fn($r) => ['mp' => $r['mp'], 'score' => $r['score']],
                $previewRows
            );
            $checked = $this->kiemTraMaPhach($simpleRows, $papers);
            $bad = array_filter($checked, static fn($r) => $r['error'] !== '');
            if ($bad) {
                throw new RuntimeException('Dữ liệu điểm vẫn còn lỗi, không thể lưu vào hệ thống.');
            }

            $updDiem = $this->db->prepare(
                "UPDATE DIEM_THI
                 SET diem = ?, trangThai = 'Đã cập nhật điểm', nguoiCapNhat = ?, thoiGianCapNhat = NOW()
                 WHERE maDiemThi = ?"
            );
            $insDiem = $this->db->prepare(
                "INSERT INTO DIEM_THI (maDiemThi, maBaiThi, diem, trangThai, nguoiCapNhat, thoiGianCapNhat)
                 VALUES (?, ?, ?, 'Đã cập nhật điểm', ?, NOW())"
            );
            $updBai = $this->db->prepare(
                "UPDATE BAI_THI SET trangThai = 'Đã cập nhật điểm' WHERE maBaiThi = ?"
            );

            $count = 0;
            foreach ($checked as $r) {
                $maBaiThi = $r['maBaiThi'];
                $paper = $papers[$maBaiThi];
                $scoreVal = number_format((float)$r['score'], 2, '.', '');
                if (!empty($paper['maDiemThi'])) {
                    $updDiem->execute([$scoreVal, $actorId, $paper['maDiemThi']]);
                } else {
                    $maDiemThi = m4GenerateShortId('DT');
                    $insDiem->execute([$maDiemThi, $maBaiThi, $scoreVal, $actorId]);
                }
                $updBai->execute([$maBaiThi]);
                $count++;
            }

            m4Log(
                $this->db,
                $actorId,
                'CAP_NHAT_DIEM_THI',
                "Cập nhật điểm thi túi bài {$maTuiBaiThi} ({$count} bài thi)",
                'DIEM_THI',
                $maTuiBaiThi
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

    public function chotDiemTuiBai(string $maTuiBaiThi, string $actorId): int
    {
        if ($maTuiBaiThi === '') {
            throw new RuntimeException('Vui lòng chọn túi bài cần chốt điểm.');
        }

        try {
            $this->db->beginTransaction();

            $papers = $this->layThongTinCapNhat($maTuiBaiThi, true);
            if (!$papers) {
                throw new RuntimeException('Không tìm thấy túi bài thi.');
            }
            foreach ($papers as $p) {
                if (empty($p['maDiemThi'])) {
                    throw new RuntimeException('Túi bài vẫn còn bài thi chưa được nhập điểm, chưa thể chốt.');
                }
            }

            $stmtChot = $this->db->prepare(
                "UPDATE DIEM_THI dt
                 JOIN BAI_THI bt ON bt.maBaiThi = dt.maBaiThi
                 SET dt.trangThai = 'Đã chốt',
                     dt.thoiGianChot = COALESCE(dt.thoiGianChot, NOW())
                 WHERE bt.maTuiBaiThi = ? AND dt.trangThai <> 'Đã chốt'"
            );
            $stmtChot->execute([$maTuiBaiThi]);

            $this->db->prepare("UPDATE BAI_THI SET trangThai = 'Đã chấm' WHERE maTuiBaiThi = ?")->execute([$maTuiBaiThi]);
            $this->db->prepare("UPDATE TUI_BAI_THI SET trangThai = 'Đã chấm xong' WHERE maTuiBaiThi = ?")->execute([$maTuiBaiThi]);

            $count = count($papers);
            m4Log(
                $this->db,
                $actorId,
                'CHOT_DIEM_THI',
                "Chốt điểm chính thức túi bài {$maTuiBaiThi} ({$count} bài thi)",
                'DIEM_THI',
                $maTuiBaiThi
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
}

/* ============================================================================
 * CONTROL 4: Ctrl_CapNhatDiemPhucKhao (Use Case: Cập nhật điểm phúc khảo)
 * ============================================================================ */
class Ctrl_CapNhatDiemPhucKhao
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layDanhSachKyThi(): array
    {
        return $this->db->query(
            "SELECT DISTINCT kt.maKyThi, kt.tenKyThi, kt.trangThai, kt.ngayBatDau
             FROM KY_THI kt
             JOIN HO_SO_DU_THI hs ON hs.maKyThi = kt.maKyThi
             JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
             JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo
             JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
             ORDER BY CASE WHEN kt.trangThai IN ('Đang xét tuyển', 'Đang diễn ra', 'Đang mở') THEN 0 ELSE 1 END,
                      kt.ngayBatDau DESC, kt.maKyThi DESC"
        )->fetchAll();
    }

    public function layDanhSachDiemThi(string $maKyThi = ''): array
    {
        $stmt = $this->db->prepare(
            "SELECT DISTINCT dd.maDiaDiem, dd.tenDiaDiem, dd.diaChi
             FROM DIA_DIEM_THI dd
             JOIN PHONG_THI pt ON pt.maDiaDiem = dd.maDiaDiem
             JOIN TUI_BAI_THI t ON t.maPhong = pt.maPhong
             JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
             JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
             JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
             JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
             WHERE (? = '' OR COALESCE(t.maKyThi, hs.maKyThi) = ?)
             ORDER BY dd.maDiaDiem ASC"
        );
        $stmt->execute([$maKyThi, $maKyThi]);
        return $stmt->fetchAll();
    }

    public function layDanhSachMonThi(string $maDiaDiem, string $maKyThi = ''): array
    {
        if ($maDiaDiem === '') {
            return [];
        }
        $stmt = $this->db->prepare(
            "SELECT DISTINCT m.maMon, m.tenMon
             FROM TUI_BAI_THI t
             JOIN PHONG_THI pt ON pt.maPhong = t.maPhong
             JOIN MON_THI m ON m.maMon = t.maMon
             JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
             JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
             JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
             JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
             WHERE pt.maDiaDiem = ?
               AND (? = '' OR COALESCE(t.maKyThi, hs.maKyThi) = ?)
             ORDER BY FIELD(m.maMon, 'MON_TOAN', 'MON_VAN', 'MON_ANH', 'MON_CHUYEN'), m.tenMon"
        );
        $stmt->execute([$maDiaDiem, $maKyThi, $maKyThi]);
        return $stmt->fetchAll();
    }

    public function layDanhSachTuiBai(string $maDiaDiem, string $maMon, string $maKyThi = ''): array
    {
        if ($maDiaDiem === '' || $maMon === '') {
            return [];
        }
        $stmt = $this->db->prepare(
            "SELECT t.maTuiBaiThi, t.maBi, pt.tenPhong,
                    COUNT(DISTINCT dt.maDiemThi) AS soBaiCoDiem,
                    SUM(CASE WHEN dpk.trangThai = 'Đã cập nhật' THEN 1 ELSE 0 END) AS soDaPhucKhao
             FROM TUI_BAI_THI t
             JOIN PHONG_THI pt ON pt.maPhong = t.maPhong
             JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
             JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
             JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
             JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
             LEFT JOIN DIEM_PHUC_KHAO dpk ON dpk.maDiemThi = dt.maDiemThi
             WHERE pt.maDiaDiem = ? AND t.maMon = ?
               AND (? = '' OR COALESCE(t.maKyThi, hs.maKyThi) = ?)
             GROUP BY t.maTuiBaiThi, t.maBi, pt.tenPhong
             ORDER BY t.maTuiBaiThi ASC"
        );
        $stmt->execute([$maDiaDiem, $maMon, $maKyThi, $maKyThi]);
        return $stmt->fetchAll();
    }

    public function layThongTinCapNhat(string $maTuiBaiThi, bool $lock = false): array
    {
        if ($maTuiBaiThi === '') {
            return [];
        }
        $sql = "SELECT bt.maBaiThi, bt.maPhach,
                       t.maTuiBaiThi, t.maBi, t.maKyThi,
                       kt.tenKyThi,
                       pt.maPhong, pt.tenPhong, dd.maDiaDiem, dd.tenDiaDiem,
                       m.maMon, m.tenMon,
                       dt.maDiemThi, dt.diem AS diemThiGoc, dt.trangThai AS trangThaiDiem,
                       dpk.maDiemPhucKhao,
                       COALESCE(dpk.diemBanDau, dt.diem) AS diemBanDau,
                       dpk.diemPhucKhao,
                       dpk.bienBanGiaiTrinh,
                       COALESCE(dpk.trangThai, 'Chờ cập nhật') AS trangThaiPhucKhao,
                       dpk.nguoiThucHien, dpk.thoiGianCapNhat
                FROM BAI_THI bt
                JOIN TUI_BAI_THI t ON t.maTuiBaiThi = bt.maTuiBaiThi
                LEFT JOIN KY_THI kt ON kt.maKyThi = t.maKyThi
                JOIN PHONG_THI pt ON pt.maPhong = t.maPhong
                JOIN DIA_DIEM_THI dd ON dd.maDiaDiem = pt.maDiaDiem
                JOIN MON_THI m ON m.maMon = bt.maMon
                JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
                LEFT JOIN DIEM_PHUC_KHAO dpk ON dpk.maDiemThi = dt.maDiemThi
                WHERE bt.maTuiBaiThi = ?
                ORDER BY COALESCE(bt.maPhach, bt.maBaiThi) ASC";
        if ($lock) {
            $sql .= " FOR UPDATE";
        }
        $stmt = $this->db->prepare($sql);
        $stmt->execute([$maTuiBaiThi]);
        $rows = $stmt->fetchAll();
        return array_column($rows, null, 'maBaiThi');
    }

    public function kiemTraDuLieu(array $rows, array $papersByBaiThi): array
    {
        $byPhach = [];
        foreach ($papersByBaiThi as $p) {
            if (!empty($p['maPhach'])) {
                $byPhach[strtoupper(trim($p['maPhach']))] = $p;
            }
        }

        $countId = [];
        $countMp = [];
        foreach ($rows as $r) {
            $idKey = strtoupper(trim((string)($r['id'] ?? '')));
            $mpKey = strtoupper(trim((string)($r['mp'] ?? '')));
            if ($idKey !== '') {
                $countId[$idKey] = ($countId[$idKey] ?? 0) + 1;
            }
            if ($mpKey !== '') {
                $countMp[$mpKey] = ($countMp[$mpKey] ?? 0) + 1;
            }
        }

        $out = [];
        foreach ($rows as $r) {
            $idRaw = trim((string)($r['id'] ?? ''));
            $mpRaw = trim((string)($r['mp'] ?? ''));
            $scoreNorm = str_replace(',', '.', trim((string)($r['score'] ?? '')));
            $noteRaw = trim((string)($r['note'] ?? ''));

            $idKey = strtoupper($idRaw);
            $mpKey = strtoupper($mpRaw);

            $paperById = null;
            foreach ($papersByBaiThi as $k => $p) {
                if (strtoupper($k) === $idKey) {
                    $paperById = $p;
                    break;
                }
            }
            $paperByMp = $byPhach[$mpKey] ?? null;
            $paper = $paperByMp ?? $paperById;

            $errs = [];
            if ($idRaw === '' || $mpRaw === '') {
                $errs[] = 'Thiếu mã bài thi hoặc mã phách';
            }
            if ($idKey !== '' && ($countId[$idKey] ?? 0) > 1) {
                $errs[] = 'Mã bài thi bị trùng trong file';
            }
            if ($mpKey !== '' && ($countMp[$mpKey] ?? 0) > 1) {
                $errs[] = 'Mã phách bị trùng trong file';
            }
            if ($mpRaw !== '' && !$paperByMp) {
                $errs[] = 'Mã phách không khớp túi bài đã chọn';
            }
            if ($paperByMp && strtoupper($paperByMp['maBaiThi']) !== $idKey) {
                $errs[] = 'Mã bài thi không khớp với mã phách trên hệ thống';
            } elseif ($mpRaw === '' && $idRaw !== '' && !$paperById) {
                $errs[] = 'Mã bài thi không tồn tại trong túi bài';
            }

            $validScore = preg_match('/^\d{1,2}(\.\d{1,2})?$/D', $scoreNorm) && (float)$scoreNorm <= 10.0;
            if (!$validScore) {
                $errs[] = 'Điểm phúc khảo không hợp lệ (0–10)';
            }

            if ($paper && ($paper['trangThaiPhucKhao'] ?? '') === 'Đã cập nhật') {
                $errs[] = 'Bài thi đã cập nhật phúc khảo trước đó';
            }

            if ($paper && $validScore && (float)$scoreNorm !== (float)$paper['diemBanDau'] && $noteRaw === '') {
                $errs[] = 'Thiếu biên bản giải trình (điểm thay đổi)';
            }
            if (mb_strlen($noteRaw, 'UTF-8') > 255) {
                $errs[] = 'Biên bản giải trình vượt quá 255 ký tự';
            }

            $out[] = [
                'id'        => $paper ? $paper['maBaiThi'] : $idRaw,
                'mp'        => $mpRaw,
                'diemBanDau'=> $paper['diemBanDau'] ?? '--',
                'score'     => $scoreNorm,
                'note'      => $noteRaw,
                'error'     => implode('; ', $errs),
            ];
        }

        return $out;
    }

    public function docVaKiemTraFile(array $file, array $papersByBaiThi): array
    {
        if (!$papersByBaiThi) {
            throw new RuntimeException('Vui lòng chọn Điểm thi, Môn thi và Túi bài trước khi tải file phúc khảo.');
        }
        $rawRows = m4ReadSpreadsheet($file);
        $header = array_map('m4NormalizeHeaderKey', $rawRows[0]);

        $colId = array_search('mabaithi', $header, true);
        $colMp = array_search('maphach', $header, true);
        $colScore = array_search('diemphuckhao', $header, true);
        $colNote = array_search('bienbangiaitrinh', $header, true);
        if ($colId === false || $colMp === false || $colScore === false || $colNote === false) {
            throw new RuntimeException('Không thể đọc file hoặc sai định dạng mẫu (yêu cầu cột: maBaiThi, maPhach, diemPhucKhao, bienBanGiaiTrinh).');
        }

        $parsed = [];
        for ($i = 1, $n = count($rawRows); $i < $n; $i++) {
            $r = $rawRows[$i];
            $parsed[] = [
                'id'    => trim((string)($r[$colId] ?? '')),
                'mp'    => trim((string)($r[$colMp] ?? '')),
                'score' => trim((string)($r[$colScore] ?? '')),
                'note'  => trim((string)($r[$colNote] ?? '')),
            ];
            if (count($parsed) > 10000) {
                throw new RuntimeException('File vượt quá giới hạn số dòng cho phép.');
            }
        }
        if (!$parsed) {
            throw new RuntimeException('File điểm phúc khảo không có dữ liệu.');
        }

        return $this->kiemTraDuLieu($parsed, $papersByBaiThi);
    }

    public function capNhatDiemPhucKhao(array $previewRows, string $maTuiBaiThi, string $actorId): int
    {
        if ($maTuiBaiThi === '' || !$previewRows) {
            throw new RuntimeException('Không có dữ liệu điểm phúc khảo để lưu.');
        }

        try {
            $this->db->beginTransaction();

            $papers = $this->layThongTinCapNhat($maTuiBaiThi, true);
            if (!$papers) {
                throw new RuntimeException('Không tìm thấy dữ liệu bài thi trong túi bài đã chọn.');
            }

            $simpleRows = array_map(
                static fn($r) => [
                    'id'    => $r['id'],
                    'mp'    => $r['mp'],
                    'score' => $r['score'],
                    'note'  => $r['note'],
                ],
                $previewRows
            );
            $checked = $this->kiemTraDuLieu($simpleRows, $papers);
            $bad = array_filter($checked, static fn($r) => $r['error'] !== '');
            if ($bad) {
                throw new RuntimeException('Dữ liệu phúc khảo còn lỗi, không thể lưu vào hệ thống.');
            }

            $ins = $this->db->prepare(
                "INSERT INTO DIEM_PHUC_KHAO
                    (maDiemPhucKhao, maDiemThi, diemBanDau, diemPhucKhao, trangThai, nguoiThucHien, thoiGianCapNhat, bienBanGiaiTrinh)
                 VALUES (?, ?, ?, ?, 'Đã cập nhật', ?, NOW(), ?)"
            );
            $upd = $this->db->prepare(
                "UPDATE DIEM_PHUC_KHAO
                 SET diemBanDau = ?, diemPhucKhao = ?, trangThai = 'Đã cập nhật',
                     nguoiThucHien = ?, thoiGianCapNhat = NOW(), bienBanGiaiTrinh = ?
                 WHERE maDiemPhucKhao = ?"
            );

            $count = 0;
            foreach ($checked as $r) {
                $paper = $papers[$r['id']];
                $diemBanDau = number_format((float)$paper['diemThiGoc'], 2, '.', '');
                $diemPK = number_format((float)$r['score'], 2, '.', '');
                $note = $r['note'] !== '' ? $r['note'] : null;

                if (!empty($paper['maDiemPhucKhao'])) {
                    $upd->execute([$diemBanDau, $diemPK, $actorId, $note, $paper['maDiemPhucKhao']]);
                } else {
                    $maPK = m4GenerateShortId('PK');
                    $ins->execute([$maPK, $paper['maDiemThi'], $diemBanDau, $diemPK, $actorId, $note]);
                }
                $count++;
            }

            m4Log(
                $this->db,
                $actorId,
                'CAP_NHAT_DIEM_PHUC_KHAO',
                "Cập nhật điểm phúc khảo túi bài {$maTuiBaiThi} ({$count} bài thi)",
                'DIEM_PHUC_KHAO',
                $maTuiBaiThi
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
}
