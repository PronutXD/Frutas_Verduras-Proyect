package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.UsuarioAdminDAO;
import fvp.frutas_verduras.proyect.model.Usuario;
import fvp.frutas_verduras.proyect.model.UsuarioAdmin;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import java.sql.SQLException;

/**
 * GET  /admin/cuenta                          -> datos del administrador con la sesión abierta
 * POST /admin/cuenta  actual=..&nueva=..      -> cambia su contraseña
 */
@WebServlet("/admin/cuenta")
public class SvCuenta extends SvBase {

    private final UsuarioAdminDAO dao = new UsuarioAdminDAO();

    @Override
    protected Object obtener(HttpServletRequest req, Usuario admin) throws SQLException {
        UsuarioAdmin u = dao.buscar(admin.getId());
        return (u != null ? u : new UsuarioAdmin(admin.getId(), admin.getNombre(), "", "", true)).mapa();
    }

    @Override
    protected Object enviar(HttpServletRequest req, Usuario admin) throws SQLException, ErrorSv {
        String actual = req.getParameter("actual") == null ? "" : req.getParameter("actual");
        String nueva = req.getParameter("nueva") == null ? "" : req.getParameter("nueva");
        SvAdministradores.validarPassword(nueva);
        if (!dao.cambiarPassword(admin.getId(), actual, nueva)) {
            throw new ErrorSv(400, "La contraseña actual no es correcta.");
        }
        return ok();
    }
}
