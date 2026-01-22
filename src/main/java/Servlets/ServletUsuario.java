package Servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import DAO.UsuarioDAO;
import Entidades.Usuarios;

@WebServlet("/ServletUsuario")
public class ServletUsuario extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public ServletUsuario() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int Filas = 0;
		
		if( request.getParameter("BTNIngresar") != null ){
			
			Usuarios User = new Usuarios();
			User.set_Usuario( request.getParameter("TXTUsuario") );
			User.set_Contrasena( request.getParameter("TXTContra") );
			
			UsuarioDAO UserDAO = new UsuarioDAO();
			Filas = UserDAO.VerificarUsuario(User);
			
			if (Filas != 0) {
				request.getSession().setAttribute("usuario", User);
 
	            RequestDispatcher RD = request.getRequestDispatcher("/AltaClientes.jsp");
	            RD.forward(request, response);

	        } else {
	            request.getSession().setAttribute("error", "Usuario o contraseña incorrectos");
	            
	            RequestDispatcher RD = request.getRequestDispatcher("/Login.jsp");
	            RD.forward(request, response);
	        }
		
		}
		
		// REQUESTDITPACHER: PARA VOLVER AL FORMULARIO DE DONDE SE ENVIÓ LOS DATOS
		
		request.setAttribute("CantFilas", Filas); // DEVOLVER LAS FILAS
			
	}

}
