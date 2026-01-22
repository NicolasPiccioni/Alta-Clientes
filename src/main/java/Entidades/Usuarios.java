package Entidades;

public class Usuarios {

	// -------------------- ATRIBUTOS --------------------
	
	private int _IDUsuario;
	private String _Usuario;
	private String _Contrasena;
	
	// -------------------- CONSTRUCTORES --------------------
	
	public Usuarios(){}
	
	public Usuarios( int IDUser, String User, String Pass ) {
		this._IDUsuario = IDUser;
		this._Usuario = User;
		this._Contrasena = Pass;
	}
	
	// -------------------- GETTERS Y SETTERS --------------------

	public int get_IDUsuario() {
		return _IDUsuario;
	}

	public void set_IDUsuario(int _IDUsuario) {
		this._IDUsuario = _IDUsuario;
	}

	public String get_Usuario() {
		return _Usuario;
	}

	public void set_Usuario(String _Usuario) {
		this._Usuario = _Usuario;
	}

	public String get_Contrasena() {
		return _Contrasena;
	}

	public void set_Contrasena(String _Contrasena) {
		this._Contrasena = _Contrasena;
	}

	// -------------------- MÉTODO TOSTRING() --------------------
	
	@Override
	public String toString() {
		return "Usuarios [ IDUsuario = " + _IDUsuario + ", Usuario = " + _Usuario + ", Contrasena = " + _Contrasena + " ]";
	}
	
}
