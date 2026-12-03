<?php
require_once __DIR__ . '/../../includes/config.php';
$currentPage = 'module5';
$pageTitle = 'Tuyển sinh & Báo cáo';
$pageDescription = ($_SESSION['vaiTro'] ?? '') === 'VT_SO'
    ? 'Quản lý toàn bộ quy trình tuyển sinh cấp Sở, tiếp nhận hồ sơ trường và báo cáo.'
    : 'Nghiệp vụ cấp trường: tiếp nhận danh sách trúng tuyển và xác nhận nhập học.';

$permissionFeatures = [
    ['permission' => 'Q_TN_DSTT', 'title' => 'Tiếp nhận danh sách trúng tuyển', 'desc' => 'Tiếp nhận danh sách kết quả tuyển sinh của trường.', 'icon' => '📥', 'href' => '?uc=tiep-nhan'],
    ['permission' => 'Q_XN_NH', 'title' => 'Xác nhận nhập học', 'desc' => 'Kiểm tra hồ sơ và xác nhận nhập học cho thí sinh.', 'icon' => '🎓', 'href' => '?uc=nhap-hoc'],
    ['permission' => 'Q_PD_KQTS', 'title' => 'Phê duyệt kết quả tuyển sinh', 'desc' => 'Tạo kết quả xét tuyển và phê duyệt chính thức.', 'icon' => '✅', 'href' => '?uc=phe-duyet'],
    ['permission' => 'Q_BC_TK', 'title' => 'Xuất báo cáo thống kê', 'desc' => 'Tổng hợp và xuất báo cáo tuyển sinh.', 'icon' => '📊', 'href' => '?uc=bao-cao'],
];
$features = [];
$permissionLoadError = null;
$grantedPermissions = [];
try {
    $permissionQuery = getDatabaseConnection()->prepare('SELECT maQuyen FROM VAI_TRO_QUYEN WHERE maVaiTro = ?');
    $permissionQuery->execute([(string)($_SESSION['vaiTro'] ?? '')]);
    $grantedPermissions = $permissionQuery->fetchAll(PDO::FETCH_COLUMN);
} catch (Throwable $e) {
    $permissionLoadError = 'Không thể tải quyền chức năng từ cơ sở dữ liệu. Vui lòng kiểm tra bảng VAI_TRO_QUYEN.';
}
foreach ($permissionFeatures as $feature) {
    $feature['accessGranted'] = !$permissionLoadError && in_array($feature['permission'], $grantedPermissions, true);
    $feature['accessNote'] = $permissionLoadError
        ? 'Chưa kiểm tra được quyền'
        : ($feature['accessGranted'] ? 'Bạn có quyền sử dụng' : 'Bấm để xem thông báo quyền truy cập');
    unset($feature['permission']);
    $features[] = $feature;
}

// Khi người dùng bấm "Mở chức năng ->" trên 1 trong 4 thẻ thì mở giao diện nghiệp vụ tương ứng
if (!empty($_REQUEST['uc'])) {
    require __DIR__ . '/views.php';
    exit;
}

require __DIR__ . '/../module_template.php';
?>
