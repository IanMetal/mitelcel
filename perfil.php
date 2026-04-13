<?php

error_reporting(E_ALL);
ini_set('display_errors', 1);

session_start();

//echo "<pre>";
//var_dump($_SESSION);
//echo "</pre>";
//exit();


include("conexion.php");

/* VERIFICAR SESIÓN */
if(!isset($_SESSION['id'])){
    header("Location: login.php");
    exit();
}

$id_usuario = $_SESSION['id'];

/* OBTENER DATOS DEL USUARIO */
$query = "SELECT * FROM usuarios WHERE id = '$id_usuario'";
$resultado = $conexion->query($query);
$usuario = $resultado->fetch_assoc();

/* FOTO POR DEFECTO */
$foto = "https://cdn-icons-png.flaticon.com/512/149/149071.png";

if(!empty($usuario['foto'])){
    $foto = $usuario['foto'];
}

/* PROCESAR SUBIDA DE FOTO */
if(isset($_POST['subir_foto'])){

    $nombreArchivo = $_FILES['foto']['name'];
    $rutaTemporal = $_FILES['foto']['tmp_name'];

    $carpetaDestino = "uploads/";

    if(!is_dir($carpetaDestino)){
        mkdir($carpetaDestino, 0777, true);
    }

    $rutaFinal = $carpetaDestino . time() . "_" . $nombreArchivo;

    if(move_uploaded_file($rutaTemporal, $rutaFinal)){

        $update = "UPDATE usuarios SET foto='$rutaFinal' WHERE id='$id_usuario'";
        $conexion->query($update);

        header("Location: perfil.php");
        exit();
    }
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Mi Perfil</title>

<style>

body{
    margin:0;
    font-family: 'Segoe UI', Arial, sans-serif;
    background: linear-gradient(135deg, #d9c6f3, #f3e5f5);
}

.header{
    background:#6a1b9a;
    color:white;
    padding:20px 50px;
    font-size:26px;
    font-weight:700;
}

.perfil-container{
    display:flex;
    justify-content:center;
    align-items:center;
    height:85vh;
}

.perfil-card{
    background:white;
    width:500px;
    padding:40px;
    border-radius:25px;
    box-shadow:0 20px 50px rgba(0,0,0,0.15);
    text-align:center;
}

.perfil-card h2{
    margin-bottom:20px;
    color:#6a1b9a;
}

.foto-perfil{
    width:140px;
    height:140px;
    border-radius:50%;
    object-fit:cover;
    margin-bottom:20px;
    border:4px solid #6a1b9a;
}

.dato{
    background:#f3e5f5;
    padding:15px;
    border-radius:15px;
    margin:15px 0;
    text-align:left;
}

.dato strong{
    color:#6a1b9a;
}

.btn{
    margin-top:15px;
    padding:10px 20px;
    border:none;
    border-radius:30px;
    background:#6a1b9a;
    color:white;
    cursor:pointer;
    font-weight:600;
    transition:0.3s;
}

.btn:hover{
    background:#4a0072;
}

input[type="file"]{
    margin-top:10px;
}

.header{
    background:#6a1b9a;
    color:white;
    padding:20px 50px;
    font-size:26px;
    font-weight:700;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.btn-volver{
    background:white;
    color:#6a1b9a;
    padding:8px 18px;
    border-radius:20px;
    text-decoration:none;
    font-size:14px;
    font-weight:600;
    transition:0.3s;
}

.btn-volver:hover{
    background:#f3e5f5;
}
</style>
</head>
<body>

<div class="header">
    <div>MI SISTEMA - Mi Perfil</div>
    <a href="index.php" class="btn-volver">⬅ Volver al Inicio</a>
</div>

<div class="perfil-container">
    <div class="perfil-card">

        <h2>Mi Información</h2>

        <img src="<?php echo $foto; ?>" class="foto-perfil">

        <!-- FORM PARA SUBIR FOTO -->
        <form method="POST" enctype="multipart/form-data">
            <input type="file" name="foto" required>
            <br>
            <button type="submit" name="subir_foto" class="btn">Cambiar Foto</button>
        </form>

        <div class="dato">
            <strong>Nombre:</strong><br>
            <?php echo $usuario['nombre']; ?>
        </div>

        <div class="dato">
            <strong>Teléfono:</strong><br>
            <?php echo $usuario['telefono']; ?>
        </div>

        <div class="dato">
            <strong>Correo:</strong><br>
            <?php echo $usuario['correo']; ?>
        </div>

        <form action="logout.php" method="POST">
            <button class="btn">Cerrar Sesión</button>
        </form>

    </div>
</div>

</body>
</html>