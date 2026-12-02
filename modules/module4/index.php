
<?php
$currentPage = 'module4';
$pageTitle = 'Điểm & Phúc khảo';

require_once __DIR__ . '/../../includes/config.php';

// ==================================================
// 1. CÁC HÀM HỖ TRỢ
// ==================================================

function e4($v) {
    return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8');
}

function p4($a, $k) {
    return is_string($a[$k] ?? null) ? trim($a[$k]) : '';
}

function u4($a = []) {
    global $baseUrl;

    return $baseUrl . 'modules/module4/index.php'
        . ($a ? '?' . http_build_query($a) : '');
}

function q4($db, $sql, $args = []) {
    $s = $db->prepare($sql);
    $s->execute($args);
    return $s;
}

function done4($msg, $args) {
    $_SESSION['m4_flash'] = $msg;

    header('Location: ' . u4($args));
    exit;
}

function token4() {
    echo '<input type="hidden" name="token" value="'
        . e4($_SESSION['m4_token']) . '">';
}

function log4($db, $uid, $uc, $action, $detail) {

    $sql = "INSERT INTO M4_NHAT_KY
            (maNguoiDung, useCase, thaoTac, noiDung)
            VALUES (?, ?, ?, ?)";

    q4($db, $sql, [$uid, $uc, $action, $detail]);
}

function table4($headers, $rows) {

    echo '<table class="m4-table"><thead><tr>';

    foreach ($headers as $h) {
        echo '<th>' . e4($h) . '</th>';
    }

    echo '</tr></thead><tbody>';

    foreach ($rows as $r) {

        echo '<tr>';

        foreach ($r as $v) {
            echo '<td>' . e4($v) . '</td>';
        }

        echo '</tr>';
    }

    if (!$rows) {
        echo '<tr><td colspan="' . count($headers) . '">
                Chưa có dữ liệu.
              </td></tr>';
    }

    echo '</tbody></table>';
}

// ==================================================
// 2. DANH SÁCH CHỨC NĂNG MODULE 4
// ==================================================

$titles = [
    'phanquyen' => 'Phân quyền người dùng',
    'tracuu' => 'Tra cứu điểm thi & kết quả',
    'diemthi' => 'Cập nhật điểm thi',
    'phuckhao' => 'Cập nhật điểm phúc khảo'
];

$roles = [
    'admin' => 'Quản trị viên',
    'hdt' => 'Hội đồng thi',
    'hdpk' => 'Hội đồng phúc khảo',
    'thisinh' => 'Thí sinh',
    'none' => 'Chưa phân quyền'
];

$rights = [
    'admin' => [
        'phanquyen',
        'diemthi',
        'phuckhao'
    ],

    'hdt' => ['diemthi'],

    'hdpk' => ['phuckhao'],

    'thisinh' => ['tracuu'],

    'none' => []
];

$uc = p4($_GET, 'uc');

if ($uc !== '' && !isset($titles[$uc])) {
    header('Location: ' . u4());
    exit;
}

// ==================================================
// 3. LẤY TÀI KHOẢN ĐANG ĐĂNG NHẬP
// ==================================================

$uid = (string)($_SESSION['maNguoiDung'] ?? '');

$baseRole = (string)($_SESSION['vaiTro'] ?? '');

$_SESSION['m4_token'] =
    $_SESSION['m4_token'] ?? bin2hex(random_bytes(32));

$_SESSION['m4_chung_preview'] =
    $_SESSION['m4_chung_preview'] ?? [];

$msg = $_SESSION['m4_flash'] ?? '';

unset($_SESSION['m4_flash']);

$error = '';
$db = null;
$users = [];
$can = [];

// ==================================================
// 4. KẾT NỐI DATABASE CHUNG tuyen_sinh_10
// ==================================================

try {

    // Sử dụng kết nối database chung của nhóm

    $db = getDatabaseConnection();

    $main = $db;

    // Lấy quyền nghiệp vụ của Module 4

    $assigned = $db->query(
        "SELECT maNguoiDung, vaiTro
         FROM M4_PHAN_QUYEN"
    )->fetchAll(PDO::FETCH_KEY_PAIR);

    // Lấy tài khoản từ bảng NGUOI_DUNG chung

    $sql = "SELECT
                n.maNguoiDung,
                n.tenDangNhap,
                n.hoTen,
                n.trangThaiTaiKhoan,
                v.maVaiTro

            FROM NGUOI_DUNG n

            JOIN NGUOI_DUNG_VAI_TRO v
                ON v.maNguoiDung = n.maNguoiDung

            WHERE v.maVaiTro IN ('VT_SO', 'VT_TS')

            ORDER BY n.maNguoiDung";

    $accounts = $main->query($sql)->fetchAll();

    foreach ($accounts as $a) {

        $id = $a['maNguoiDung'];
        $r = $a['maVaiTro'];

        if (isset($users[$id]) && $r !== 'VT_SO') {
            continue;
        }

        $a['role'] = $r === 'VT_TS'
            ? 'thisinh'
            : ($assigned[$id] ?? 'none');

        $users[$id] = $a;
    }

    // Kiểm tra vai trò của tài khoản đang đăng nhập

    foreach ($accounts as $a) {

        if (
            $a['maNguoiDung'] === $uid
            && $a['maVaiTro'] === $baseRole
            && $a['trangThaiTaiKhoan'] === 'Hoạt động'
        ) {

            $role = $baseRole === 'VT_TS'
                ? 'thisinh'
                : ($assigned[$uid] ?? 'none');

            $can = $rights[$role] ?? [];

            break;
        }
    }

} catch (Throwable $ex) {

    error_log('Module4: ' . $ex->getMessage());

            $error = 'Không kết nối được database tuyen_sinh_10.
              Kiểm tra MySQL và import database/team_shared_schema_seed.sql.';
}

