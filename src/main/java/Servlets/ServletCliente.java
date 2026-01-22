package Servlets;

import java.io.IOException;
import java.time.LocalDate;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DAO.ClienteDAO;
import Entidades.Clientes;

@WebServlet("/ServletCliente")
public class ServletCliente extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Clientes nuevo = new Clientes();
        nuevo.setDni(request.getParameter("dni"));
        nuevo.setCuil(request.getParameter("cuil"));
        nuevo.setNombre(request.getParameter("nombre"));
        nuevo.setApellido(request.getParameter("apellido"));
        nuevo.setSexo(request.getParameter("sexo"));
        nuevo.setFechaNacimiento(LocalDate.parse(request.getParameter("fechaNacimiento")));
        nuevo.setDireccion(request.getParameter("direccion"));
        nuevo.setNacionalidad(request.getParameter("nacionalidad"));
        nuevo.setLocalidad(request.getParameter("localidad"));
        nuevo.setProvincia(request.getParameter("provincia"));
        nuevo.setCorreoElectronico(request.getParameter("email"));
        nuevo.setTelefono(request.getParameter("telefono"));

        ClienteDAO dao = new ClienteDAO();
        int filas = dao.altaCliente(nuevo);

        if (filas > 0) {
            request.setAttribute("exito", "Cliente agregado correctamente.");
        } else {
            request.setAttribute("error", "Error al agregar cliente.");
        }

        RequestDispatcher rd = request.getRequestDispatcher("/AltaClientes.jsp");
        rd.forward(request, response);
    }
}

