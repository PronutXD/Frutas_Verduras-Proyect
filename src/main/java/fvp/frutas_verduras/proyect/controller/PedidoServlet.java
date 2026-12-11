package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.PedidoDAO;
import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

/** POST /pedido  con lugar y telefono. Responde 201 (con el número de pedido), 401, 400 o 409. */
@WebServlet("/pedido")
public class PedidoServlet extends HttpServlet {

    private final PedidoDAO dao = new PedidoDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        Usuario u = Web.usuario(req);
        if (u == null) {
            res.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }
        Map<Integer, Integer> carrito = CarritoServlet.carrito(req.getSession());
        String lugar = Web.texto(req, "lugar");
        String telefono = Web.texto(req, "telefono");
        if (carrito.isEmpty() || lugar.isEmpty() || telefono.isEmpty()
                || lugar.length() > 255 || telefono.length() > 20) {
            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        int pedidoId;
        try {
            pedidoId = dao.crear(u.getId(), lugar, telefono, carrito);
        } catch (PedidoDAO.ProductoNoDisponibleException e) {
            res.setStatus(HttpServletResponse.SC_CONFLICT);
            return;
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        carrito.clear();
        res.setStatus(HttpServletResponse.SC_CREATED);
        res.setContentType("text/plain");
        res.getWriter().print(pedidoId);
    }
}