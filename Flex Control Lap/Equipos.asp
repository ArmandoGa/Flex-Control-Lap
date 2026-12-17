<!--#include file="Seguridad.asp"-->
<html>
<head>
<title>Registrar Equipos</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
</head>

<body>
<form name="form1" method="post" action="ProcesarEquipos.asp">
	
  <table border="1">
    <tr> 
      <td>Código del Equipo:</td>
      <td><input name="codigoEquipo" type="text"></td>
      <td><div align="center">
          <input name="guardar" type="submit" value="Guardar">
        </div></td>
    </tr>
    <tr> 
      <td>Marca:</td>
      <td><input name="marca" type="text"></td>
    </tr>
    <tr> 
      <td>Modelo:</td>
      <td><input name="modelo" type="text"></td>
    </tr>
    <tr> 
      <td>Serie:</td>
      <td><input name="serie" type="text"></td>
    </tr>
    <tr> 
      <td>Sistema Operativo:</td>
      <td><select name="sO">
          <option selected>Windows XP</option>
          <option>Windows Vista</option>
          <option>Windows 2000</option>
          <option>Windows Millenium</option>
          <option>Windows 95</option>
          <option>Linux</option>
          <option>Macintosh</option>
          <option>Otro</option>
        </select></td>
		<td><div align="center">
          <input name="mostrar" type="submit" value="Mostrar">
        </div></td>
    </tr>
    <tr> 
      <td>Procesador:</td>
      <td><input name="procesador" type="text"></td>
    </tr>
    <tr> 
      <td>Memoria:</td>
      <td><select name="memoria">
          <option>254 GB</option>
          <option selected>512 GB</option>
          <option>1 GB</option>
          <option>2 GB</option>
          <option>M&aacute;s de 2 GB</option>
        </select></td>
    </tr>
    <tr> 
      <td>Disco Duro:</td>
      <td><input name="discoDuro" type="text"></td>
    </tr>
    <tr> 
      <td>A&ntilde;o:</td>
      <td><input name="año" type="text"></td>
    </tr>
    <tr> 
      <td>Fecha de Registro:</td>
      <td><input name="fechaRegistro" type="text" value=<%=now()%>></td>
	  <td><div align="center">
          <input name="cancelar" type="reset" value="Cancelar">
        </div></td>
    </tr>
  </table>
  </form>
</body>
</html>
