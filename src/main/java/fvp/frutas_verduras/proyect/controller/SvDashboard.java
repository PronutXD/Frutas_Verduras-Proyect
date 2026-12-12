package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.ResumenAdminDAO;
import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import java.sql.SQLException;

/** GET /admin/dashboard: ingreso, costo, margen, gastos y resultado. */
@WebServlet("/admin/dashboard")
public class SvDashboard extends SvBase {

    private final ResumenAdminDAO dao = new ResumenAdminDAO();

    @Override
    protected Object obtener(HttpServletRequest req, Usuario admin) throws SQLException {
        return dao.obtener().mapa();
    }
}
