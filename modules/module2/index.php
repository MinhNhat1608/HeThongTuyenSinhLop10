<?php
$currentPage = 'module2';
$pageTitle = 'Tổ chức kỳ thi';
$features = [
    [
        'title' => 'Quản lý địa điểm thi',
        'desc' => 'Thêm, sửa, xóa và tra cứu địa điểm thi.',
        'icon' => '🏫',
        'href' => '#',
    ],
    [
        'title' => 'Phân bổ thí sinh & phòng thi',
        'desc' => 'Sắp xếp thí sinh, phòng thi và số báo danh.',
        'icon' => '👥',
        'href' => '#',
    ],
    [
        'title' => 'Phân công nhân sự coi thi',
        'desc' => 'Quản lý phân công giám thị.',
        'icon' => '🧑‍🏫',
        'href' => '#',
    ],
    [
        'title' => 'Quản lý Hội đồng ra đề thi',
        'desc' => 'Quản lý hội đồng ra đề.',
        'icon' => '📝',
        'href' => '#',
    ],
];
require __DIR__ . '/../module_template.php';
?>