// Kiểm tra quyền thực hiện chức năng

$allowed = $db && in_array($uc, $can, true);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    if (
        !$allowed
        || !hash_equals(
            $_SESSION['m4_token'],
            p4($_POST, 'token')
        )
    ) {

        http_response_code(403);

        exit('Không có quyền hoặc phiên thao tác không hợp lệ.');
    }
}

if ($uc !== '' && !$allowed && !$error) {

    http_response_code(403);

    $error = 'Tài khoản hiện tại không có quyền
              thực hiện chức năng này.';
}

// ==================================================
// USE CASE 1: PHÂN QUYỀN NGƯỜI DÙNG
// ==================================================

$target = p4($_GET, 'mand');

if (
    $allowed
    && $uc === 'phanquyen'
    && isset($_POST['saveRole'])
) {

    $target = p4($_POST, 'mand');

    $new = p4($_POST, 'vaitro');

    if (
        $target === $uid
        || ($users[$target]['maVaiTro'] ?? '') !== 'VT_SO'
        || ($users[$target]['trangThaiTaiKhoan'] ?? '')
            !== 'Hoạt động'
        || !in_array(
            $new,
            ['admin', 'hdt', 'hdpk', 'none'],
            true
        )
    ) {

        $error = 'Người dùng hoặc vai trò không hợp lệ.';

    } else {

        try {

            $db->beginTransaction();

            $sql = "INSERT INTO M4_PHAN_QUYEN
                    (maNguoiDung, vaiTro)
                    VALUES (?, ?)

                    ON DUPLICATE KEY UPDATE
                    vaiTro = VALUES(vaiTro)";

            q4($db, $sql, [$target, $new]);

            // Ghi nhật ký phân quyền

            log4(
                $db,
                $uid,
                $uc,
                'Phân quyền',
                $target . ' → ' . $roles[$new]
            );

            $db->commit();

            done4(
                'Lưu phân quyền thành công.',
                ['uc' => $uc]
            );

        } catch (Throwable $ex) {

            if ($db->inTransaction()) {
                $db->rollBack();
            }

            error_log($ex->getMessage());

            $error = 'Không thể lưu phân quyền.';
        }
    }
}

// ==================================================
// USE CASE 2: TRA CỨU ĐIỂM THI VÀ KẾT QUẢ
// ==================================================

$result = null;
$scores = [];
$report = [];
$hasPdf = false;

if ($allowed && $uc === 'tracuu') {

    try {

        // Lấy thông tin thí sinh dựa trên tài khoản
        // đang đăng nhập trong hệ thống chung

        $sql = "SELECT
                    t.soBaoDanh,
                    t.hoTen,

                    DATE_FORMAT(
                        t.ngaySinh,
                        '%d/%m/%Y'
                    ) AS ngaySinh,

                    k.daCongBo,
                    k.diemUuTien,
                    k.truongTrungTuyen,
                    k.nguyenVong,
                    k.ketQua,
                    k.trangThaiNhapHoc

                FROM M4_THI_SINH t

                LEFT JOIN M4_KET_QUA k
                    ON k.soBaoDanh = t.soBaoDanh

                WHERE t.maNguoiDung = ?";

        $st = q4($db, $sql, [$uid])->fetch();

        if (!$st) {

            $error = 'Tài khoản chưa có dữ liệu
                      thí sinh trong Module 4.
                      Không thể tra cứu điểm của
                      tài khoản khác.';

        } elseif (!$st['daCongBo']) {

            $error = 'Điểm thi và kết quả tuyển sinh
                      chưa được công bố.';

        } else {

            // Lấy điểm từng môn đã công bố

            $sql = "SELECT
                        m.tenMon,
                        d.diem

                    FROM M4_DIEM_CONG_BO d

                    JOIN M4_MON_THI m
                        ON m.maMon = d.maMon

                    WHERE d.soBaoDanh = ?

                    ORDER BY FIELD(
                        m.maMon,
                        'TOAN',
                        'VAN',
                        'ANH'
                    )";

            $scores = q4(
                $db,
                $sql,
                [$st['soBaoDanh']]
            )->fetchAll(PDO::FETCH_KEY_PAIR);

            if (count($scores) !== 3) {

                $error = 'Dữ liệu điểm công bố chưa đầy đủ.';

            } else {

                $result = $st;

                $total = array_sum($scores)
                    + (float)$st['diemUuTien'];

                $report = [

                    'Số báo danh' => $st['soBaoDanh'],

                    'Họ tên' => $st['hoTen'],

                    'Ngày sinh' => $st['ngaySinh']

                ] + $scores + [

                    'Điểm ưu tiên' => $st['diemUuTien'],

                    'Tổng điểm xét tuyển' =>
                        number_format($total, 2),

                    'Kết quả' => $st['ketQua'],

                    'Trường trúng tuyển' =>
                        $st['truongTrungTuyen'],

                    'Nguyện vọng' =>
                        $st['nguyenVong']
                ];

                // Chỉ hiển thị trạng thái nhập học
                // khi đã có thông tin cập nhật

                if (!empty($st['trangThaiNhapHoc'])) {

                    $report['Trạng thái nhập học'] =
                        $st['trangThaiNhapHoc'];
                }
            }
        }

        // ==========================================
        // XUẤT PHIẾU BÁO ĐIỂM PDF
        // ==========================================

        $autoload = __DIR__
            . '/../../vendor/autoload.php';

        if (is_file($autoload)) {

            require_once $autoload;

            $hasPdf = class_exists('Dompdf\\Dompdf');
        }

        if (
            $result
            && $hasPdf
            && isset($_GET['pdf'])
        ) {

            $html = '
                <meta charset="UTF-8">

                <style>

                    body {
                        font-family: DejaVu Sans;
                        font-size: 12px;
                    }

                    h2 {
                        text-align: center;
                    }

                    td, th {
                        border: 1px solid #999;
                        padding: 8px;
                    }

                    table {
                        border-collapse: collapse;
                        width: 100%;
                    }

                </style>

                <h2>
                    PHIẾU BÁO ĐIỂM TUYỂN SINH LỚP 10
                </h2>

                <table>';

            foreach ($report as $k => $v) {

                $html .= '<tr><th>'
                    . e4($k)
                    . '</th><td>'
                    . e4($v)
                    . '</td></tr>';
            }

            $html .= '</table>';

            $pdf = new \Dompdf\Dompdf();

            $pdf->loadHtml($html, 'UTF-8');

            $pdf->setPaper('A4');

            $pdf->render();

            $pdf->stream(
                'PhieuBaoDiem-'
                . $result['soBaoDanh']
                . '.pdf',

                ['Attachment' => true]
            );

            exit;
        }

    } catch (Throwable $ex) {

        error_log($ex->getMessage());

        $error = 'Không thể tải kết quả.
                  Vui lòng kiểm tra CSDL.';
    }
}

