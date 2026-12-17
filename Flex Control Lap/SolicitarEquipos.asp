<!--#include file="Seguridad.asp" -->
<%
	Dim Conexion, Consulta, Fecha
	Fecha=now()
	Set Conexion = Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"
	
	Consulta = "update Equipos set Estado='Solicitado' where Codigo='" & Request.QueryString("Codigo") & "';"
	Consulta2 = "insert into Prestamos(Codigo, Nomina, Fecha_de_Salida, Fecha_de_Entrega, Prestamo) values ('" & Request.QueryString("Codigo") & "','" & Session("NominaUsuario") & "','" & Fecha & "','" & Fecha & "', 'Proceso')"
	Conexion.Execute(Consulta)
	Conexion.Execute(Consulta2)
	Conexion.Close
	set Conexion = nothing
	
	Response.Redirect("SolicitarPrestamos.asp")
%>