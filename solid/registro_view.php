<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tradestream - Registro</title>
</head>
<body style="background-color: #f4f6f9; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh;">

    <div style="background-color: #ffffff; padding: 40px; border-radius: 12px; width: 360px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); border: 1px solid #e2e8f0; text-align: center;">
        
        <div style="margin-bottom: 25px;">
            <span style="font-size: 30px; font-weight: 800; color: #1e293b; letter-spacing: -1px;">Trade<span style="color: #64748b; font-weight: 400;">stream</span></span>
        </div>

        <h3 style="color: #1e293b; margin-bottom: 25px; font-size: 20px; font-weight: 600;">Crear Nueva Cuenta</h3>
        
        <form action="registro.php" method="POST" style="display: flex; flex-direction: column; gap: 16px;">
            <input type="text" name="nombre" placeholder="Nombre Completo" required 
                   style="padding: 14px; border-radius: 6px; border: 1px solid #cbd5e1; background-color: #fff; color: #334155; font-size: 14px; outline: none;">
            
            <input type="email" name="correo" placeholder="Correo Electrónico" required 
                   style="padding: 14px; border-radius: 6px; border: 1px solid #cbd5e1; background-color: #fff; color: #334155; font-size: 14px; outline: none;">
            
            <input type="password" name="password" placeholder="Contraseña de Acceso" required 
                   style="padding: 14px; border-radius: 6px; border: 1px solid #cbd5e1; background-color: #fff; color: #334155; font-size: 14px; outline: none;">
            
            <button type="submit" style="padding: 14px; background-color: #1e293b; color: #ffffff; border: none; border-radius: 6px; font-weight: bold; cursor: pointer; font-size: 15px; margin-top: 8px;">
                Crear Cuenta
            </button>
        </form>

        <p style="color: #64748b; margin-top: 30px; font-size: 13px;">
            ¿Ya eres miembro? <a href="index.php" style="color: #0f172a; text-decoration: underline; font-weight: 600;">Regresar al Login</a>
        </p>
    </div>

</body>
</html>