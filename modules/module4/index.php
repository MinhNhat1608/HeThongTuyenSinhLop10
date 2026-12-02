<?php
// modules/module4/index.php
// Điểm vào Module 4: Điểm thi & Phúc khảo

require_once __DIR__ . '/backend.php';

$currentPage = 'module4';
$pageTitle = 'Điểm & Phúc khảo';

if (!empty($_REQUEST['uc'])) {
    require __DIR__ . '/views.php';
    exit;
}

$currentUserId = (string)($_SESSION['maNguoiDung'] ?? '');
$currentRole = (string)($_SESSION['vaiTro'] ?? '');
$userPerms = [];
$dbError = null;

try {
<<<<<<< HEAD
    $pdo = getModule4PDO();
    $ctrlPhanQuyen = new Ctrl_PhanQuyen($pdo);
    $auth = $ctrlPhanQuyen->LayQuyenCuaNguoiDung($currentUserId);
    $userPerms = $auth['quyen'];
} catch (Throwable $e) {
    $dbError = 'Không kết nối được cơ sở dữ liệu: ' . databaseConnectionHint($e);
=======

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
              Kiểm tra MySQL và import database/tuyen_sinh_10.sql.';
>>>>>>> origin/main
}

$catalog = [
    [
        'perm'  => 'Q_PQ_ND',
        'title' => 'Phân quyền người dùng',
        'desc'  => 'Quản lý vai trò và quyền hạn của các tài khoản trong hệ thống.',
        'icon'  => '🔐',
        'href'  => '?uc=phan-quyen',
    ],
    [
        'perm'  => 'Q_TC_DIEM',
        'title' => 'Tra cứu điểm thi & kết quả',
        'desc'  => 'Xem bảng điểm từng môn, điểm ưu tiên, kết quả trúng tuyển và tải phiếu báo điểm PDF.',
        'icon'  => '🔎',
        'href'  => '?uc=tra-cuu',
    ],
    [
        'perm'  => 'Q_CN_DIEM',
        'title' => 'Cập nhật điểm thi',
        'desc'  => 'Chọn điểm thi, môn thi, túi bài; tải file điểm đối chiếu theo mã phách và chốt điểm.',
        'icon'  => '📝',
        'href'  => '?uc=cap-nhat-diem',
    ],
    [
        'perm'  => 'Q_CN_PK',
        'title' => 'Cập nhật điểm phúc khảo',
        'desc'  => 'Upload file điểm phúc khảo kèm biên bản giải trình cho các bài thi đã có điểm.',
        'icon'  => '📋',
        'href'  => '?uc=phuc-khao',
    ],
];

$features = array_values(array_filter(
    $catalog,
    static fn($item) => in_array($item['perm'], $userPerms, true)
));

$pageDescription = $currentRole === 'VT_TS'
    ? 'Tra cứu điểm thi chi tiết, kết quả xét tuyển và tải phiếu báo điểm PDF.'
    : 'Quản lý phân quyền người dùng, cập nhật điểm thi theo mã phách và xử lý điểm phúc khảo.';

if ($dbError || !$features) {
    require __DIR__ . '/../../includes/header.php';
    ?>
    <div class="page-heading">
        <div>
            <h1><?= htmlspecialchars($pageTitle) ?></h1>
            <p><?= htmlspecialchars($pageDescription) ?></p>
        </div>
    </div>
    <?php if ($dbError): ?>
        <div class="panel" style="border-left:4px solid var(--red);color:#9f1239;background:#fff1f2">
            <strong>Lỗi hệ thống:</strong> <?= htmlspecialchars($dbError) ?>
        </div>
    <?php else: ?>
        <div class="panel">
            <strong>Chưa có chức năng khả dụng</strong>
            <p style="color:var(--muted);margin:8px 0 0">
                Tài khoản hiện tại chưa được cấp quyền nghiệp vụ thuộc Module 4 trong bảng <code>VAI_TRO_QUYEN</code>.
                Vui lòng liên hệ Quản trị viên Sở GD&amp;ĐT để được phân quyền.
            </p>
        </div>
    <?php endif;
    require __DIR__ . '/../../includes/footer.php';
    exit;
}

require __DIR__ . '/../module_template.php';
