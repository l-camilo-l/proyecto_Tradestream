<?php
session_start();
session_unset();
session_destroy(); // Destruye todas las variables de sesión
header("Location: index.php"); // Redirige de vuelta al login blanco
exit();
?>