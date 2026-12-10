package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.ProductoDAO;
import fvp.frutas_verduras.proyect.dao.ResenaDAO;
import fvp.frutas_verduras.proyect.model.Producto;
import fvp.frutas_verduras.proyect.model.Resena;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/** GET /producto?id=1  o  /producto?codigo=ABC */
@WebServlet("/producto")
public class ProductoServlet extends HttpServlet {

    private final ProductoDAO productos = new ProductoDAO();
    private final ResenaDAO resenas = new ResenaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            Integer id = Web.entero(req, "id");
            Producto p = id != null ? productos.buscarPorId(id) : productos.buscarPorCodigo(Web.texto(req, "codigo"));
            if (p == null) {
                res.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            List<Resena> lista = resenas.listarPorProducto(p.getId());
            req.setAttribute("producto", p);
            req.setAttribute("imagenes", productos.listarImagenes(p.getId()));
            req.setAttribute("resenas", lista);
            req.setAttribute("promedio", lista.stream().mapToInt(Resena::getCalificacion).average().orElse(0));
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        req.getRequestDispatcher(Web.VISTAS + "detalle-producto.jsp").forward(req, res);
    }
}
