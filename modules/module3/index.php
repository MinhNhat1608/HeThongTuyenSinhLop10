<?php
// Module 3: Công tác chấm thi. config.php lo session, đăng nhập và phân quyền (VT_SO).
require_once __DIR__ . '/../../includes/config.php';

$currentPage = 'module3';
$pageTitle = 'Công tác chấm thi';
$features = [
    ['title' => 'Cập nhật dữ liệu phách & mã bì', 'desc' => 'Quản lý mã phách, mã bì phục vụ chấm thi.', 'icon' => '🔐', 'href' => '?tab=phach'],
    ['title' => 'Quản lý nhân sự chấm thi', 'desc' => 'Quản lý danh sách cán bộ chấm thi.', 'icon' => '👨‍💼', 'href' => '?tab=nhansu'],
    ['title' => 'Phân công Hội đồng chấm thi', 'desc' => 'Phân công nhân sự theo môn thi.', 'icon' => '📝', 'href' => '?tab=phancong'],
];

$view = $_REQUEST['tab'] ?? '';
if (!in_array($view, ['phach', 'nhansu', 'phancong'], true)) {
    require __DIR__ . '/../module_template.php';
    return;
}
require __DIR__ . '/backend.php';
require __DIR__ . '/views.php';
