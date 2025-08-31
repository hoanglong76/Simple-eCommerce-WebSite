<?php
$dsn = 'mysql:host=localhost;dbname=shop;charset=utf8';
$user = 'root';   // mặc định XAMPP
$pass = '';       // nếu bạn có đặt password MySQL thì điền vào đây

$options = array(
    PDO::MYSQL_ATTR_INIT_COMMAND => 'SET NAMES utf8',
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, // báo lỗi rõ ràng
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC // fetch theo dạng mảng kết hợp
);

try {
    $con = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $e) {
    die('❌ Kết nối Database thất bại: ' . $e->getMessage());
}
?>
