<!--#include file="Seguridad.asp"-->
<html>
<head>
	<title>Mostrar Usuarios</title>
</head>

<body>
<%
	Dim Conexion, Consulta, Objeto
	Set Conexion= Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	Consulta = "Select * from Usuarios"
	Set Objeto = Conexion.Execute(Consulta)
%>
<table border=1>
  <tr> 
    <td><strong>&nbsp;Nombre</strong></td>
    <td><strong>&nbsp;Apellido Paterno</strong></td>
    <td><strong>&nbsp;Apellido Materno</strong></td>
    <td><strong>&nbsp;Nómina</strong></td>
    <td><strong>&nbsp;Área</strong></td>
    <td><strong>&nbsp;Puesto</strong></td>
    <td><strong>&nbsp;Fecha de Captura</strong></td>
    <td><strong>&nbsp;Usuario</strong></td>
    <td><strong>&nbsp;Contraseña</strong></td>
    <td><strong>&nbsp;Tipo</strong></td>
    <td><strong>Borrar</strong></td>
  </tr>
  <%
	while (not Objeto.Eof)
		Response.Write("<tr><td>&nbsp;" & Objeto("Nombre") & "</td><td>&nbsp;" & Objeto("Apellido_Paterno") & "</td><td>&nbsp;" & _
		Objeto("Apellido_Materno") & "</td><td>&nbsp;" & Objeto("Nomina") & "</td><td>&nbsp;" & Objeto("Area") & "</td><td>&nbsp;" & _
		Objeto("Puesto") & "</td><td>&nbsp;" & Objeto("Fecha_Captura") & "</td><td>&nbsp;" & Objeto("Usuario") & "</td><td>&nbsp;" & _
		Objeto("Contraseña") & "</td><td>&nbsp;" & Objeto("Tipo") & "&nbsp;</td><td><a href=""BorrarUsuarios.asp?Nomina=" & Objeto("Nomina") & """>Borrar</a></td></tr>")
		Objeto.MoveNext
	wend
	Conexion.close
	set Objeto = nothing
	set Conexion = nothing
	%>
</table>
</body>
</html>
