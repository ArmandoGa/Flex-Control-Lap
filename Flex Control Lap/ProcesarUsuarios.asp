<!--#include file="Seguridad.asp"-->
<%
	Dim Conexion, Consulta, Objeto
	Set Conexion = Server.CreateObject("ADODB.Connection")
	
	Conexion.Open "Flex Control Lap"
	if Request.Form("guardar")="Guardar" then
		Consulta = "insert into Usuarios(Nombre, Apellido_Paterno, Apellido_Materno, Nomina, Area, Puesto, Fecha_Captura, Usuario, Contraseña, Tipo) values ('" & Request.Form("nombreUsuario") & "','" & Request.Form("apellidoPaternoUsuario") & "','" & Request.Form("apellidoMaternoUsuario") & "','" & Request.Form("nomina") & "','" & Request.Form("area") & "','" & Request.Form("puesto") & "','" & Request.Form("fechaRegistroUsuario") & "','" & Request.Form("usuario") & "','" & Request.Form("contraseña") & "','" & Request.Form("tipoUsuario") & "')"
		Conexion.Execute Consulta	
	elseif Request.Form("mostrar")="Mostrar" then
		Server.Transfer("MostrarUsuarios.asp")
	
	end if
	
	Conexion.Close
	Set Conexion = nothing
	Server.Transfer("Usuarios.asp")
%>
