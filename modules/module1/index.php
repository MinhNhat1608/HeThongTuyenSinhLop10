<?php
require_once __DIR__ . '/../../includes/config.php';

$currentPage = 'module1';
$pageTitle = 'Hồ sơ & Nguyện vọng';
$currentRole = $_SESSION['vaiTro'] ?? '';

$permissionLoadError = null;
$grantedPermissions = [];
try {
    $permissionQuery = getDatabaseConnection()->prepare('SELECT maQuyen FROM VAI_TRO_QUYEN WHERE maVaiTro = ?');
    $permissionQuery->execute([$currentRole]);
    $grantedPermissions = $permissionQuery->fetchAll(PDO::FETCH_COLUMN);
} catch (Throwable $e) {
    $permissionLoadError = 'Không thể tải quyền chức năng từ cơ sở dữ liệu. Vui lòng kiểm tra bảng VAI_TRO_QUYEN.';
}

if (!empty($_REQUEST['uc'])) {
    require __DIR__ . '/views.php';
    exit;
}

$pageDescription = 'Chọn việc cần làm cho kỳ tuyển sinh đang theo dõi.';
$features = [
    [
        'permission' => 'Q_PB_CT',
        'title' => 'Phân bổ chỉ tiêu tuyển sinh',
        'desc' => 'Đặt chỉ tiêu cho từng trường THPT và kiểm tra sức chứa trước khi phê duyệt.',
        'icon' => '🎯',
        'href' => '?uc=phan-bo',
    ],
    [
        'permission' => 'Q_LAP_HS',
        'title' => 'Lập hồ sơ dự thi',
        'desc' => 'Tải danh sách học sinh từ Excel, rà soát thông tin rồi tạo hồ sơ dự thi.',
        'icon' => '📥',
        'href' => '?uc=lap-ho-so',
    ],
    [
        'permission' => 'Q_DK_NV',
        'title' => 'Đăng ký nguyện vọng',
        'desc' => 'Chọn trường theo thứ tự NV1, NV2, NV3 và xem lại trước khi xác nhận.',
        'icon' => '📝',
        'href' => '?uc=dang-ky-nv',
    ],
    [
        'permission' => 'Q_CN_NV',
        'title' => 'Cập nhật nguyện vọng',
        'desc' => 'Sắp xếp lại nguyện vọng trong thời gian cổng điều chỉnh đang mở.',
        'icon' => '🔄',
        'href' => '?uc=cap-nhat-nv',
    ],
];
foreach ($features as &$feature) {
    $permission = $feature['permission'];
    $feature['accessGranted'] = !$permissionLoadError && in_array($permission, $grantedPermissions, true);
    $feature['accessNote'] = $permissionLoadError
        ? 'Chưa thể kiểm tra quyền'
        : ($feature['accessGranted'] ? 'Bạn có quyền sử dụng' : 'Bạn chưa được cấp quyền · bấm để xem thông tin');
    unset($feature['permission']);
}
unset($feature);

require __DIR__ . '/../module_template.php';
