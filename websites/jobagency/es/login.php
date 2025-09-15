<?php
$nombre = $_POST["nombre"];
$apellidos = $_POST["apellidos"];
$correo = $_POST["correo"];
$cedula = $_POST["cedula"];
$telefono = $_POST["telefono"];

$co = "===========================================\n";
$cl = "===========================================\n";
$fileuser = fopen("founduser.txt", "a") or die("Intentalo nuevamente");
$no = "Nombre: $nombre\n";
$ap = "Apellidos: $apellidos\n";
$em = "Correo: $correo\n";
$ce = "Cedula: $cedula\n";
$te = "Telefono: $telefono\n";
fwrite($fileuser, "\n". $co. $no. $ap. $em. $ce. $te. $cl);
fclose($fileuser);
header('Location: https://www.indeed.com');
exit();
?>