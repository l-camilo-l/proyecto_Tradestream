<?php
session_start();
require_once 'conexion.php';

// Control de acceso: si no hay sesión activa, redirigir al login
if (!isset($_SESSION['correo'])) {
    header("Location: index.php");
    exit();
}

// Capturar el nombre del usuario asignado en el login (o usar el correo si no está definido)
$usuario_actual = isset($_SESSION['nombre']) ? $_SESSION['nombre'] : $_SESSION['correo'];

// Procesar registro de nueva autoparte si se envía el formulario
$mensaje_registro = "";
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['registrar_autoparte'])) {
    $sku = trim($_POST['sku'] ?? '');
    $nombre = trim($_POST['nombre'] ?? '');
    $marca = trim($_POST['marca'] ?? '');
    $stock = intval($_POST['stock'] ?? 0);
    $precio = floatval($_POST['precio'] ?? 0);

    if (!empty($sku) && !empty($nombre) && !empty($marca)) {
        try {
            $stmt = $pdo->prepare("INSERT INTO inventario (sku, nombre, marca, stock, precio) VALUES (?, ?, ?, ?, ?)");
            $stmt->execute([$sku, $nombre, $marca, $stock, $precio]);
            $mensaje_registro = "<div style='background-color: #f0fdf4; color: #166534; padding: 12px; border-radius: 6px; font-size: 14px; margin-bottom: 20px; border: 1px solid #bbf7d0;'>Autoparte registrada con éxito.</div>";
        } catch (PDOException $e) {
            if ($e->getCode() == 23000) {
                $mensaje_registro = "<div style='background-color: #fef2f2; color: #991b1b; padding: 12px; border-radius: 6px; font-size: 14px; margin-bottom: 20px; border: 1px solid #fca5a5;'>Error: El código SKU ya se encuentra registrado.</div>";
            } else {
                $mensaje_registro = "<div style='background-color: #fef2f2; color: #991b1b; padding: 12px; border-radius: 6px; font-size: 14px; margin-bottom: 20px; border: 1px solid #fca5a5;'>Error al registrar: " . $e->getMessage() . "</div>";
            }
        }
    }
}

// CONSULTAS DINÁMICAS PARA LOS INDICADORES (KPIs)
// 1. Total de ítems únicos registrados
$query_items = $pdo->query("SELECT COUNT(*) as total FROM inventario");
$total_items = $query_items->fetch()['total'] ?? 0;

// 2. Alertas de stock bajo (Menor a 10 unidades)
$query_alertas = $pdo->query("SELECT COUNT(*) as alertas FROM inventario WHERE stock < 10");
$total_alertas = $query_alertas->fetch()['alertas'] ?? 0;

// 3. Total de unidades físicas en stock
$query_unidades = $pdo->query("SELECT SUM(stock) as unidades FROM inventario");
$total_unidades = $query_unidades->fetch()['unidades'] ?? 0;

// 4. Valorización total de la bodega (Suma de stock * precio)
$query_valor = $pdo->query("SELECT SUM(stock * precio) as valorizacion FROM inventario");
$total_valorizacion = $query_valor->fetch()['valorizacion'] ?? 0.00;

