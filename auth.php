<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Lógica para el botón ENTRAR
    if (isset($_POST['login'])) {
        $telefono = $_POST['tel'];
        $password = $_POST['pass'];
        
        // Simulación de validación
        echo "Intentando iniciar sesión con: " . htmlspecialchars($telefono);
    }

    // Lógica para el botón REGÍSTRATE
    if (isset($_POST['register'])) {
        $nombre = $_POST['nombre'];
        $tel_reg = $_POST['tel_reg'];
        $correo = $_POST['correo'];
        $pass_reg = $_POST['pass_reg'];

        echo "<h2>Registro Recibido</h2>";
        echo "Nombre: $nombre <br>";
        echo "Teléfono: $tel_reg <br>";
        echo "Email: $correo <br>";
        echo "<p>¡Usuario creado exitosamente!</p>";
        echo "<a href='index.php'>Regresar al login</a>";
    }
}
?>