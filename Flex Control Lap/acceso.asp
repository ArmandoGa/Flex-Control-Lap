<%
	Dim Conexion, Consulta
	Set Conexion = Server.CreateObject("ADODB.Connection")
	Conexion.Open "Flex Control Lap"

	Consulta = "select * from Usuarios where Usuario ='" & Request.Form("usuario") & "' and Contraseña ='" & Request.Form("contraseña") & "'"
	Set Objeto = Conexion.Execute(Consulta)
	if(not Objeto.Eof) then
		Session("autentificado")="si"
		if Objeto("Tipo") = "Administrador" then
			Session("NominaUsuario")=Objeto("Nomina")
			Response.Redirect("FlexControlLap.asp")
		else
			Session("NominaUsuario")=Objeto("Nomina")
			Response.Redirect("FlexControlLap2.asp")
		end if
	else
		Response.Redirect("index.asp?errorusuario=si")
	end if

	Objeto.Close
	Set Objeto = nothing
	Set Conexion = nothing
%>
