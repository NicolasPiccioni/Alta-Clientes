<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Alta de Cliente</title>

    <!-- Vinculo CSS -->
    <style type="text/css">
        <jsp:include page="CSS/ClientesStyles.css"></jsp:include>
    </style>
</head>

<body>
    <!-- MENÚ LATERAL -->
    <aside class="menu">
        <h2 class="menu__titulo">Menú</h2>
        <nav>
            <ul>
                <li><a href="AltaClientes.jsp">Alta de Cliente</a></li>
                <li><a href="ServletListadoClientes">Listado de Clientes</a></li>
            </ul>
        </nav>
    </aside>
    <!-- CONTENIDO -->
    <main class="contenido">
        <h1 class="titulo">Formulario de Cliente</h1>

        <!-- Mostrar usuario logueado -->
        <% 
            Entidades.Usuarios usuarioLogueado = (Entidades.Usuarios) session.getAttribute("usuario");
            if (usuarioLogueado != null) { 
        %>
        <div style="
        text-align: center; 
        margin: 15px 0;">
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

        <section class="tabla-container">
            <h2 class="subtitulo">Alta de Nuevo Cliente</h2>

            <form class="formulario" method="post" action="ServletCliente">

                <div class="fila">
                    <label>DNI *</label>
                    <input type="text" name="dni" placeholder="Solo números. 6 a 8 dígitos" required>

                    <label>CUIL *</label>
                    <input type="text" name="cuil" placeholder="11 dígitos (ej: 20333444555)" required>
                </div>

                <div class="fila">
                    <label>Nombre *</label>
                    <input type="text" name="nombre" required>

                    <label>Apellido *</label>
                    <input type="text" name="apellido" required>
                </div>

                <div class="fila">
                    <label>Sexo *</label>
                    <select name="sexo" required>
                        <option value="">-- Seleccione --</option>
                        <option value="M">Masculino</option>
                        <option value="F">Femenino</option>
                        <option value="O">Otro</option>
                    </select>

                    <label>Nacionalidad</label>
                    <input type="text" name="nacionalidad">
                </div>

                <div class="fila">
                    <label>Fecha de nacimiento *</label>
                    <input type="date" name="fechaNacimiento" required>

                    <label>Dirección</label>
                    <input type="text" name="direccion">
                </div>

                <div class="fila">
                    <label>Localidad</label>
                    <input type="text" name="localidad">

                    <label>Provincia</label>
                    <input type="text" name="provincia">
                </div>

                <div class="fila">
                    <label>Correo electrónico *</label>
                    <input type="email" name="email" placeholder="Ej: nombre@dominio.com" required>

                    <label>Teléfono</label>
                    <input type="text" name="telefono">
                </div>

                <div class="botonera izquierda">
                    <input type="submit" value="Guardar Cliente" class="btn-guardar">
                </div>
            </form>
        </section>
    </main>
</body>
</html>

