package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.ArrayList;

import Entidades.Clientes;

public class ClienteDAO {

	// Datos de conexion a la base de datos
		private String host = "jdbc:mysql://localhost:3306/";
		private String user = "root";
		private String pass = "root";
		private String dbName = "sistema_clientes";

		
public ClienteDAO () {
	
}

//Método alta cliente
public int altaCliente(Clientes cliente) {
 String query = "INSERT INTO clientes (dni, cuil, nombre, apellido, sexo, fecha_nacimiento, direccion, nacionalidad, localidad, provincia, correo_electronico, telefono) "
              + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
 Connection cn = null;
 int filas = 0;

 try {
     cn = DriverManager.getConnection(host + dbName, user, pass);
     PreparedStatement pst = cn.prepareStatement(query);
     
     pst.setString(1, cliente.getDni());
     pst.setString(2, cliente.getCuil());
     pst.setString(3, cliente.getNombre());
     pst.setString(4, cliente.getApellido());
     pst.setString(5, cliente.getSexo());
     pst.setDate  (6, java.sql.Date.valueOf(cliente.getFechaNacimiento()));
     pst.setString(7, cliente.getDireccion());
     pst.setString(8, cliente.getNacionalidad());
     pst.setString(9, cliente.getLocalidad());
     pst.setString(10, cliente.getProvincia());
     pst.setString(11, cliente.getCorreoElectronico());
     pst.setString(12, cliente.getTelefono());
     
     filas = pst.executeUpdate();
     
 } catch (Exception e) {
     e.printStackTrace();
 } finally {
     try {
         if (cn != null) cn.close();
     } catch (Exception e) {
         e.printStackTrace();
     }
 }
 return filas;
}

public ArrayList<Clientes> obtenerTodos() {
	try {
        Class.forName("com.mysql.jdbc.Driver");
    }catch(ClassNotFoundException e) {
        e.printStackTrace();
    }
    ArrayList<Clientes> lista = new ArrayList<>();
    String query = "SELECT * FROM clientes";
    Connection cn = null;

    try {
        cn = DriverManager.getConnection(host + dbName, user, pass);
        PreparedStatement pst = cn.prepareStatement(query);
        ResultSet rs = pst.executeQuery();

        while (rs.next()) {
            Clientes cliente = new Clientes();
            cliente.setDni(rs.getString("dni"));
            cliente.setCuil(rs.getString("cuil"));
            cliente.setNombre(rs.getString("nombre"));
            cliente.setApellido(rs.getString("apellido"));
            cliente.setSexo(rs.getString("sexo"));
            String fechaString = rs.getString("fecha_nacimiento"); 
            if (fechaString != null && !fechaString.isEmpty()) {
                // Suponiendo que el formato en la BD es "yyyy-MM-dd"
                LocalDate fecha = LocalDate.parse(fechaString);
                cliente.setFechaNacimiento(fecha);
            }
            cliente.setDireccion(rs.getString("direccion"));
            cliente.setNacionalidad(rs.getString("nacionalidad"));
            cliente.setLocalidad(rs.getString("localidad"));
            cliente.setProvincia(rs.getString("provincia"));
            cliente.setCorreoElectronico(rs.getString("correo_electronico"));
            cliente.setTelefono(rs.getString("telefono"));
            lista.add(cliente);
        }

        rs.close();
        pst.close();
        cn.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    System.out.println("Clientes obtenidos: " + lista.size());
    return lista;
}
}