// ==================================================
// USE CASE 3 VÀ 4:
// CẬP NHẬT ĐIỂM THI VÀ ĐIỂM PHÚC KHẢO
// ==================================================

// Hàm lấy danh sách bài thi thuộc túi bài

function papers4($db, $pk, $bag, $lock = false) {

    $sql = "SELECT
                b.maBaiThi,
                b.maPhach,
                t.maBi,
                d.diem,
                d.daChot,

                COALESCE(
                    d.trangThai,
                    b.trangThai
                ) AS trangThai";

    if ($pk) {

        $sql .= ",
            p.diemBanDau,
            p.diemPhucKhao,
            p.trangThai AS pkStatus";
    }

    $sql .= "

        FROM M4_BAI_THI b

        JOIN M4_TUI_BAI t
            ON t.maTuiBai = b.maTuiBai

        LEFT JOIN M4_DIEM_THI d
            ON d.maBaiThi = b.maBaiThi";

    if ($pk) {

        $sql .= "

            JOIN M4_DIEM_PHUC_KHAO p
                ON p.maBaiThi = b.maBaiThi";
    }

    $sql .= "

        WHERE b.maTuiBai = ?

        ORDER BY b.maPhach";

    if ($lock) {
        $sql .= " FOR UPDATE";
    }

    $rows = q4(
        $db,
        $sql,
        [$bag]
    )->fetchAll();

    return array_column(
        $rows,
        null,
        'maPhach'
    );
}

// ==================================================
// KIỂM TRA DỮ LIỆU FILE CSV
// ==================================================

function valid4($rows, $papers, $pk) {

    $counts = array_count_values(
        array_column($rows, 'mp')
    );

    $ids = array_count_values(
        array_column($rows, 'id')
    );

    $out = [];

    foreach ($rows as $r) {

        $b = $papers[$r['mp']] ?? null;

        $errs = [];

        // Kiểm tra mã phách

        if (!$b) {
            $errs[] = 'Mã phách không thuộc túi bài';
        }

        // Kiểm tra trùng mã phách

        if ($counts[$r['mp']] > 1) {
            $errs[] = 'Trùng mã phách';
        }

        // Kiểm tra điểm từ 0 đến 10

        $valid = preg_match(
            '/^\d{1,2}(\.\d{1,2})?$/D',
            $r['score']
        ) && (float)$r['score'] <= 10;

        if (!$valid) {

            $errs[] = 'Điểm không hợp lệ (0-10)';
        }

        // Kiểm tra riêng đối với điểm phúc khảo

        if ($pk) {

            if ($ids[$r['id']] > 1) {

                $errs[] = 'Trùng mã bài thi';
            }

            if ($b && $b['maBaiThi'] !== $r['id']) {

                $errs[] = 'Sai mã bài thi';
            }

            if (
                $b
                && $b['pkStatus'] === 'Đã cập nhật'
            ) {

                $errs[] = 'Đã cập nhật phúc khảo';
            }

            if (
                $b
                && $valid
                && (float)$r['score']
                    !== (float)$b['diemBanDau']
                && $r['note'] === ''
            ) {

                $errs[] = 'Thiếu biên bản giải trình';
            }

            if (strlen($r['note']) > 255) {

                $errs[] = 'Biên bản quá dài';
            }

        } elseif ($b && $b['daChot']) {

            $errs[] = 'Điểm đã chốt';
        }

        $r['error'] = implode('; ', $errs);

        $out[] = $r;
    }

    // Kiểm tra thiếu bài thi trong CSV

    foreach ($papers as $mp => $b) {

        if (!isset($counts[$mp])) {

            $out[] = [

                'id' => $b['maBaiThi'],

                'mp' => $mp,

                'score' => '',

                'note' => '',

                'error' => 'Thiếu điểm'
            ];
        }
    }

    return $out;
}

