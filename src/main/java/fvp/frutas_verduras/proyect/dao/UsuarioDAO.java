package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UsuarioDAO extends BaseDAO {

    /** Devuelve null si el correo o la contraseña no son correctos. */
    public Usuario autenticar(String correo, String password) throws SQLException {
        String sql = "SELECT usuario_id, nombre_usuario, rol_usuario FROM autenticar_usuario(?, ?)";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, correo);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? new Usuario(rs.getInt(1), rs.getString(2), rs.getString(3)) : null;
            }
        }
    }

    /** La función de la base cifra la contraseña. Devuelve el id nuevo. */
    public int registrar(String nombre, String correo, String password, String telefono) throws SQLException {
        String sql = "SELECT registrar_usuario(?, ?, ?, ?)";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, nombre);
            ps.setString(2, correo);
            ps.setString(3, password);
            ps.setString(4, telefono);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }
}
