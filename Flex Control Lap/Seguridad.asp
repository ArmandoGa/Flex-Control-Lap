<%
	Response.Buffer=true
	if Session("autentificado")<>"si" then
		Response.Redirect("index.asp")
		Response.End
	end if
%>