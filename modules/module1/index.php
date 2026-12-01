<?php
require_once __DIR__ . '/../../includes/config.php';

$currentPage = 'module1';
$pageTitle = 'Hồ sơ & Nguyện vọng';
$currentRole = $_SESSION['vaiTro'] ?? '';

if ($currentRole === 'VT_SO') {
    $pageDescription = 'Chức năng quản lý chỉ tiêu tuyển sinh cấp Sở.';
    $features = [[
        'title' => 'Phân bổ chỉ tiêu tuyển sinh',
        'desc' => 'Thiết lập và phê duyệt chỉ tiêu theo trường THPT.',
        'icon' => '🎯',
        'href' => '#',
    ]];
} else {
    $pageDescription = 'Quản lý nguyện vọng dự tuyển của thí sinh.';
    $features = [
        [
            'title' => 'Đăng ký nguyện vọng',
            'desc' => 'Chọn trường và hệ xét tuyển theo thứ tự ưu tiên.',
            'icon' => '📝',
            'href' => '#',
        ],
        [
            'title' => 'Cập nhật nguyện vọng',
            'desc' => 'Điều chỉnh nguyện vọng trong thời hạn đăng ký.',
            'icon' => '🔄',
            'href' => '#',
        ],
    ];
}

require __DIR__ . '/../module_template.php';
?>
