<!--#include file="Seguridad.asp" -->
<%
	Dim Conexion, Consulta, Fecha
	Fecha=now()
	Set Conexion = Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	
	Consulta = "update Equipos set Estado='Ocupado' where Codigo='" & Request.QueryString("Codigo") & "';"
	Consulta2 = "update Prestamos set Prestador='" & Session("NominaUsuario") & "', Prestamo='Aprovado' where Codigo='" & Request.QueryString("Codigo") & "'"
	Conexion.Execute(Consulta)
	Conexion.Execute(Consulta2)
	Conexion.Close
	set Conexion = nothing
	
	Response.Redirect("AprovarPrestamos.asp")
%>