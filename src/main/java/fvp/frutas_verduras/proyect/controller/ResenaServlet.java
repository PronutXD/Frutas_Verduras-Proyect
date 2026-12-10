package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.ResenaDAO;
import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/** POST /resena  con productoId, calificacion (1-5) y comentario */
@WebServlet("/resena")
public class ResenaServlet extends HttpServlet {

    private final ResenaDAO dao = new ResenaDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        Usuario u = Web.usuario(req);
        if (u == null) {
            res.sendRedirect(req.getContextPath() + Web.VISTAS + "auth.jsp?modo=login&volver=/producto?id="
                    + Web.entero(req, "productoId"));
            return;
        }
        Integer productoId = Web.entero(req, "productoId");
        Integer calificacion = Web.entero(req, "calificacion");
        if (productoId == null || calificacion == null || calificacion < 1 || calificacion > 5) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        String comentario = Web.texto(req, "comentario");
        if (comentario.length() < 10 || comentario.length() > 500) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        try {
            dao.guardar(productoId, u.getId(), calificacion, comentario);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        res.sendRedirect(req.getContextPath() + "/producto?id=" + productoId + "&resena=ok");
    }
}