// ==================================================
// LẤY ĐIỂM THI, MÔN THI VÀ TÚI BÀI
// ==================================================

$pk = $uc === 'phuckhao';

$site = p4($_GET, 'diemthi');

$mon = p4($_GET, 'mon');

$bag = p4($_GET, 'tui');

$sites = [];
$mons = [];
$bags = [];
$papers = [];
$preview = [];

$csv = '';

$args = [
    'uc' => $uc,
    'diemthi' => $site,
    'mon' => $mon,
    'tui' => $bag
];

$key = implode('|', [
    $uid,
    $uc,
    $site,
    $mon,
    $bag
]);

$columns = $pk

    ? [
        'maBaiThi',
        'maPhach',
        'diemPhucKhao',
        'bienBanGiaiTrinh'
    ]

    : [
        'maPhach',
        'diem'
    ];

if (
    $allowed
    && ($uc === 'diemthi' || $pk)
) {

    try {

        // Danh sách điểm thi

        $sites = $db->query(
            "SELECT maDiaDiem, tenDiaDiem
             FROM M4_DIA_DIEM_THI"
        )->fetchAll(PDO::FETCH_KEY_PAIR);

        // Danh sách môn thi

        $mons = $db->query(
            "SELECT maMon, tenMon
             FROM M4_MON_THI

             ORDER BY FIELD(
                 maMon,
                 'TOAN',
                 'VAN',
                 'ANH'
             )"
        )->fetchAll(PDO::FETCH_KEY_PAIR);

        // Danh sách túi bài theo điểm thi và môn

        $sql = "SELECT
                    t.maTuiBai,
                    t.maTuiBai

                FROM M4_TUI_BAI t

                WHERE t.maDiaDiem = ?
                    AND t.maMon = ?";

        if ($pk) {

            $sql .= "

                AND EXISTS (

                    SELECT 1

                    FROM M4_BAI_THI b

                    JOIN M4_DIEM_PHUC_KHAO p
                        ON p.maBaiThi = b.maBaiThi

                    WHERE b.maTuiBai = t.maTuiBai
                )";
        }

        $bags = q4(
            $db,
            $sql,
            [$site, $mon]
        )->fetchAll(PDO::FETCH_KEY_PAIR);

        // Lấy danh sách bài thi

        if (isset($bags[$bag])) {

            $papers = papers4(
                $db,
                $pk,
                $bag
            );
        }

        $preview =
            $_SESSION['m4_chung_preview'][$key] ?? [];

        // ==========================================
        // ĐƯỜNG DẪN FILE CSV KIỂM THỬ
        // ==========================================

        if (
            $papers
            && preg_match(
                '/^DT\d{2}-(TOAN|VAN|ANH)-\d{2}$/D',
                $bag
            )
        ) {

            $csv = __DIR__
                . '/../../assets/CSV_Module4/'

                . ($pk
                    ? 'PhucKhao/phuckhao_'
                    : 'DiemThi/diemthi_')

                . $bag . '.csv';
        }

        // ==========================================
        // TẢI FILE CSV
        // ==========================================

        if (
            $papers
            && (
                isset($_GET['taimau'])
                || isset($_GET['csvkiemthu'])
            )
        ) {

            header(
                'Content-Type: text/csv; charset=UTF-8'
            );

            header(
                'Content-Disposition: attachment; filename="'

                . ($pk ? 'phuckhao_' : 'diemthi_')

                . $bag . '.csv"'
            );

            // Tải file kiểm thử có sẵn

            if (
                isset($_GET['csvkiemthu'])
                && is_file($csv)
            ) {

                readfile($csv);

                exit;
            }

            // Tạo file mẫu theo danh sách bài thi

            $f = fopen('php://output', 'w');

            fwrite($f, "\xEF\xBB\xBF");

            fputcsv($f, $columns, ',', '"', '');

            foreach ($papers as $mp => $b) {

                if ($pk) {

                    $row = [
                        $b['maBaiThi'],
                        $mp,
                        $b['diemBanDau'],
                        ''
                    ];

                } else {

                    $row = [
                        $mp,
                        $b['diem'] ?? 8
                    ];
                }

                fputcsv($f, $row, ',', '"', '');
            }

            fclose($f);

            exit;
        }

        // ==========================================
        // UPLOAD FILE CSV
        // ==========================================

        if (isset($_POST['upload'])) {

            unset(
                $_SESSION['m4_chung_preview'][$key]
            );

            $preview = [];

            $f = $_FILES['fileDiem'] ?? [];

            if (
                !$papers

                || ($f['error'] ?? 1)
                    !== UPLOAD_ERR_OK

                || $f['size'] > 2000000

                || strtolower(
                    pathinfo(
                        $f['name'],
                        PATHINFO_EXTENSION
                    )
                ) !== 'csv'
            ) {

                throw new RuntimeException(
                    'Chọn túi bài và file CSV hợp lệ,
                     tối đa 2 MB.'
                );
            }

            $h = fopen($f['tmp_name'], 'r');

            if (!$h) {

                throw new RuntimeException(
                    'Không đọc được CSV.'
                );
            }

            $rows = [];

            try {

                $head = fgetcsv(
                    $h, 0, ',', '"', ''
                );

                if ($head) {

                    $head[0] = preg_replace(
                        '/^\xEF\xBB\xBF/',
                        '',
                        $head[0]
                    );
                }

                // Kiểm tra định dạng tiêu đề CSV

                if ($head !== $columns) {

                    throw new RuntimeException(
                        'File không đúng định dạng mẫu.'
                    );
                }

                while (
                    ($r = fgetcsv(
                        $h, 0, ',', '"', ''
                    )) !== false
                ) {

                    if ($r === [null]) {
                        continue;
                    }

                    if (
                        count($r) !== count($columns)
                    ) {

                        throw new RuntimeException(
                            'File sai số cột.'
                        );
                    }

                    $r = array_map('trim', $r);

                    if ($pk) {

                        $rows[] = [

                            'id' => $r[0],

                            'mp' => $r[1],

                            'score' => $r[2],

                            'note' => $r[3]
                        ];

                    } else {

                        $rows[] = [

                            'id' => '',

                            'mp' => $r[0],

                            'score' => $r[1],

                            'note' => ''
                        ];
                    }

                    if (count($rows) > 10000) {

                        throw new RuntimeException(
                            'File quá nhiều dòng.'
                        );
                    }
                }

            } finally {

                fclose($h);
            }

            if (!$rows) {

                throw new RuntimeException(
                    'File không có dữ liệu.'
                );
            }

            // Session chỉ lưu dữ liệu xem trước
            // Điểm chính thức được lưu trong MySQL

            $_SESSION['m4_chung_preview'][$key] =
                $rows;

            $preview = $rows;
        }

        // ==========================================
        // HỦY CẬP NHẬT
        // ==========================================

        if (isset($_POST['cancel'])) {

            unset(
                $_SESSION['m4_chung_preview'][$key]
            );

            done4(
                'Đã hủy cập nhật.',
                $args
            );
        }

        // ==========================================
        // XÁC NHẬN LƯU ĐIỂM VÀO DATABASE
        // ==========================================

        if (isset($_POST['save'])) {

            if (!$papers || !$preview) {

                throw new RuntimeException(
                    'Vui lòng upload file trước.'
                );
            }

            $db->beginTransaction();

            // Kiểm tra lại dữ liệu trước khi cập nhật

            $papers = papers4(
                $db,
                $pk,
                $bag,
                true
            );

            $checked = valid4(
                $preview,
                $papers,
                $pk
            );

            $hasError = array_filter(
                $checked,
                function ($r) {
                    return $r['error'] !== '';
                }
            );

            if (!$papers || $hasError) {

                throw new RuntimeException(
                    'Dữ liệu còn lỗi, không lưu điểm.'
                );
            }

            foreach ($checked as $r) {

                $id =
                    $papers[$r['mp']]['maBaiThi'];

                if ($pk) {

                    // Cập nhật điểm phúc khảo

                    $sql = "UPDATE M4_DIEM_PHUC_KHAO

                            SET diemPhucKhao = ?,
                                bienBanGiaiTrinh = ?,
                                trangThai = 'Đã cập nhật',
                                nguoiCapNhat = ?,
                                thoiGianCapNhat = NOW()

                            WHERE maBaiThi = ?";

                    q4(
                        $db,
                        $sql,
                        [
                            $r['score'],
                            $r['note'] ?: null,
                            $uid,
                            $id
                        ]
                    );

                } else {

                    // Cập nhật điểm thi

                    $sql = "INSERT INTO M4_DIEM_THI
                            (
                                maBaiThi,
                                diem,
                                daChot,
                                trangThai,
                                nguoiCapNhat,
                                thoiGianCapNhat
                            )

                            VALUES (
                                ?, ?,
                                0,
                                'Đã cập nhật điểm',
                                ?,
                                NOW()
                            )

                            ON DUPLICATE KEY UPDATE

                                diem = VALUES(diem),

                                trangThai =
                                    VALUES(trangThai),

                                nguoiCapNhat =
                                    VALUES(nguoiCapNhat),

                                thoiGianCapNhat = NOW()";

                    q4(
                        $db,
                        $sql,
                        [
                            $id,
                            $r['score'],
                            $uid
                        ]
                    );

                    // Cập nhật trạng thái bài thi

                    q4(
                        $db,

                        "UPDATE M4_BAI_THI

                         SET trangThai =
                             'Đã cập nhật điểm'

                         WHERE maBaiThi = ?",

                        [$id]
                    );
                }

                // Ghi nhật ký thao tác

                log4(
                    $db,
                    $uid,
                    $uc,
                    $titles[$uc],

                    $r['mp']
                    . ' - Điểm: '
                    . $r['score']
                );
            }

            $db->commit();

            unset(
                $_SESSION['m4_chung_preview'][$key]
            );

            done4(
                'Cập nhật điểm thành công.',
                $args
            );
        }

    } catch (Throwable $ex) {

        if ($db->inTransaction()) {
            $db->rollBack();
        }

        error_log($ex->getMessage());

        $error = get_class($ex) === RuntimeException::class

            ? $ex->getMessage()

            : 'Không thể xử lý dữ liệu điểm.';
    }
}

