<!--#include file="Seguridad.asp"-->
<html>
<head>
	<title>Mostrar Equipos</title>
</head>

<body>
<a href="SolicitarEquipos.asp">Actualizar</a>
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
    <td><strong>Fecha de Solicitud</strong></td>
	<td><strong>Fecha de Entrega</strong></td>
	<td><strong>Estado</strong></td>
    <td><strong>Solicitar</strong></td>
	<td><strong>Cancelar</strong></td>
  </tr>
  <%
  	dim fecha, Color, solicitar
	fecha=now()
	while (not Objeto.Eof)
		solicitar = "<a href=""SolicitarEquipos.asp?Codigo=" & Objeto("Codigo") & """>Solicitar</a>"
		if Objeto("Estado")="Solicitado" then
			Color=" bgcolor=yellow"
			solicitar="No Disponible"
		elseif Objeto("Estado")="Ocupado" then
			Color=" bgcolor=red"
			solicitar="No Disponible"
		end if
		Response.Write("<tr><td>&nbsp;" & Objeto("Codigo") & "</td><td>&nbsp;" & Objeto("Marca") & "</td><td>&nbsp;" & _
		Objeto("Modelo") & "</td><td>&nbsp;" & Objeto("Serie") & "</td><td>&nbsp;" & Objeto("Sistema_Operativo") & "</td><td>&nbsp;" & _
		Objeto("Procesador") & "</td><td>&nbsp;" & Objeto("Memoria") & "</td><td>&nbsp;" & Objeto("Disco") & "</td><td>&nbsp;" & _
		Objeto("Año") & "</td><td>&nbsp;" & fecha & "</td><td><input type=text name=fechaEntrega></td><td" & Color & ">&nbsp;" & Objeto("Estado") & _
		"&nbsp;</td><td>" & solicitar & "</td>"& "&nbsp;<td><a href=""DenegarEquipos.asp?Codigo=" & Objeto("Codigo") & """>Cancelar</a></td></tr>")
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
