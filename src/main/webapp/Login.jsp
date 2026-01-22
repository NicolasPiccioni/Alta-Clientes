<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	
	<!-- CSS -->
	<style type="text/css">
		<jsp:include page="CSS\LoginStyles.css"></jsp:include>
	</style>
	
	<title>Login</title>
</head>
<body>
	
	<!-- FORMULARIO DE INGRESO -->
	
	<main class="Login">
	
		<form class="Login__Form" method="post" action="ServletUsuario">
			
			<h2 class="Login__Titulo">Iniciar Sesión</h2>
			
			<label> Usuario
				<input type="text" name="TXTUsuario" class="Login__Input">
			</label>
			
			<label> Contraseña
				<input type="password" name="TXTContra" class="Login__Input">
			</label>
			
			<% 
				String var = "";
    			
				if ( request.getSession().getAttribute("error") != null ) {
    				var = request.getSession().getAttribute("error").toString();
    			}
			
			%>
			
			<% if ( !var.isEmpty() ) { %>
   				<div style="color:red; font-weight:bold; text-align:center; margin-top:10px;">
        			<%= var %>
    			</div>
			<%
    
    				request.getSession().removeAttribute("error");
				} 
			%>
			
			<input type="submit" value="Ingresar" name="BTNIngresar" class="Login__Submit">
			
		</form>
		
		<!-- SCRIPT -->
	
		<%
	
			int Filas = 0;
	
			if( request.getAttribute("CantFilas") != null ){
				Filas = (int)request.getAttribute("CantFilas");
			}
		%>
		
	</main>
	
</body>
</html>