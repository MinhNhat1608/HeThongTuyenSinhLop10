<?php
require_once __DIR__ . '/../../includes/config.php';

$currentPage = 'module1';
$pageTitle = 'Hồ sơ & Nguyện vọng';
$currentRole = $_SESSION['vaiTro'] ?? '';

if (!empty($_REQUEST['uc'])) {
    require __DIR__ . '/views.php';
    exit;
}

$pageDescription = 'Quản lý chỉ tiêu tuyển sinh, lập hồ sơ dự thi và đăng ký/cập nhật nguyện vọng lớp 10.';
$features = [
    [
        'title' => 'Phân bổ chỉ tiêu tuyển sinh',
        'desc' => 'Thiết lập, kiểm tra sức chứa và phê duyệt chỉ tiêu theo trường THPT (Cán bộ Sở GD&ĐT).',
        'icon' => '🎯',
        'href' => '?uc=phan-bo',
    ],
    [
        'title' => 'Lập hồ sơ dự thi',
        'desc' => 'Tải tệp Excel danh sách thí sinh, kiểm tra hợp lệ và tạo hồ sơ dự thi (Cán bộ Trường THCS).',
        'icon' => '📥',
        'href' => '?uc=lap-ho-so',
    ],
    [
        'title' => 'Đăng ký nguyện vọng',
        'desc' => 'Chọn trường THPT và hệ xét tuyển theo thứ tự ưu tiên NV1, NV2, NV3 (Thí sinh).',
        'icon' => '📝',
        'href' => '?uc=dang-ky-nv',
    ],
    [
        'title' => 'Cập nhật nguyện vọng',
        'desc' => 'Điều chỉnh trường, hệ xét tuyển hoặc thứ tự ưu tiên trong thời hạn cổng mở (Thí sinh).',
        'icon' => '🔄',
        'href' => '?uc=cap-nhat-nv',
    ],
];

require __DIR__ . '/../module_template.php';