// Kiểm tra dữ liệu xem trước

$checked = $preview

    ? valid4($preview, $papers, $pk)

    : [];

$bad = (bool)array_filter(
    $checked,
    function ($r) {
        return $r['error'] !== '';
    }
);

// ==================================================
// LẤY NHẬT KÝ THAO TÁC
// ==================================================

$logs = [];

if ($allowed && $uc !== 'tracuu') {

    try {

        $sql = "SELECT
                    maNguoiDung,
                    thaoTac,
                    noiDung,
                    thoiGian

                FROM M4_NHAT_KY

                WHERE useCase = ?

                ORDER BY id DESC

                LIMIT 100";

        $logs = q4(
            $db,
            $sql,
            [$uc]
        )->fetchAll();

    } catch (Throwable $ex) {

        error_log($ex->getMessage());
    }
}

if ($uc !== '') {

    $pageTitle = $titles[$uc];
}

// ==================================================
// GIAO DIỆN CHUNG
// ==================================================

require __DIR__ . '/../../includes/header.php';

?>

<style>

.m4-box {
    background: white;
    border: 1px solid #dce3ed;
    border-radius: 12px;
    padding: 20px;
    margin: 16px 0;
    overflow: auto;
}

.m4-table {
    width: 100%;
    border-collapse: collapse;
    margin: 14px 0;
}

