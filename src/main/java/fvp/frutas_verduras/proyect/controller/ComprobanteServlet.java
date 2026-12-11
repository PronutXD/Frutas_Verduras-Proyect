package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.ComprobanteDAO;
import fvp.frutas_verduras.proyect.model.Comprobante;
import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;
import java.sql.SQLException;

/** GET /comprobante?pedido=1  descarga el PDF */
@WebServlet("/comprobante")
public class ComprobanteServlet extends HttpServlet {

    private static final String LOGO = "/views/assets/img/Krocia-marca/01-logo-web/krocia-cabecera-80px.png";
    private static final String MASCOTA = "/views/assets/img/Krocia-logo-con-mascota/krocia-cabecera-mascota-160px.png";
    private final ComprobanteDAO dao = new ComprobanteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        Usuario u = Web.usuario(req);
        if (u == null) {
            res.sendRedirect(req.getContextPath() + Web.VISTAS + "auth.jsp?modo=login");
            return;
        }
        Integer pedidoId = Web.entero(req, "pedido");
        if (pedidoId == null) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        Comprobante c;
        try {
            c = dao.obtener(pedidoId, u.getId(), "ADMIN".equals(u.getRol()));
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        if (c == null) {
            res.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        byte[] pdf;
        try (InputStream logo = getServletContext().getResourceAsStream(LOGO);
             InputStream mascota = getServletContext().getResourceAsStream(MASCOTA)) {
            pdf = ComprobantePdf.generar(c, logo, mascota);
        }
        res.setContentType("application/pdf");
        res.setHeader("Content-Disposition", "attachment; filename=\"comprobante-crispa-" + pedidoId + ".pdf\"");
        res.setContentLength(pdf.length);
        res.getOutputStream().write(pdf);
    }
}