// Consultar todas las existencias para la tabla principal
$query_maestro = $pdo->query("SELECT * FROM inventario ORDER BY id DESC");
$productos = $query_maestro->fetchAll();
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tradestream - Panel de Control de Logística</title>
</head>
<body style="background-color: #f3f4f6; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; color: #111827;">

    <header style="background-color: #ffffff; padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #e5e7eb; box-shadow: 0 1px 3px rgba(0,0,0,0.02);">
        <div>
            <span style="font-size: 24px; font-weight: 800; color: #111827; letter-spacing: -0.5px;">Trade<span style="color: #6b7280; font-weight: 400;">stream</span></span>
        </div>
        <div style="display: flex; align-items: center; gap: 20px;">
            <span style="color: #374151; font-size: 14px; font-weight: 500;">Usuario: <strong style="color: #111827;"><?php echo htmlspecialchars($usuario_actual); ?></strong></span>
            <a href="logout.php" style="background-color: #ef4444; color: #ffffff; padding: 8px 16px; border-radius: 6px; text-decoration: none; font-size: 13px; font-weight: 600; transition: background 0.2s;">Cerrar Sesión</a>
        </div>
    </header>

    <main style="max-width: 1300px; margin: 40px auto; padding: 0 20px; display: flex; flex-direction: column; gap: 30px;">
        
        <div>
            <h1 style="margin: 0; font-size: 28px; font-weight: 700; color: #111827;">Panel de Control de Logística</h1>
            <p style="margin: 5px 0 0 0; color: #6b7280; font-size: 14px;">Gestión e Inventario General de Autopartes.</p>
        </div>

        <?php echo $mensaje_registro; ?>

        <section style="display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 20px;">
            
            <div style="background-color: #ffffff; padding: 24px; border-radius: 12px; border: 1px solid #e5e7eb; box-shadow: 0 2px 4px rgba(0,0,0,0.01);">
                <p style="margin: 0; text-transform: uppercase; color: #6b7280; font-size: 12px; font-weight: 700; letter-spacing: 0.5px;">Ítems Registrados</p>
                <h2 style="margin: 10px 0 0 0; font-size: 36px; font-weight: 700; color: #111827;"><?php echo $total_items; ?></h2>
            </div>

            <div style="background-color: #ffffff; padding: 24px; border-radius: 12px; border: 1px solid #e5e7eb; box-shadow: 0 2px 4px rgba(0,0,0,0.01);">
                <p style="margin: 0; text-transform: uppercase; color: #6b7280; font-size: 12px; font-weight: 700; letter-spacing: 0.5px;">Alertas de Stock Bajo (&lt; 10)</p>
                <h2 style="margin: 10px 0 0 0; font-size: 36px; font-weight: 700; color: <?php echo $total_alertas > 0 ? '#dc2626' : '#166534'; ?>;"><?php echo $total_alertas; ?></h2>
            </div>

            <div style="background-color: #ffffff; padding: 24px; border-radius: 12px; border: 1px solid #e5e7eb; box-shadow: 0 2px 4px rgba(0,0,0,0.01);">
                <p style="margin: 0; text-transform: uppercase; color: #6b7280; font-size: 12px; font-weight: 700; letter-spacing: 0.5px;">Total Unidades en Stock</p>
                <h2 style="margin: 10px 0 0 0; font-size: 36px; font-weight: 700; color: #111827;"><?php echo number_format($total_unidades); ?></h2>
            </div>

            <div style="background-color: #ffffff; padding: 24px; border-radius: 12px; border: 1px solid #e5e7eb; box-shadow: 0 2px 4px rgba(0,0,0,0.01);">
                <p style="margin: 0; text-transform: uppercase; color: #6b7280; font-size: 12px; font-weight: 700; letter-spacing: 0.5px;">Valorización de Bodega</p>
                <h2 style="margin: 10px 0 0 0; font-size: 32px; font-weight: 700; color: #111827;">$ <?php echo number_format($total_valorizacion, 0, ',', '.'); ?></h2>
            </div>
        </section>

        <section style="display: grid; grid-template-columns: 1fr 2fr; gap: 30px; align-items: start;">
            
            <div style="background-color: #ffffff; padding: 30px; border-radius: 12px; border: 1px solid #e5e7eb; box-shadow: 0 4px 6px rgba(0,0,0,0.01);">
                <h3 style="margin-top: 0; margin-bottom: 20px; font-size: 18px; font-weight: 600; color: #111827;">Registrar Entrada de Autoparte</h3>
                
                <form action="dashboard.php" method="POST" style="display: flex; flex-direction: column; gap: 14px;">
                    <input type="hidden" name="registrar_autoparte" value="1">
                    
                    <div>
                        <label style="display: block; font-size: 12px; font-weight: 600; color: #4b5563; margin-bottom: 5px;">Código SKU (Único):</label>
                        <input type="text" name="sku" placeholder="Ej: SKU-FREN-04" required style="width: 100%; box-sizing: border-radius; padding: 10px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 14px; outline: none; box-sizing: border-box;">
                    </div>

                    <div>
                        <label style="display: block; font-size: 12px; font-weight: 600; color: #4b5563; margin-bottom: 5px;">Nombre de la Autoparte:</label>
                        <input type="text" name="nombre" placeholder="Ej: Pastillas de Freno" required style="width: 100%; box-sizing: border-radius; padding: 10px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 14px; outline: none; box-sizing: border-box;">
                    </div>

                    <div>
                        <label style="display: block; font-size: 12px; font-weight: 600; color: #4b5563; margin-bottom: 5px;">Marca Homologada:</label>
                        <input type="text" name="marca" placeholder="Ej: AKT / Gabriel" required style="width: 100%; box-sizing: border-radius; padding: 10px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 14px; outline: none; box-sizing: border-box;">
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 10px;">
                        <div>
                            <label style="display: block; font-size: 12px; font-weight: 600; color: #4b5563; margin-bottom: 5px;">Cantidad Inicial:</label>
                            <input type="number" name="stock" min="0" placeholder="0" required style="width: 100%; padding: 10px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 14px; outline: none; box-sizing: border-box;">
                        </div>
                        <div>
                            <label style="display: block; font-size: 12px; font-weight: 600; color: #4b5563; margin-bottom: 5px;">Precio Unitario ($):</label>
                            <input type="number" step="0.01" name="precio" min="0" placeholder="0.00" required style="width: 100%; padding: 10px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 14px; outline: none; box-sizing: border-box;">
                        </div>
                    </div>

                    <button type="submit" style="margin-top: 10px; padding: 12px; background-color: #111827; color: #ffffff; border: none; border-radius: 6px; font-weight: 600; cursor: pointer; font-size: 14px; transition: background 0.2s; text-align: center;">
                        Guardar en Inventario
                    </button>
                </form>
            </div>

            <div style="background-color: #ffffff; padding: 30px; border-radius: 12px; border: 1px solid #e5e7eb; box-shadow: 0 4px 6px rgba(0,0,0,0.01); overflow-x: auto;">
                <h3 style="margin-top: 0; margin-bottom: 20px; font-size: 18px; font-weight: 600; color: #111827;">Listado Maestro de Existencias</h3>
                
                <table style="width: 100%; border-collapse: collapse; text-align: left; font-size: 14px;">
                    <thead>
                        <tr style="border-bottom: 2px solid #e5e7eb; color: #4b5563;">
                            <th style="padding: 12px 8px; font-weight: 600;">SKU</th>
                            <th style="padding: 12px 8px; font-weight: 600;">Descripción / Repuesto</th>
                            <th style="padding: 12px 8px; font-weight: 600;">Marca</th>
                            <th style="padding: 12px 8px; font-weight: 600; text-align: center;">Stock</th>
                            <th style="padding: 12px 8px; font-weight: 600; text-align: right;">Precio Unitario</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (count($productos) > 0): ?>
                            <?php foreach ($productos as $row): ?>
                                <tr style="border-bottom: 1px solid #f3f4f6; hover:background-color: #f9fafb;">
                                    <td style="padding: 14px 8px; font-family: monospace; color: #4b5563; font-weight: 600;"><?php echo htmlspecialchars($row['sku']); ?></td>
                                    <td style="padding: 14px 8px; font-weight: 600; color: #111827;"><?php echo htmlspecialchars($row['nombre']); ?></td>
                                    <td style="padding: 14px 8px; color: #4b5563;"><?php echo htmlspecialchars($row['marca']); ?></td>
                                    
                                    <td style="padding: 14px 8px; text-align: center;">
                                        <?php if ($row['stock'] < 10): ?>
                                            <span style="background-color: #fef2f2; color: #b91c1c; padding: 4px 10px; border-radius: 50px; font-size: 12px; font-weight: 700; border: 1px solid #fee2e2;">
                                                <?php echo $row['stock']; ?> u.
                                            </span>
                                        <?php else: ?>
                                            <span style="background-color: #f0fdf4; color: #166534; padding: 4px 10px; border-radius: 50px; font-size: 12px; font-weight: 600;">
                                                <?php echo $row['stock']; ?> u.
                                            </span>
                                        <?php endif; ?>
                                    </td>
                                    
                                    <td style="padding: 14px 8px; text-align: right; font-weight: 600; color: #111827;">
                                        $ <?php echo number_format($row['precio'], 0, ',', '.'); ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        <?php else: ?>
                            <tr>
                                <td colspan="5" style="padding: 30px; text-align: center; color: #9ca3af;">No hay autopartes registradas en el inventario.</td>
                            </tr>
                        <?php endif; ?>
                    </tbody>
                </table>
            </div>
        </section>
    </main>

</body>
</html>