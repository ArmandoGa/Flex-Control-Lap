<!--#include file="Seguridad.asp" -->
<%
	Dim Conexion, Consulta
	Set Conexion = Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	
	Consulta = "delete from Equipos where Codigo='" & Request.QueryString("Codigo") & "'"
	Conexion.Execute(Consulta)
	Conexion.Close
	set Conexion = nothing
	
	Server.Transfer("MostrarEquipos.asp")
%>