package Servlets;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import DAO.ClienteDAO;
import Entidades.Clientes;

@WebServlet("/ServletListadoClientes")
public class ServletListadoClientes extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Obtener lista de clientes desde la BD
            ClienteDAO dao = new ClienteDAO();
            List<Clientes> listaClientes = dao.obtenerTodos();

            // Enviar la lista al JSP (nunca será null gracias al try-catch)
            request.setAttribute("listaClientes", listaClientes);

        } catch (Exception e) {
            // En caso de error, enviar lista vacía
            request.setAttribute("listaClientes", new java.util.ArrayList<Clientes>());
            // Log del error (opcional)
            e.printStackTrace();
        }

        // Redirigir al JSP
        RequestDispatcher rd = request.getRequestDispatcher("ListadoClientes.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
