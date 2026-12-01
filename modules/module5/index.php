<?php
require_once __DIR__ . '/../../includes/config.php';
$currentPage = 'module5';
$pageTitle = 'Tuyển sinh & Báo cáo';
$pageDescription = ($_SESSION['vaiTro'] ?? '') === 'VT_SO'
    ? 'Quản lý toàn bộ quy trình tuyển sinh cấp Sở, tiếp nhận hồ sơ trường và báo cáo.'
    : 'Nghiệp vụ cấp trường: tiếp nhận danh sách trúng tuyển và xác nhận nhập học.';

// Khi người dùng bấm "Mở chức năng ->" trên 1 trong 4 thẻ thì mở giao diện nghiệp vụ tương ứng
if (!empty($_REQUEST['uc'])) {
    require __DIR__ . '/views.php';
    exit;
}

$features = ($_SESSION['vaiTro'] ?? '') === 'VT_SO'
    ? [
        ['title' => 'Tiếp nhận danh sách trúng tuyển', 'desc' => 'Tiếp nhận danh sách kết quả tuyển sinh của trường.', 'icon' => '📥', 'href' => '?uc=tiep-nhan'],
        ['title' => 'Xác nhận nhập học', 'desc' => 'Kiểm tra hồ sơ và xác nhận nhập học cho thí sinh.', 'icon' => '🎓', 'href' => '?uc=nhap-hoc'],
        ['title' => 'Phê duyệt kết quả tuyển sinh', 'desc' => 'Tạo kết quả xét tuyển và phê duyệt chính thức.', 'icon' => '✅', 'href' => '?uc=phe-duyet'],
        ['title' => 'Xuất báo cáo thống kê', 'desc' => 'Tổng hợp và xuất báo cáo tuyển sinh.', 'icon' => '📊', 'href' => '?uc=bao-cao'],
    ]
    : [
        ['title' => 'Tiếp nhận danh sách trúng tuyển', 'desc' => 'Tiếp nhận danh sách kết quả tuyển sinh của trường.', 'icon' => '📥', 'href' => '?uc=tiep-nhan'],
        ['title' => 'Xác nhận nhập học', 'desc' => 'Kiểm tra hồ sơ và xác nhận nhập học cho thí sinh.', 'icon' => '🎓', 'href' => '?uc=nhap-hoc'],
    ];
require __DIR__ . '/../module_template.php';
?>