.m4-table th,
.m4-table td {
    padding: 10px;
    border: 1px solid #dce3ed;
    text-align: left;
}

.m4-table th {
    background: #eff6ff;
}

.m4-btn {
    display: inline-block;
    background: #2563eb;
    color: white;
    padding: 9px 14px;
    border: 0;
    border-radius: 6px;
    text-decoration: none;
    cursor: pointer;
}

.m4-btn:disabled {
    opacity: .5;
    cursor: not-allowed;
}

.m4-error,
.m4-ok {
    padding: 12px;
    border-radius: 6px;
    margin: 12px 0;
}

.m4-error {
    background: #fee2e2;
    color: #991b1b;
}

.m4-ok {
    background: #dcfce7;
    color: #166534;
}

.m4-form {
    display: flex;
    gap: 12px;
    align-items: center;
    flex-wrap: wrap;
    margin: 12px 0;
}

.m4-form select,
.m4-form input {
    padding: 9px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
}

.m4-grid {
    display: grid;
    grid-template-columns:
        repeat(auto-fit, minmax(230px, 1fr));
    gap: 14px;
}

@media print {

    body * {
        visibility: hidden;
    }

    #phieuBaoDiem,
    #phieuBaoDiem * {
        visibility: visible;
    }

    #phieuBaoDiem {
        position: absolute;
        left: 0;
        top: 0;
        width: 100%;
    }

    .m4-no-print {
        display: none !important;
    }
}

</style>

<div class="page-heading">

    <div>

        <h1><?= e4($pageTitle) ?></h1>

        <p>
            Quản lý điểm thi và kết quả tuyển sinh lớp 10.
        </p>

    </div>

    <?php if ($uc !== ''): ?>

        <a class="m4-btn"
           href="<?= e4(u4()) ?>">

            ← Quay lại Module 4

        </a>

    <?php endif; ?>

</div>

<?php if ($msg): ?>

    <div class="m4-ok">

        <?= e4($msg) ?>

    </div>

<?php endif; ?>

<?php if ($error): ?>

    <div class="m4-error">

        <?= e4($error) ?>

    </div>

<?php endif; ?>

<!-- ==================================================
     TRANG CHỦ MODULE 4
=================================================== -->

<?php if ($uc === ''): ?>

<div class="m4-grid">

    <?php if (!$can): ?>

        <p>
            Tài khoản chưa được cấp quyền Module 4.
        </p>

    <?php endif; ?>

    <?php foreach ($titles as $k => $title): ?>

        <?php

        // Chỉ hiển thị chức năng phù hợp
        // với vai trò đăng nhập

        if (!in_array($k, $can, true)) {
            continue;
        }

        ?>

        <div class="m4-box">

            <h3><?= e4($title) ?></h3>

            <p>Có quyền sử dụng.</p>

            <a class="m4-btn"

               href="<?= e4(u4([
                   'uc' => $k
               ])) ?>">

                Mở chức năng →

            </a>

        </div>

    <?php endforeach; ?>

</div>

<?php elseif (!$allowed): ?>

    <a class="m4-btn"
       href="<?= e4($baseUrl . 'login.php') ?>">

        Đổi tài khoản

    </a>

<!-- ==================================================
     GIAO DIỆN USE CASE 1: PHÂN QUYỀN
=================================================== -->

<?php elseif ($uc === 'phanquyen'): ?>

<div class="m4-box">

    <h2>Danh sách người dùng</h2>

    <table class="m4-table">

        <tr>

            <th>Mã người dùng</th>

            <th>Họ tên</th>

            <th>Tài khoản</th>

            <th>Vai trò</th>

            <th>Quyền</th>

            <th>Thao tác</th>

        </tr>

        <?php $hasTarget = false; ?>

        <?php foreach ($users as $id => $u): ?>

        <tr>

            <td><?= e4($id) ?></td>

            <td><?= e4($u['hoTen']) ?></td>

            <td><?= e4($u['tenDangNhap']) ?></td>

            <td>

                <?= e4(
                    $roles[$u['role']]
                    ?? 'Chưa phân quyền'
                ) ?>

            </td>

            <td>

                <?= e4(
                    implode(
                        ', ',

                        array_map(
                            function ($k) use ($titles) {
                                return $titles[$k];
                            },

                            $rights[$u['role']] ?? []
                        )
                    ) ?: 'Chưa cấp quyền'
                ) ?>

            </td>

            <td>

                <?php if (
                    $u['maVaiTro'] === 'VT_SO'

                    && $u['trangThaiTaiKhoan']
                        === 'Hoạt động'

                    && $id !== $uid
                ): ?>

                    <?php $hasTarget = true; ?>

                    <a class="m4-btn"

                       href="<?= e4(u4([
                           'uc' => $uc,
                           'mand' => $id
                       ])) ?>">

                        Phân quyền

                    </a>

                <?php else: ?>

                    —

                <?php endif; ?>

            </td>

        </tr>

        <?php endforeach; ?>

    </table>

    <?php if (!$hasTarget): ?>

        <p>

            Chưa có cán bộ khác để phân quyền.

            Kiểm tra tài khoản m4_hoidongthi
            và m4_phuckhao trong CSDL chung.

        </p>

    <?php endif; ?>

