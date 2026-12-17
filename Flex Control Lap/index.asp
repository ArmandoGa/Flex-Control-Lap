<HTML>
<HEAD>
	<TITLE>Flex Control Lap</TITLE>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1"></HEAD>
<BODY background="Fondo.jpg">
<table width="100%" height="123" border="0">
  <tr bgcolor="#FFFFFF"> 
    <td width="33%" height="119"> 
      <div align="center"><img src="flextronics.jpg" width="340" height="53"></div></td>
    <td width="37%" bgcolor="#CCCCCC"> 
      <div align="center"> </div></td>
    <td width="30%"> 
      <div align="center"><img src="Logotipo%20Flex%20Control%20Lap.jpg" width="281" height="117"></div></td>
  </tr>
</table>
<p>&nbsp;</p>
<p>&nbsp;</p>
<p>&nbsp;</p>
<p>&nbsp;</p>
<FORM ACTION = "acceso.asp" METHOD = "POST">
  <TABLE ALIGN = "CENTER" WIDTH = "475" CELLSPACING = "2" CELLPADDING = "2" BORDER = "1">
    <TR> 
      <%
			if request.querystring("errorusuario")<>"si" then
		%>
      <TD COLSPAN="2" ALIGN ="CENTER" BGCOLOR=#CCCCCC>Introduce tu clave de acceso</TD>
      <%
			else
		%>
      <TD COLSPAN="2" ALIGN="CENTER" BGCOLOR=#000066><SPAN STYLE="COLOR:FFFFFF">Datos 
        incorrectos</SPAN></TD>
      <script language="JavaScript">alert("Usuario o Contraseña Incorrecto");</script>
      <%
			end if
		%>
    </TR>
    <TR> 
      <TD width="66" ALIGN="LEFT"><strong><font color="#FFFFFF">User:</font></strong></TD>
      <TD width="180"><INPUT TYPE="TEXT" NAME="usuario" size="30" maxlength="50"></TD>
    </TR>
    <TR> 
      <TD ALIGN="LEFT"><strong><font color="#FFFFFF">Password:</font></strong></TD>
      <TD><INPUT TYPE="PASSWORD" NAME="contraseña" size="30" maxlength="50"></TD>
    </TR>
    <TR> 
      <TD COLSPAN="2" ALIGN="center"><INPUT TYPE="Submit" value="ENTRAR"></TD>
    </TR>
  </TABLE>
	</FORM>
</BODY>
</HTML>