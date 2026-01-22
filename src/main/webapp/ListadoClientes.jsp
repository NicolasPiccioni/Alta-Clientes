<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Listado de Clientes</title>

    <!-- DataTables -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.10.19/css/jquery.dataTables.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></script>
    <script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.10.19/js/jquery.dataTables.js"></script>

    <script type="text/javascript">
        $(document).ready(function() {
            $('#tablaClientes').DataTable();
        });
    </script>
    
    <!-- CSS -->
	<style type="text/css">
		<jsp:include page="CSS\ListadoClientesStyles.css"></jsp:include>
	</style>
    
</head>
<body>

	<nav class="Nav">
		<h2 class="Nav__Title">Menú</h2>
		<ul class="Nav__List">
			<li class="Nav__Item">
				<a href="AltaClientes.jsp" class="Nav__Link">Alta de Cliente</a>
			</li>
			<li class="Nav__Item">
				<a href="ServletListadoClientes" class="Nav__Link">Listado de Clientes</a>
			</li>
		</ul>
	</nav>

	<main>
		<h2>Formulario de Cliente</h2>
		
		<!-- Mostrar usuario logueado -->
		<% 
			Entidades.Usuarios usuarioLogueado = (Entidades.Usuarios) session.getAttribute("usuario");
			if (usuarioLogueado != null) { 
		%>
		<div style="text-align: center; margin: 10px 0;">
			<span style="
			background-color: #f0f0f0; 
			padding: 5px 15px; 
			border-radius: 20px; 
			font-weight: bold; 
			color: #333;">
				Usuario: <%= usuarioLogueado.get_Usuario() %>
			</span>
			<a href="ServletLogout" style="
			margin-left: 10px; 
			color: #d9534f; 
			text-decoration: none; 
			font-weight: bold;">
				Cerrar Sesión
			</a>
		</div>
		<% } else { %>
		<script>
			window.location.href = "Login.jsp";
		</script>
		<% } %>
		
		<div class="ListContainer">
    		<h2>Listado de Clientes 
    			<% 
        			java.util.List<Entidades.Clientes> lista = 
            			(java.util.List<Entidades.Clientes>) request.getAttribute("listaClientes");
        			if (lista != null) { 
    			%>
        			(<%= lista.size() %>)
    			<% } %>
			</h2>

    		<table id="tablaClientes" class="display">
        		<thead>
            		<tr>
                		<th>DNI</th>
                		<th>CUIL</th>
                		<th>Nombre</th>
                		<th>Apellido</th>
                		<th>Sexo</th>
                		<th>Fecha Nac.</th>
                		<th>Dirección</th>
                		<th>Nacionalidad</th>
                		<th>Localidad</th>
                		<th>Provincia</th>
                		<th>Correo</th>
                		<th>Teléfono</th>
            		</tr>
        		</thead>
        		<tbody>
            		<% 
            			if (lista != null && !lista.isEmpty()) { 
            				for (Entidades.Clientes cli : lista) { 
            		%>
                		<tr>
                    		<td><%= cli.getDni() %></td>
                    		<td><%= cli.getCuil() %></td>
                    		<td><%= cli.getNombre() %></td>
                    		<td><%= cli.getApellido() %></td>
                    		<td><%= cli.getSexo() %></td>
                    		<td><%= cli.getFechaNacimiento() %></td>
                    		<td><%= cli.getDireccion() %></td>
                    		<td><%= cli.getNacionalidad() %></td>
                    		<td><%= cli.getLocalidad() %></td>
                    		<td><%= cli.getProvincia() %></td>
                    		<td><%= cli.getCorreoElectronico() %></td>
                    		<td><%= cli.getTelefono() %></td>
                		</tr>
            		<% 
            				}
            			} else { 
            		%>
            			<tr>
            				<td colspan="12" style="text-align: center;">No hay clientes registrados</td>
            			</tr>
            		<% } %>
        		</tbody>
    		</table>
    	</div>
    </main>
</body>
</html>
