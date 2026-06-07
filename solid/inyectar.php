<?php
require_once 'conexion.php';

echo "<h3>Iniciando inyección de 250 usuarios de prueba...</h3>";

try {
    // Desactivar el autocommit para hacer la inserción masiva ultra rápida
    $pdo->beginTransaction();

    // Preparar la consulta SQL
    $stmt = $pdo->prepare("INSERT INTO usuarios (nombre, correo, password_hash) VALUES (?, ?, ?)");

    // Generar la contraseña encriptada "123456" para todos los usuarios de prueba
    $password_fija = password_hash("123456", PASSWORD_BCRYPT);

    for ($i = 1; $i <= 250; $i++) {
        $nombre = "Usuario Prueba " . $i;
        $correo = "prueba" . $i . "@tradestream.com";

        $stmt->execute([$nombre, $correo, $password_fija]);
    }

    // Confirmar todos los registros en la base de datos
    $pdo->commit();
    echo "<p style='color: green; font-weight: bold;'>¡Éxito! Se han inyectado 250 usuarios correctamente en la tabla.</p>";
    echo "<p>Ya puedes borrar este archivo (inyectar.php) de tu proyecto.</p>";

} catch (Exception $e) {
    // Si algo falla, revertir los cambios
    $pdo->rollBack();
    die("Error al inyectar datos: " . $e->getMessage());
}
?>