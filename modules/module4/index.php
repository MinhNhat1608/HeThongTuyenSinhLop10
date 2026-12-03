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
    $pdo = getModule4PDO();
    $ctrlPhanQuyen = new Ctrl_PhanQuyen($pdo);
    $auth = $ctrlPhanQuyen->LayQuyenCuaNguoiDung($currentUserId);
    $userPerms = $auth['quyen'];
} catch (Throwable $e) {
    $dbError = 'Không kết nối được cơ sở dữ liệu: ' . databaseConnectionHint($e);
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
        'title' => 'Tra cứu điểm & kết quả tuyển sinh',
        'desc'  => 'Xem bảng điểm từng môn, điểm ưu tiên, kết quả trúng tuyển và tải phiếu báo điểm PDF.',
        'icon'  => '🔎',
        'href'  => '?uc=tra-cuu',
        'action' => 'Tra cứu điểm',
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
