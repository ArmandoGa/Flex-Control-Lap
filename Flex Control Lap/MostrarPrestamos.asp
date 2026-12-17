<!--#include file="Seguridad.asp"-->
<html>
<head>
	<title>Mostrar Equipos</title>
</head>

<body>
<%
	Dim Conexion, Consulta, Objeto
	Set Conexion= Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	Consulta = "Select * from Prestamos"
	Set Objeto = Conexion.Execute(Consulta)
%>
<table border=1>
  <tr> 
    <td><strong>&nbsp;Id</strong></td>
    <td><strong>&nbsp;C&oacute;digo del Equipo</strong></td>
    <td><strong>&nbsp;N&oacute;mina de Usuario</strong></td>
    <td><strong>&nbsp;Fecha de Solicitud</strong></td>
    <td><strong>&nbsp;Fecha de Devoluci&oacute;n</strong></td>
    <td><strong>&nbsp;Prestador</strong></td>
    <td><strong>&nbsp;Estado del Pr&eacute;stamo</strong></td>
    <td><strong>Borrar</strong></td>
  </tr>
  <%
	while (not Objeto.Eof)
		Response.Write("<tr><td>&nbsp;" & Objeto("Id") & "</td><td>&nbsp;" & Objeto("Codigo") & "</td><td>&nbsp;" & _
		Objeto("Nomina") & "</td><td>&nbsp;" & Objeto("Fecha_de_Salida") & "</td><td>&nbsp;" & Objeto("Fecha_de_Entrega") & "</td><td>&nbsp;" & _
		Objeto("Prestador") & "</td><td>&nbsp;" & Objeto("Prestamo") & "&nbsp;</td><td><a href=""BorrarPrestamos.asp?Id=" & Objeto("Id") & """>Borrar</a></td></tr>")
		Objeto.MoveNext
	wend
	Conexion.close
	set Objeto = nothing
	set Conexion = nothing
	%>
</table>
</body>
</html>
