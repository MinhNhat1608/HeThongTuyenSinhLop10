<?php
$dbHost = 'localhost';
$dbName = 'he_thong_tuyen_sinh_10';
$dbUser = 'root';
$dbPass = '';

try {
    $pdo = new PDO(
        'mysql:host=' . $dbHost . ';dbname=' . $dbName . ';charset=utf8',
        $dbUser,
        $dbPass,
        array(
            PDO::MYSQL_ATTR_INIT_COMMAND => 'SET NAMES utf8',
        )
    );
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    die('Không thể kết nối CSDL: ' . $e->getMessage());
}