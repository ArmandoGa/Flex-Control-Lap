<!--#include file="Seguridad.asp"-->
<html>
<head>
<title>Registrar Usuarios</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
</head>
<body>
<form name="form1" method="post" action="ProcesarUsuarios.asp">
  <table border="1">
    <tr> 
      <td>Nombre:</td>
      <td><input type = "TEXT" name = "nombreUsuario"></td>
      <td> <div align="center"> 
          <input name="guardar" type="submit" value="Guardar">
        </div></td>
    </tr>
    <tr> 
      <td>Apellido Paterno:</td>
      <td><input type="text" name="apellidoPaternoUsuario"></td>
    </tr>
    <tr> 
      <td>Apellido Materno:</td>
      <td><input type="text" name="apellidoMaternoUsuario"></td>
    </tr>
    <tr> 
      <td>Nómina:</td>
      <td><input type="text" name="nomina"></td>
    </tr>
    <tr> 
      <td>Área:</td>
      <td><input type="text" name="area"></td>
      <td><div align="center"> 
          <input name="mostrar" type="submit" value="Mostrar" >
        </div></td>
    </tr>
    <tr> 
      <td>Puesto:</td>
      <td><input type="text" name="puesto"></td>
    </tr>
    <tr> 
      <td height="28">Fecha de Registro:</td>
      <td><input name="fechaRegistroUsuario" type="text" value=<%=now()%>></td>
    </tr>
    <tr> 
      <td height="26">Usuario:</td>
      <td><input type="text" name="usuario"></td>
    </tr>
    <tr> 
      <td>Contraseña:</td>
      <td><input type="password" name="contrase&ntilde;a"></td>
      <td><div align="center"> 
          <input name="cancelar" type="reset" value="Cancelar">
        </div></td>
    </tr>
    <td>Tipo de Usuario:</td>
    <td> <select name="tipoUsuario" >
        <option selected>Usuario</option>
        <option>Administrador</option>
      </select> </td>
  </table>
</form>
</body>
</html>
