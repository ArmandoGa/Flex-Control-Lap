<!--#include file="Seguridad.asp" -->
<%
	Dim Conexion, Consulta
	Set Conexion = Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	
	Consulta = "update Equipos set Estado='Disponible' where Codigo='" & Request.QueryString("Codigo") & "'"
	Conexion.Execute(Consulta)
	Conexion.Close
	set Conexion = nothing
	
	Response.Redirect("SolicitarPrestamos.asp")
%>