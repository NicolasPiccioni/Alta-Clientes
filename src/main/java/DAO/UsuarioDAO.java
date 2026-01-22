package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Entidades.Usuarios;

public class UsuarioDAO {

	// ATRIBUTOS DE CONEXIÓN A LA BASE DE  DATOS
	
	private String host = "jdbc:mysql://localhost:3306/";
	private String user = "root";
	private String pass = "root";
	private String dbName = "sistema_clientes";

	// CONSTRUCTOR
	
	public UsuarioDAO() {
		
	}
	
	// MÉTODOS
	
	public int VerificarUsuario(Usuarios User) {
		
		try {
			Class.forName("com.mysql.jdbc.Driver");
		}catch(ClassNotFoundException e) {
			e.printStackTrace();
		}
		
		int Filas = 0;
				
		Connection CN = null;
		
		try {
			
			CN = DriverManager.getConnection( host + dbName, user, pass);
			
			String query = "SELECT * FROM usuarios WHERE usuario = ? AND contrasena = ?";
			
	        PreparedStatement PS = CN.prepareStatement(query);
	        PS.setString(1, User.get_Usuario() );
	        PS.setString(2, User.get_Contrasena() );
			
			ResultSet RS = PS.executeQuery();
			
			if( RS.next() ) {
				Filas = 1;
				User.set_IDUsuario( RS.getInt( "id_usuario" ) );
			}
			
		}catch(Exception e) { 
			
		}
		
		return Filas;
	}
	
}
