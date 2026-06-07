<?php
session_start();
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tradestream - Iniciar Sesión</title>
</head>
<body style="background-color: #f3f4f6; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh;">

    <div style="background-color: #ffffff; padding: 40px; border-radius: 12px; width: 360px; box-shadow: 0 4px 20px rgba(0,0,0,0.06); border: 1px solid #e5e7eb; text-align: center;">
        
        <div style="margin-bottom: 30px;">
            <span style="font-size: 30px; font-weight: 800; color: #111827; letter-spacing: -1px;">Trade<span style="color: #6b7280; font-weight: 400;">stream</span></span>
            <p style="color: #9ca3af; margin: 5px 0 0 0; font-size: 13px; text-transform: uppercase; letter-spacing: 1px;">Gestión de Autopartes</p>
        </div>

        <?php if (isset($_GET['msg']) && $_GET['msg'] == 'registrado'): ?>
            <div style="background-color: #f0fdf4; color: #166534; padding: 12px; border-radius: 6px; font-size: 14px; margin-bottom: 20px; border: 1px solid #bbf7d0;">
                ¡Cuenta creada con éxito! Por favor, ingresa.
            </div>
        <?php endif; ?>

        <?php if (isset($_GET['error']) && $_GET['error'] == 'login_incorrecto'): ?>
            <div style="background-color: #fef2f2; color: #991b1b; padding: 12px; border-radius: 6px; font-size: 14px; margin-bottom: 20px; border: 1px solid #fca5a5;">
                Correo o contraseña incorrectos.
            </div>
        <?php endif; ?>

        <h3 style="color: #111827; margin-bottom: 25px; font-size: 20px; font-weight: 600;">Ingreso al Sistema</h3>
        
        <form action="login.php" method="POST" style="display: flex; flex-direction: column; gap: 16px;">
            <input type="email" name="correo" placeholder="Correo Electrónico" required 
                   style="padding: 14px; border-radius: 6px; border: 1px solid #d1d5db; background-color: #ffffff; color: #374151; font-size: 14px; outline: none;">
            
            <input type="password" name="password" placeholder="Contraseña" required 
                   style="padding: 14px; border-radius: 6px; border: 1px solid #d1d5db; background-color: #ffffff; color: #374151; font-size: 14px; outline: none;">
            
            <button type="submit" style="padding: 14px; background-color: #111827; color: #ffffff; border: none; border-radius: 6px; font-weight: bold; cursor: pointer; font-size: 15px; margin-top: 8px; transition: background 0.2s;">
                Ingresar al Sistema
            </button>
        </form>

        <p style="color: #6b7280; margin-top: 30px; font-size: 13px;">
            ¿No tienes cuenta? <a href="registro_view.php" style="color: #111827; text-decoration: underline; font-weight: 600;">Regístrate aquí</a>
        </p>
    </div>

</body>
</html>