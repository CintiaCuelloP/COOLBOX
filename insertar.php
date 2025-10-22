<!DOCTYPE html>
<html lang="es">
<head>
  <title>Insertar</title>
      <link rel="stylesheet" href="style.css">

</head>
<body>
  <?php
  if (!$_POST) {
  ?>
    <div>
      <h1>Insertar un producto</h1>
      <br>
      <form method="POST" action="insertar.php">
        Código:
        <br>
        <input type="text" name="cod_pro"><br>
        Nombre:
        <br>
        <input type="text" name="nom_pro">
        <br>
        Marca:
        <br>
        <input type="text" name="mar_pro"><br>
        Precio:
        <br>
        <input type="text" name="prc_pro">
        <br>
        Cantidad: <br>
        <input type="text" name="cant_pro">
        <br>
        <input type="submit" value="Insertar">
      </form>
    </div>
  <?php
  } else {
    include "conexion.php";
    $conexion = conexion();

    // Recuperamos los datos del formulario
    $cod_pro = $_POST["cod_pro"];
    $nom_pro = $_POST["nom_pro"];
    $mar_pro = $_POST["mar_pro"];
    $prc_pro = $_POST["prc_pro"];
    $cant_pro = $_POST["cant_pro"];

    // Componemos la sentencia SQL
    $ssql = "insert into producto (cod_pro,nom_pro,mar_pro,prc_pro,cant_pro) 
    values ('$cod_pro','$nom_pro','$mar_pro','$prc_pro','$cant_pro')";

    // Ejecutamos la sentencia y comprobamos si ha ido bien
    if($conexion->query($ssql)) {
      echo "<p>Registro insertado con éxito</p>";
    } else {
      echo "<p>Hubo un error al ejecutar la sentencia de inserción: {$conexion->error}</p>";
    }
    $conexion->close();
  ?>
  <p><a href="insertar.php">Volver al formulario</a></p>
  <?php
  }
  ?>
</body>
</html>
