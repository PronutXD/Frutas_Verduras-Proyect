package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.ProductoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/** GET /catalogo?categoria=1&q=mango */
@WebServlet("/catalogo")
public class CatalogoServlet extends HttpServlet {

    private final ProductoDAO dao = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        try {
            req.setAttribute("categorias", dao.listarCategorias());
            req.setAttribute("productos", dao.listar(Web.entero(req, "categoria"), req.getParameter("q")));
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        req.getRequestDispatcher(Web.VISTAS + "index.jsp").forward(req, res);
    }
}
