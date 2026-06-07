<?php
// 1. IMPORTANTE: Iniciar sesión antes de cualquier salida de texto
session_start();
require_once 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Capturar y limpiar los datos enviados por el formulario
    $correo = trim($_POST['correo'] ?? '');
    $password = trim($_POST['password'] ?? '');

    if (!empty($correo) && !empty($password)) {
        try {
            // Consultar si el correo existe en la base de datos
            $stmt = $pdo->prepare("SELECT * FROM usuarios WHERE correo = ?");
            $stmt->execute([$correo]);
            $usuario = $stmt->fetch();

            // Verificar si el usuario existe y si la contraseña coincide con el hash encriptado
            if ($usuario && password_verify($password, $usuario['password_hash'])) {
                
                // Definir las variables de sesión que el dashboard requiere para validar el acceso
                $_SESSION['correo'] = $usuario['correo'];
                $_SESSION['nombre'] = $usuario['nombre'];

                // Redirigir de inmediato al Panel de Logística
                header("Location: dashboard.php");
                exit();
            } else {
                // Si las credenciales son incorrectas, regresa con una alerta por URL
                header("Location: index.php?error=credenciales");
                exit();
            }
        } catch (PDOException $e) {
            die("Error crítico en el sistema: " . $e->getMessage());
        }
    } else {
        header("Location: index.php?error=vacios");
        exit();
    }
} else {
    header("Location: index.php");
    exit();
}
?>