package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.UsuarioAdmin;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/** Cuentas de administrador. Las contraseñas las cifra la base (bcrypt, pgcrypto). */
public class UsuarioAdminDAO extends BaseDAO {

    public List<UsuarioAdmin> listarAdministradores() throws SQLException {
        String sql = "SELECT id, nombre, correo, telefono, activo FROM usuario WHERE rol = 'ADMIN' ORDER BY id";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            List<UsuarioAdmin> lista = new ArrayList<>();
            while (rs.next()) {
                lista.add(mapear(rs));
            }
            return lista;
        }
    }

    public UsuarioAdmin buscar(int id) throws SQLException {
        String sql = "SELECT id, nombre, correo, telefono, activo FROM usuario WHERE id = ? AND rol = 'ADMIN'";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapear(rs) : null;
            }
        }
    }

    /** Crea un administrador nuevo. Un correo repetido lanza SQLException con estado 23505. */
    public int crear(String nombre, String correo, String telefono, String password) throws SQLException {
        String sql = "INSERT INTO usuario (nombre, correo, password_hash, telefono, rol) "
                + "VALUES (?, lower(?), crypt(?, gen_salt('bf', 10)), ?, 'ADMIN') RETURNING id";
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

    /** Activa o desactiva a OTRO administrador (nunca a uno mismo). */
    public boolean alternarActivo(int id, int quienLoPide) throws SQLException {
        String sql = "UPDATE usuario SET activo = NOT activo WHERE id = ? AND rol = 'ADMIN' AND id <> ?";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.setInt(2, quienLoPide);
            return ps.executeUpdate() == 1;
        }
    }

    /** false si la contraseña actual no coincide. */
    public boolean cambiarPassword(int id, String actual, String nueva) throws SQLException {
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement("SELECT cambiar_password(?, ?, ?)")) {
            ps.setInt(1, id);
            ps.setString(2, actual);
            ps.setString(3, nueva);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getBoolean(1);
            }
        }
    }

    private static UsuarioAdmin mapear(ResultSet rs) throws SQLException {
        return new UsuarioAdmin(rs.getInt("id"), rs.getString("nombre"), rs.getString("correo"),
                rs.getString("telefono"), rs.getBoolean("activo"));
    }
}
