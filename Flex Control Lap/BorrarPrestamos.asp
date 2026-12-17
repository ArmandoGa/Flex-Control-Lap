<!--#include file="Seguridad.asp" -->
<%
	Dim Conexion, Consulta
	Set Conexion = Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	
	Consulta = "delete from Prestamos where Id=" & Request.QueryString("Id") & ""
	Conexion.Execute(Consulta)
	Conexion.Close
	set Conexion = nothing
	
	Server.Transfer("MostrarPrestamos.asp")
%>