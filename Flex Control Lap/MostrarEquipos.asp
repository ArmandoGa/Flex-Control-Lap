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
	Consulta = "Select * from Equipos"
	Set Objeto = Conexion.Execute(Consulta)
%>
<table border=1>
  <tr> 
    <td><strong>&nbsp;C&oacute;digo</strong></td>
    <td><strong>&nbsp;Marca</strong></td>
    <td><strong>&nbsp;Modelo</strong></td>
    <td><strong>&nbsp;Serie</strong></td>
    <td><strong>&nbsp;Sistema Operativo</strong></td>
    <td><strong>&nbsp;Procesador</strong></td>
    <td><strong>&nbsp;Memoria Ram</strong></td>
    <td><strong>Disco Duro</strong></td>
    <td><strong>A&ntilde;o</strong></td>
    <td><strong>Fecha de Registro</strong></td>
	<td><strong>Estado</strong></td>
    <td><strong>Borrar</strong></td>
  </tr>
  <%
	while (not Objeto.Eof)
		Response.Write("<tr><td>&nbsp;" & Objeto("Codigo") & "</td><td>&nbsp;" & Objeto("Marca") & "</td><td>&nbsp;" & _
		Objeto("Modelo") & "</td><td>&nbsp;" & Objeto("Serie") & "</td><td>&nbsp;" & Objeto("Sistema_Operativo") & "</td><td>&nbsp;" & _
		Objeto("Procesador") & "</td><td>&nbsp;" & Objeto("Memoria") & "</td><td>&nbsp;" & Objeto("Disco") & "</td><td>&nbsp;" & _
		Objeto("Año") & "</td><td>&nbsp;" & Objeto("Fecha_de_Registro") & "</td><td>&nbsp;" & Objeto("Estado") & "&nbsp;</td><td><a href=""BorrarEquipos.asp?Codigo=" & Objeto("Codigo") & """>Borrar</a></td></tr>")
		Objeto.MoveNext
	wend
	Conexion.close
	set Objeto = nothing
	set Conexion = nothing
	%>
</table>
</body>
</html>
