<!--#include file="Seguridad.asp"-->
<%
	Dim Conexion, Consulta, Objeto
	Set Conexion = Server.CreateObject("ADODB.Connection")
	
	Conexion.Open "Flex Control Lap"
	if Request.Form("guardar")="Guardar" then
		Consulta = "insert into Equipos(Codigo, Marca, Modelo, Serie, Sistema_Operativo, Procesador, Memoria, Disco, Año, Fecha_de_Registro, Estado) values ('" & Request.Form("codigoEquipo") & "','" & Request.Form("marca") & "','" & Request.Form("modelo") & "','" & Request.Form("serie") & "','" & Request.Form("sO") & "','" & Request.Form("procesador") & "','" & Request.Form("memoria") & "','" & Request.Form("discoDuro") & "','" & Request.Form("año") & "','" & Request.Form("fechaRegistro") & "','Disponible" & "')"
		Conexion.Execute Consulta	
	elseif Request.Form("mostrar")="Mostrar" then
		Server.Transfer("MostrarEquipos.asp")
	end if
	
	Conexion.Close
	Set Conexion = nothing
	Server.Transfer("Equipos.asp")
%>

