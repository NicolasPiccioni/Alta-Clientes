package Negocio;

import java.util.ArrayList;

import DAO.ClienteDAO;
import Entidades.Clientes;

public class ClientesNeg {

	private ClienteDAO clienteDAO = new ClienteDAO();
	
    public int altaCliente(Clientes cliente) {
        return clienteDAO.altaCliente(cliente);
    }
	
    public ArrayList<Clientes> obtenerTodos()  {
        return clienteDAO.obtenerTodos();
    }
    
}

