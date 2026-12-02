<?php
require_once __DIR__ . '/../../includes/config.php';
$currentPage = 'module2';
$pageTitle = 'Tổ chức kỳ thi';
$pageDescription = 'Quản lý địa điểm thi, hội đồng ra đề thi, phân công nhân sự coi thi và phân bổ thí sinh vào phòng thi.';

if (!empty($_REQUEST['uc'])) {
    require __DIR__ . '/views.php';
    exit;
}

$features = [
    [
        'title' => 'Quản lý danh sách địa điểm thi',
        'desc' => 'Tải lên file Excel địa điểm thi, cập nhật, xóa và kiểm tra danh sách phòng thi.',
        'icon' => '🏫',
        'href' => '?uc=dia-diem',
    ],
    [
        'title' => 'Quản lý Hội đồng Ra đề thi',
        'desc' => 'Nhập Excel, cập nhật, xóa hội đồng ra đề và phân công cán bộ ra đề.',
        'icon' => '📝',
        'href' => '?uc=hoi-dong',
    ],
    [
        'title' => 'Phân công nhân sự coi thi',
        'desc' => 'Phân công Giám thị 1 và Giám thị 2 theo kỳ thi, điểm thi, ca thi và phòng thi.',
        'icon' => '🧑‍🏫',
        'href' => '?uc=phan-cong',
    ],
    [
        'title' => 'Phân bổ thí sinh vào phòng thi',
        'desc' => 'Kiểm tra sức chứa phòng thi, sắp xếp phòng thi và tự động đánh số báo danh.',
        'icon' => '👥',
        'href' => '?uc=phan-bo',
    ],
];
require __DIR__ . '/../module_template.php';
