package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.UsuarioDAO;
import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

/** POST /login, /registro y /salir */
@WebServlet(urlPatterns = {"/login", "/registro", "/salir"})
public class AuthServlet extends HttpServlet {

    private final UsuarioDAO dao = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.sendRedirect(req.getContextPath() + Web.VISTAS + "auth.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getServletPath().substring(1);

        if (accion.equals("salir")) {
            HttpSession s = req.getSession(false);
            if (s != null) {
                s.invalidate();
            }
            res.sendRedirect(req.getContextPath() + "/catalogo");
            return;
        }

        boolean registro = accion.equals("registro");
        String correo = Web.texto(req, "correo");
        String password = req.getParameter("password") == null ? "" : req.getParameter("password");

        try {
            if (registro) {
                String nombre = Web.texto(req, "nombre");
                String telefono = Web.texto(req, "telefono");
                if (nombre.isEmpty() || correo.isEmpty() || telefono.isEmpty()) {
                    fallar(req, res, "registro", "Completa todos los campos.");
                    return;
                }
                if (password.length() < 8 || password.getBytes("UTF-8").length > 72) {
                    fallar(req, res, "registro", "La contraseña debe tener entre 8 y 72 caracteres.");
                    return;
                }
                if (!password.equals(req.getParameter("confirmar"))) {
                    fallar(req, res, "registro", "Las contraseñas no coinciden.");
                    return;
                }
                dao.registrar(nombre, correo, password, telefono);
            }

            Usuario u = dao.autenticar(correo, password);
            if (u == null) {
                fallar(req, res, "login", "Correo o contraseña incorrectos.");
                return;
            }

            HttpSession session = req.getSession();
            req.changeSessionId();
            session.setAttribute("usuario", u);

            String rol = u.getRol() == null ? "" : u.getRol().trim();

            if ("ADMIN".equalsIgnoreCase(rol)) {
                res.sendRedirect(req.getContextPath() + "/views/privete/admin.jsp");
                return;
            }

            // Solo se vuelve a paginas propias conocidas (como estaba antes para cliente)
            String volver = Web.texto(req, "volver");
            if (!volver.matches("/(carrito|catalogo|producto\\?id=[0-9]+)")) {
                volver = "/catalogo";
            }
            res.sendRedirect(req.getContextPath() + volver);

        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState())) {
                fallar(req, res, "registro", "Ese correo ya tiene una cuenta.");
            } else if ("22001".equals(e.getSQLState())) {
                fallar(req, res, "registro", "Uno de los datos es demasiado largo.");
            } else {
                throw new ServletException(e);
            }
        }
    }

    private void fallar(HttpServletRequest req, HttpServletResponse res, String modo, String mensaje)
            throws ServletException, IOException {
        req.setAttribute("error", mensaje);
        req.getRequestDispatcher(Web.VISTAS + "auth.jsp?modo=" + modo).forward(req, res);
    }
}