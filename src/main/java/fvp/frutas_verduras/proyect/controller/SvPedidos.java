package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.PedidoAdminDAO;
import fvp.frutas_verduras.proyect.model.PedidoAdmin;
import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * GET  /admin/pedidos                      -> lista de pedidos con su detalle
 * POST /admin/pedidos  id=..&estado=..     -> marca un pedido PENDIENTE como ENTREGADO o CANCELADO
 */
@WebServlet("/admin/pedidos")
public class SvPedidos extends SvBase {

    private final PedidoAdminDAO dao = new PedidoAdminDAO();

    @Override
    protected Object obtener(HttpServletRequest req, Usuario admin) throws SQLException {
        List<Object> salida = new ArrayList<>();
        for (PedidoAdmin p : dao.listar()) {
            salida.add(p.mapa());
        }
        return salida;
    }

    @Override
    protected Object enviar(HttpServletRequest req, Usuario admin) throws SQLException, ErrorSv {
        Integer id = Web.entero(req, "id");
        String estado = Web.texto(req, "estado");
        if (id == null || !(estado.equals("ENTREGADO") || estado.equals("CANCELADO"))) {
            throw new ErrorSv(400, "Datos del pedido no válidos.");
        }
        if (!dao.cambiarEstado(id, estado)) {
            throw new ErrorSv(409, "El pedido no existe o ya no está pendiente.");
        }
        return ok();
    }
}
