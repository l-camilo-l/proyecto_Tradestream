<?php
require_once 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nombre = $_POST['nombre'] ?? '';
    $correo = $_POST['correo'] ?? '';
    $password = $_POST['password'] ?? '';

    if (!empty($nombre) && !empty($correo) && !empty($password)) {
        $password_hash = password_hash($password, PASSWORD_BCRYPT);

        try {
            $stmt = $pdo->prepare("INSERT INTO usuarios (nombre, correo, password_hash) VALUES (?, ?, ?)");
            $stmt->execute([$nombre, $correo, $password_hash]);
            
            // Redirección limpia al index enviando una variable por URL
            header("Location: index.php?msg=registrado");
            exit();
            
        } catch (PDOException $e) {
            echo "Error en la persistencia de datos: " . $e->getMessage();
        }
    } else {
        echo "Campos incompletos.";
    }
}
?>