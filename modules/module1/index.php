<?php
require_once __DIR__ . '/../../includes/config.php';

$currentPage = 'module1';
$pageTitle = 'Hồ sơ & Nguyện vọng';
$currentRole = $_SESSION['vaiTro'] ?? '';

if (!empty($_REQUEST['uc'])) {
    require __DIR__ . '/views.php';
    exit;
}

$roleFeatures = [
    'VT_SO' => [
        'description' => 'Thiết lập chỉ tiêu tuyển sinh cho các trường THPT.',
        'features' => [[
            'title' => 'Phân bổ chỉ tiêu tuyển sinh',
            'desc' => 'Xem và phê duyệt chỉ tiêu theo kế hoạch tuyển sinh.',
            'icon' => '🎯', 'href' => '?uc=phan-bo', 'action' => 'Quản lý chỉ tiêu',
        ]],
    ],
    'VT_THCS' => [
        'description' => 'Tạo hồ sơ dự thi và tài khoản cho học sinh của trường.',
        'features' => [[
            'title' => 'Lập hồ sơ dự thi',
            'desc' => 'Tải danh sách học sinh, kiểm tra thông tin rồi tạo hồ sơ dự thi.',
            'icon' => '📥', 'href' => '?uc=lap-ho-so', 'action' => 'Tạo hồ sơ',
        ]],
    ],
    'VT_TS' => [
        'description' => 'Đăng ký và theo dõi nguyện vọng vào lớp 10 của bạn.',
        'features' => [
            [
                'title' => 'Đăng ký nguyện vọng',
                'desc' => 'Chọn trường và hệ xét tuyển theo thứ tự ưu tiên. NV1 bắt buộc; NV2 và NV3 tùy chọn.',
                'icon' => '📝', 'href' => '?uc=dang-ky-nv', 'action' => 'Bắt đầu đăng ký',
            ],
            [
                'title' => 'Xem / cập nhật nguyện vọng',
                'desc' => 'Kiểm tra lựa chọn đã lưu hoặc điều chỉnh trước hạn đóng cổng.',
                'icon' => '🔄', 'href' => '?uc=cap-nhat-nv', 'action' => 'Xem nguyện vọng',
            ],
        ],
    ],
];
$roleHome = $roleFeatures[$currentRole] ?? ['description' => 'Chọn chức năng nghiệp vụ để bắt đầu.', 'features' => []];
$pageDescription = $roleHome['description'];
$features = $roleHome['features'];

require __DIR__ . '/../module_template.php';
