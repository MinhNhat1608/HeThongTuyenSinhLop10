<?php
// Cấu hình giao diện dùng chung. Tích hợp DB/session hiện tại của nhóm tại đây.
if (!function_exists('session_status') || session_status() === PHP_SESSION_NONE) {
    @session_start();
}

$scriptName = isset($_SERVER['SCRIPT_NAME']) ? $_SERVER['SCRIPT_NAME'] : '';
$baseUrl = (strpos($scriptName, '/modules/') !== false)
    ? '../'
    : '';
$siteName = 'Tuyển Sinh 10';
$examName = 'Kỳ tuyển sinh năm 2027';
$currentUser = isset($_SESSION['user']) ? $_SESSION['user'] : array(
    'name' => 'Người dùng demo',
    'role' => 'Cán bộ quản lý',
);
$currentPage = isset($currentPage) ? $currentPage : 'dashboard';