</div>

<!-- FORM PHÂN QUYỀN -->

<?php if (

    isset($users[$target])

    && $users[$target]['maVaiTro'] === 'VT_SO'

    && $users[$target]['trangThaiTaiKhoan']
        === 'Hoạt động'

    && $target !== $uid

): ?>

<div class="m4-box">

    <h2>

        Phân quyền:

        <?= e4($users[$target]['hoTen']) ?>

    </h2>

    <form method="post"

          action="<?= e4(u4([
              'uc' => $uc,
              'mand' => $target
          ])) ?>"

          class="m4-form">

        <?php token4(); ?>

        <input type="hidden"
               name="mand"
               value="<?= e4($target) ?>">

        <label>

            Vai trò mới

            <select name="vaitro"
                    id="m4-role"
                    onchange="m4Rights()"
                    required>

                <?php foreach (
                    ['admin', 'hdt', 'hdpk', 'none']
                    as $r
                ): ?>

                    <option value="<?= e4($r) ?>"

                        <?= $users[$target]['role'] === $r
                            ? 'selected' : '' ?>>

                        <?= e4($roles[$r]) ?>

                    </option>

                <?php endforeach; ?>

            </select>

        </label>

        <span id="m4-rights"></span>

        <button class="m4-btn"
                name="saveRole"
                onclick="return confirm(
                    'Lưu phân quyền?'
                )">

            Lưu phân quyền

        </button>

        <a href="<?= e4(u4([
            'uc' => $uc
        ])) ?>">

            Hủy

        </a>

    </form>

</div>

<script>

function m4Rights() {

    const rights = {

        admin:
            'Phân quyền, cập nhật điểm thi và phúc khảo',

        hdt:
            'Cập nhật điểm thi',

        hdpk:
            'Cập nhật điểm phúc khảo',

        none:
            'Không có quyền'
    };

    const role =
        document.getElementById('m4-role').value;

    document.getElementById('m4-rights')
        .textContent = rights[role];
}

m4Rights();

</script>

<?php endif; ?>

<!-- ==================================================
     GIAO DIỆN USE CASE 2: TRA CỨU ĐIỂM
=================================================== -->

<?php elseif ($uc === 'tracuu'): ?>

<?php if ($result): ?>

<div class="m4-box" id="phieuBaoDiem">

    <h2>

        PHIẾU BÁO ĐIỂM TUYỂN SINH LỚP 10

    </h2>

    <?php

    $rows = [];

    foreach ($report as $k => $v) {

        $rows[] = [$k, $v];
    }

    table4(
        ['Thông tin', 'Kết quả'],
        $rows
    );

    ?>

    <?php if ($hasPdf): ?>

        <a class="m4-btn m4-no-print"

           href="<?= e4(u4([
               'uc' => $uc,
               'pdf' => 1
           ])) ?>">

            Tải phiếu báo điểm PDF

        </a>

    <?php else: ?>

        <button class="m4-btn m4-no-print"
                onclick="window.print()">

            In / Lưu phiếu báo điểm PDF

        </button>

    <?php endif; ?>

</div>

<?php endif; ?>

<!-- ==================================================
     GIAO DIỆN USE CASE 3 VÀ 4:
     CẬP NHẬT ĐIỂM THI VÀ PHÚC KHẢO
=================================================== -->

<?php else: ?>

