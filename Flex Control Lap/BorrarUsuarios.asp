<!--#include file="Seguridad.asp" -->
<%
	Dim Conexion, Consulta
	Set Conexion = Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	
	Consulta = "delete from Usuarios where Nomina='" & Request.QueryString("Nomina") & "'"
	Conexion.Execute(Consulta)
	Conexion.Close
	set Conexion = nothing
	
	Server.Transfer("MostrarUsuarios.asp")
%>