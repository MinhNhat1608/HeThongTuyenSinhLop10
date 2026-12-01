<?php
require_once __DIR__ . '/../../includes/config.php';

$currentPage = 'module1';
$pageTitle = 'Hồ sơ & Nguyện vọng';
$currentRole = $_SESSION['vaiTro'] ?? '';

if (!empty($_REQUEST['uc'])) {
    require __DIR__ . '/views.php';
    exit;
}

if ($currentRole === 'VT_SO') {
    $pageDescription = 'Quản lý chỉ tiêu tuyển sinh cấp Sở và theo dõi tiếp nhận hồ sơ dự thi.';
    $features = [
        [
            'title' => 'Phân bổ chỉ tiêu tuyển sinh',
            'desc' => 'Thiết lập, kiểm tra sức chứa và phê duyệt chỉ tiêu theo trường THPT.',
            'icon' => '🎯',
            'href' => '?uc=phan-bo',
        ],
        [
            'title' => 'Lập hồ sơ dự thi',
            'desc' => 'Nhập danh sách học sinh từ Excel, tạo hồ sơ dự thi và cấp tài khoản thí sinh.',
            'icon' => '📥',
            'href' => '?uc=lap-ho-so',
        ],
    ];
} elseif ($currentRole === 'VT_THCS') {
    $pageDescription = 'Tiếp nhận danh sách học sinh lớp 9 từ Excel, lập hồ sơ dự thi và cấp tài khoản thí sinh.';
    $features = [
        [
            'title' => 'Lập hồ sơ dự thi',
            'desc' => 'Tải tệp Excel danh sách thí sinh, kiểm tra hợp lệ và tạo hồ sơ dự thi.',
            'icon' => '📥',
            'href' => '?uc=lap-ho-so',
        ],
    ];
} else {
    $pageDescription = 'Quản lý nguyện vọng dự tuyển vào lớp 10 của thí sinh.';
    $features = [
        [
            'title' => 'Đăng ký nguyện vọng',
            'desc' => 'Chọn trường THPT và hệ xét tuyển theo thứ tự ưu tiên NV1, NV2, NV3.',
            'icon' => '📝',
            'href' => '?uc=dang-ky-nv',
        ],
        [
            'title' => 'Cập nhật nguyện vọng',
            'desc' => 'Điều chỉnh trường, hệ xét tuyển hoặc thứ tự ưu tiên trong thời hạn cổng mở.',
            'icon' => '🔄',
            'href' => '?uc=cap-nhat-nv',
        ],
    ];
}

require __DIR__ . '/../module_template.php';