<div class="m4-box">

    <h2>

        <?= $pk
            ? 'Danh sách bài thi phúc khảo'
            : 'Danh sách bài thi' ?>

    </h2>

    <form class="m4-form"
          method="get"
          action="<?= e4(u4()) ?>">

        <input type="hidden"
               name="uc"
               value="<?= e4($uc) ?>">

        <!-- CHỌN ĐIỂM THI -->

        <label>

            Điểm thi

            <select name="diemthi"

                    onchange="
                        this.form.mon.value='';
                        this.form.tui.value='';
                        this.form.submit();
                    ">

                <option value="">

                    -- Chọn điểm thi --

                </option>

                <?php foreach (
                    $sites as $k => $v
                ): ?>

                    <option value="<?= e4($k) ?>"

                        <?= $site === $k
                            ? 'selected' : '' ?>>

                        <?= e4($v) ?>

                    </option>

                <?php endforeach; ?>

            </select>

        </label>

        <!-- CHỌN MÔN THI -->

        <label>

            Môn thi

            <select name="mon"

                    onchange="
                        this.form.tui.value='';
                        this.form.submit();
                    ">

                <option value="">

                    -- Chọn môn --

                </option>

                <?php foreach (
                    $mons as $k => $v
                ): ?>

                    <option value="<?= e4($k) ?>"

                        <?= $mon === $k
                            ? 'selected' : '' ?>>

                        <?= e4($v) ?>

                    </option>

                <?php endforeach; ?>

            </select>

        </label>

        <!-- CHỌN TÚI BÀI -->

        <label>

            Túi bài

            <select name="tui"
                    onchange="this.form.submit()">

                <option value="">

                    -- Chọn túi bài --

                </option>

                <?php foreach (
                    $bags as $k => $v
                ): ?>

                    <option value="<?= e4($k) ?>"

                        <?= $bag === $k
                            ? 'selected' : '' ?>>

                        <?= e4($v) ?>

                    </option>

                <?php endforeach; ?>

            </select>

        </label>

        <button class="m4-btn">

            Hiển thị

        </button>

    </form>

    <!-- HIỂN THỊ DANH SÁCH BÀI THI -->

    <?php if ($papers): ?>

        <?php

        $rows = [];

        foreach ($papers as $mp => $b) {

            $common = [
                $sites[$site],
                $mons[$mon],
                $bag
            ];

            if ($pk) {

                $data = [

                    $b['maBaiThi'],

                    $mp,

                    $b['diemBanDau'],

                    $b['diemPhucKhao'] ?? '--',

                    $b['pkStatus']
                ];

            } else {

                $data = [

                    $mp,

                    $b['maBi'],

                    $b['diem'] ?? '--',

                    $b['trangThai']
                ];
            }

            $rows[] = array_merge(
                $common,
                $data
            );
        }

        $headers = array_merge(

            ['Điểm thi', 'Môn thi', 'Túi bài'],

            $pk

                ? [
                    'Mã bài thi',
                    'Mã phách',
                    'Điểm ban đầu',
                    'Điểm phúc khảo',
                    'Trạng thái'
                ]

                : [
                    'Mã phách',
                    'Mã bì',
                    'Điểm',
                    'Trạng thái'
                ]
        );

        table4($headers, $rows);

        ?>

        <!-- UPLOAD FILE CSV -->

        <h3>

            <?= $pk
                ? 'Upload file điểm phúc khảo'
                : 'Upload file điểm thi' ?>

        </h3>

        <form class="m4-form"
              method="post"
              enctype="multipart/form-data"

              action="<?= e4(u4($args)) ?>">

            <?php token4(); ?>

            <input type="file"
                   name="fileDiem"
                   accept=".csv"
                   required>

            <button class="m4-btn"
                    name="upload">

                <?= $pk
                    ? 'Upload file điểm phúc khảo'
                    : 'Upload file điểm' ?>

            </button>

            <!-- TẢI FILE MẪU -->

            <a class="m4-btn"

               href="<?= e4(u4(
                   $args + ['taimau' => 1]
               )) ?>">

                Tải file mẫu

            </a>

            <!-- TẢI FILE CSV KIỂM THỬ CÓ SẴN -->

            <?php if (is_file($csv)): ?>

                <a class="m4-btn"

                   href="<?= e4(u4(
                       $args + ['csvkiemthu' => 1]
                   )) ?>">

                    Tải CSV kiểm thử

                </a>

            <?php endif; ?>

        </form>

        <?php if ($pk): ?>

            <p>

                Điểm thay đổi cần ghi biên bản
                giải trình trong CSV.

            </p>

        <?php endif; ?>

    <?php else: ?>

        <p>

            Chọn điểm thi, môn thi và túi bài.

        </p>

    <?php endif; ?>

</div>

<!-- ==================================================
     HIỂN THỊ KẾT QUẢ KIỂM TRA FILE CSV
=================================================== -->

<?php if ($checked): ?>

<div class="m4-box">

    <h2>Kết quả kiểm tra CSV</h2>

    <?php

    $rows = [];

    foreach ($checked as $r) {

        if ($pk) {

            $rows[] = [

                $r['id'],

                $r['mp'],

                $papers[$r['mp']]['diemBanDau']
                    ?? '--',

                $r['score'],

                $r['note'],

                $r['error'] ?: 'Hợp lệ'
            ];

        } else {

            $rows[] = [

                $r['mp'],

                $r['score'],

                $r['error'] ?: 'Hợp lệ'
            ];
        }
    }

    $headers = $pk

        ? [
            'Mã bài thi',
            'Mã phách',
            'Điểm ban đầu',
            'Điểm phúc khảo',
            'Biên bản',
            'Kiểm tra'
        ]

        : [
            'Mã phách',
            'Điểm',
            'Kiểm tra'
        ];

    table4($headers, $rows);

    ?>

    <?php if ($bad): ?>

        <div class="m4-error">

            Dữ liệu còn lỗi.
            Vui lòng chỉnh sửa và upload lại.

        </div>

    <?php else: ?>

        <div class="m4-ok">

            Dữ liệu hợp lệ.
            Có thể xác nhận cập nhật.

        </div>

    <?php endif; ?>

    <form class="m4-form"
          method="post"
          action="<?= e4(u4($args)) ?>">

        <?php token4(); ?>

        <button class="m4-btn"
                name="save"

                <?= $bad ? 'disabled' : '' ?>

                onclick="return confirm(
                    'Xác nhận cập nhật?'
                )">

            Xác nhận cập nhật

        </button>

        <button class="m4-btn"
                name="cancel">

            Hủy cập nhật

        </button>

    </form>

</div>

<?php endif; ?>

<?php endif; ?>

<!-- ==================================================
     NHẬT KÝ THAO TÁC
=================================================== -->

<?php if ($allowed && $uc !== 'tracuu'): ?>

<div class="m4-box">

    <h2>Nhật ký thao tác</h2>

    <?php

    table4(

        [
            'Người thực hiện',
            'Thao tác',
            'Nội dung',
            'Thời gian'
        ],

        $logs
    );

    ?>

</div>

<?php endif; ?>

<?php

require __DIR__ . '/../../includes/footer.php';

?>
