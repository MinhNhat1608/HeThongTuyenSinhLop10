<?php
$currentPage = 'module3';
$pageTitle = 'Công tác chấm thi';
$features = [
    [
        'title' => 'Cập nhật dữ liệu phách & mã bì',
        'desc' => 'Quản lý mã phách, mã bì phục vụ chấm thi.',
        'icon' => '🔐',
        'href' => '#',
    ],
    [
        'title' => 'Quản lý nhân sự chấm thi',
        'desc' => 'Quản lý danh sách cán bộ chấm thi.',
        'icon' => '👨‍💼',
        'href' => '#',
    ],
    [
        'title' => 'Phân công Hội đồng chấm thi',
        'desc' => 'Phân công nhân sự theo môn thi.',
        'icon' => '📝',
        'href' => '#',
    ],
];
require __DIR__ . '/../module_template.php';
?>
