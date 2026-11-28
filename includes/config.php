<?php
// Cấu hình giao diện dùng chung. Tích hợp DB/session hiện tại của nhóm tại đây.
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$baseUrl = (strpos($_SERVER['SCRIPT_NAME'] ?? '', '/modules/') !== false)
    ? '../'
    : '';
$siteName = 'Tuyển Sinh 10';
$examName = 'Kỳ tuyển sinh năm 2027';
$currentUser = $_SESSION['user'] ?? [
    'name' => 'Người dùng demo',
    'role' => 'Cán bộ quản lý',
];
$currentPage = $currentPage ?? 'dashboard';
