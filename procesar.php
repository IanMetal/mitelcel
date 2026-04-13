<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once "conexion.php"; 

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require 'PHPMailer/src/Exception.php';
require 'PHPMailer/src/PHPMailer.php';
require 'PHPMailer/src/SMTP.php';

if (isset($_POST['enviar'])) {

    $nombre   = htmlspecialchars($_POST['nombre']);
    $telefono = htmlspecialchars($_POST['telefono']);
    $correo   = filter_var($_POST['correo'], FILTER_VALIDATE_EMAIL);
    $password = password_hash($_POST['password'], PASSWORD_DEFAULT); 

    if (!$correo) {
        die("Correo inválido.");
    }

    //  GUARDAR EN BASE DE DATOS
    $sql = "INSERT INTO usuarios (nombre, telefono, correo, password)
            VALUES ('$nombre','$telefono','$correo','$password')";

    if(!$conexion->query($sql)){
        die("Error al registrar: " . $conexion->error);
    }

    //  ENVIAR CORREO
    $mail = new PHPMailer(true);

    try {

        $mail->isSMTP();
        $mail->Host       = 'smtp.gmail.com';
        $mail->SMTPAuth   = true;
        $mail->Username   = 'obedamaro6@gmail.com';
        $mail->Password   = 'dufpugisgauthnhk';
        $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
        $mail->Port       = 587;

        $mail->setFrom('obedamaro6@gmail.com', 'Sistema Web');
        $mail->addAddress($correo, $nombre);

        $mail->isHTML(true);
        $mail->Subject = 'Datos recibidos';
        $mail->Body = "
        <h2>Bienvenido $nombre</h2>
        <p>Tu registro fue exitoso.</p>
        ";

        $mail->send();

        echo "<script>alert('Registro exitoso'); window.location='index.php';</script>";

    } catch (Exception $e) {
        echo "Error al enviar correo: {$mail->ErrorInfo}";
    }
}
?>

