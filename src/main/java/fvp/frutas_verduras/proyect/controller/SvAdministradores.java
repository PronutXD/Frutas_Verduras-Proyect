package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.UsuarioAdminDAO;
import fvp.frutas_verduras.proyect.model.Usuario;
import fvp.frutas_verduras.proyect.model.UsuarioAdmin;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import java.io.UnsupportedEncodingException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * GET  /admin/administradores                    -> lista de cuentas ADMIN
 * POST /admin/administradores accion=crear       -> nombre, correo, telefono, password
 * POST /admin/administradores accion=alternar    -> id (activa o desactiva a otro administrador)
 */
@WebServlet("/admin/administradores")
public class SvAdministradores extends SvBase {

    private final UsuarioAdminDAO dao = new UsuarioAdminDAO();

    @Override
    protected Object obtener(HttpServletRequest req, Usuario admin) throws SQLException {
        List<Object> salida = new ArrayList<>();
        for (UsuarioAdmin u : dao.listarAdministradores()) {
            salida.add(u.mapa());
        }
        return salida;
    }

    @Override
    protected Object enviar(HttpServletRequest req, Usuario admin) throws SQLException, ErrorSv {
        switch (Web.texto(req, "accion")) {
            case "crear":
                return crear(req);
            case "alternar":
                Integer id = Web.entero(req, "id");
                if (id == null || !dao.alternarActivo(id, admin.getId())) {
                    throw new ErrorSv(409, "No se pudo cambiar el estado de esa cuenta.");
                }
                return ok();
            default:
                throw new ErrorSv(400, "Acción no válida.");
        }
    }

    private Object crear(HttpServletRequest req) throws SQLException, ErrorSv {
        String nombre = Web.texto(req, "nombre");
        String correo = Web.texto(req, "correo").toLowerCase();
        String telefono = Web.texto(req, "telefono");
        String password = req.getParameter("password") == null ? "" : req.getParameter("password");
        if (nombre.isEmpty() || nombre.length() > 100 || telefono.isEmpty() || telefono.length() > 20) {
            throw new ErrorSv(400, "Revisa el nombre y el teléfono.");
        }
        if (correo.length() > 150 || !correo.matches("[^@\\s]+@[^@\\s]+\\.[^@\\s]+")) {
            throw new ErrorSv(400, "El correo no es válido.");
        }
        validarPassword(password);
        try {
            dao.crear(nombre, correo, telefono, password);
        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState())) {
                throw new ErrorSv(409, "Ese correo ya está registrado.");
            }
            throw e;
        }
        return ok();
    }

    /** bcrypt solo usa los primeros 72 bytes; la base exige entre 8 caracteres y 72 bytes. */
    static void validarPassword(String password) throws ErrorSv {
        try {
            if (password.length() < 8 || password.getBytes("UTF-8").length > 72) {
                throw new ErrorSv(400, "La contraseña debe tener entre 8 y 72 caracteres.");
            }
        } catch (UnsupportedEncodingException e) {
            throw new IllegalStateException(e);
        }
    }
}
