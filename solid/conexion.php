<?php
$host = 'localhost';
$db = 'db_usuarios_tradestream';
$user = 'root'; // Usuario por defecto en XAMPP
$password = ''; // Por defecto en XAMPP viene vacío

try {
    // Conexión usando PDO (más seguro y moderno)
    $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8", $user, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die("Error crítico de conexión: " . $e->getMessage());
}
?>