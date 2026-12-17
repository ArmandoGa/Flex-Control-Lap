<!--#include file="Seguridad.asp"-->
<html>
<head>
	<title>Aprovar Préstamos</title>
</head>

<body>
<a href="AprovarEquipos.asp">Actualizar</a>
<%
	Dim Conexion, Consulta, Objeto
	Set Conexion= Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	Consulta = "select Equipos.*, Prestamos.Nomina, Prestamos.Fecha_de_Salida, Prestamos.Fecha_de_Entrega, Prestamos.Codigo from Equipos, Prestamos where Equipos.Estado = 'Solicitado' and Prestamos.Prestamo='Proceso'"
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
    <td><strong>Fecha de Solicitud</strong></td>
	<td><strong>Fecha de Entrega</strong></td>
	<td><strong>Usuario Solicitante</strong></td>
	<td><strong>Estado</strong></td>
    <td><strong>Aprovar</strong></td>
	<td><strong>Denegar</strong></td>
  </tr>
  <%
  	dim fecha, Color, Aprovar
	fecha=now()
	while (not Objeto.Eof)
		Aprovar = "<a href=""AprovarEquipos.asp?Codigo=" & Objeto("Codigo") & """>Aprovar</a>"
		if Objeto("Estado")="Aprovado" then
			Color=" bgcolor=blue"
			Aprovar="No Disponible"
		end if
		Response.Write("<tr><td>&nbsp;" & Objeto("Codigo") & "</td><td>&nbsp;" & Objeto("Marca") & "</td><td>&nbsp;" & _
		Objeto("Modelo") & "</td><td>&nbsp;" & Objeto("Serie") & "</td><td>&nbsp;" & Objeto("Sistema_Operativo") & "</td><td>&nbsp;" & _
		Objeto("Procesador") & "</td><td>&nbsp;" & Objeto("Memoria") & "</td><td>&nbsp;" & Objeto("Disco") & "</td><td>&nbsp;" & _
		Objeto("Año") & "</td><td>&nbsp;" & Objeto("Fecha_de_Salida") & "</td><td>&nbsp;" & Objeto("Fecha_de_Entrega") & "</td><td>&nbsp;" & _
		Objeto("Nomina") & "</td><td" & Color & ">&nbsp;" & Objeto("Estado") & "&nbsp;</td><td>" & Aprovar & "</td>"& _
		"&nbsp;<td><a href=""DenegarEquipos.asp?Codigo=" & Objeto("Codigo") & """>Denegar</a></td></tr>")
		Objeto.MoveNext
		Color=""
	wend
	Conexion.close
	set Objeto = nothing
	set Conexion = nothing
	%>
</table>
</body>
</html>