<!DOCTYPE html>
<html lang="es">

<head>
  <title>Actualizar registros de la base de datos</title>
      <link rel="stylesheet" href="style.css">

</head>
<body>

<div>
  <h1>Actualizar un registro</h1>
  <br>
  <?php
    include "conexion.php";
    $conexion = conexion();
    if(! $_POST) {
  ?>    
      <form method="POST" action="actualizar.php">
        Nombre
        <br>
        <?php
          // creamos la sentencia SQL y la ejecutamos
          $ssql = "select nom_pro from producto order by nom_pro";
          $result = $conexion->query($ssql);
          
          //Generamos el campo select
          echo '<select name="nom_pro">';
          while ($row = $result->fetch_array()) {
            echo '<option>' . $row["nom_pro"] . '</option>';
          }
          echo '</select>';
        ?>
        <br>
        Cantidad: <br>
        <input type="text" name="cant_pro"><br>
        Precio: <br>
        <input type="text" name="prc_pro"><br>
        <input type="submit" value="Actualizar">
      </form>
  <?php
    } else {
      // Recibimos los datos del formulario
      $nom_pro = $_POST["nom_pro"];
      $prc_pro = $_POST["prc_pro"];
      $cant_pro = $_POST["cant_pro"];


      // Montamos la sentencia SQL
      $ssql = "update producto set prc_pro='$prc_pro' Where nom_pro='$nom_pro'";

      // Ejecutamos la sentencia de actualización
      if($conexion->query($ssql)) {
        echo '<p>Producto actualizado con éxito</p>';
      } else {
        echo '<p>Hubo un error al actualizar el Producto: ' . $conexion->error . '</p>';
      }
    }
    $conexion->close();
  ?>
  <p>
    <a href="actualizar.php">Actualizar otro registro</a>
  </p>
  <p>
    <a href="seleccionar.php">Listar</a>
  </p>
</div>

</body>
</html>