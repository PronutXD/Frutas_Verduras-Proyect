package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Base de todos los servlets de administración (Sv*). Responden JSON y:
 *  - exigen sesión iniciada con rol ADMIN (401 / 403 si no);
 *  - en POST exigen la cabecera X-Requested-With (la pone el panel; un formulario de otro sitio no puede),
 *    como defensa contra CSRF;
 *  - convierten los errores de la base en un 500 sin mostrar detalles.
 */
abstract class SvBase extends HttpServlet {

    /** GET: devuelve el objeto a escribir como JSON. */
    protected Object obtener(HttpServletRequest req, Usuario admin) throws SQLException {
        throw new UnsupportedOperationException();
    }

    /** POST: devuelve el objeto a escribir como JSON. Para fallar, lanza {@link ErrorSv}. */
    protected Object enviar(HttpServletRequest req, Usuario admin) throws SQLException, ErrorSv {
        throw new UnsupportedOperationException();
    }

    @Override
    protected final void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        procesar(req, res, false);
    }

    @Override
    protected final void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        procesar(req, res, true);
    }

    private void procesar(HttpServletRequest req, HttpServletResponse res, boolean post) throws IOException {
        req.setCharacterEncoding("UTF-8");
        res.setCharacterEncoding("UTF-8");
        res.setContentType("application/json");
        res.setHeader("Cache-Control", "no-store");

        Usuario u = Web.usuario(req);
        if (u == null) {
            responder(res, 401, error("Inicia sesión para continuar."));
            return;
        }
        if (u.getRol() == null || !"ADMIN".equalsIgnoreCase(u.getRol().trim())) {
            responder(res, 403, error("No tienes permiso para esta acción."));
            return;
        }
        if (post && req.getHeader("X-Requested-With") == null) {
            responder(res, 403, error("Petición no válida."));
            return;
        }
        try {
            Object cuerpo = post ? enviar(req, u) : obtener(req, u);
            responder(res, 200, cuerpo);
        } catch (ErrorSv e) {
            responder(res, e.estado, error(e.getMessage()));
        } catch (UnsupportedOperationException e) {
            responder(res, 405, error("Método no permitido."));
        } catch (SQLException e) {
            log("Error de base de datos en " + req.getServletPath(), e);
            responder(res, 500, error("No se pudo completar la operación. Intenta de nuevo."));
        }
    }

    private static void responder(HttpServletResponse res, int estado, Object cuerpo) throws IOException {
        res.setStatus(estado);
        res.getWriter().write(Json.escribir(cuerpo));
    }

    protected static Map<String, Object> error(String mensaje) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("error", mensaje);
        return m;
    }

    protected static Map<String, Object> ok() {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("ok", true);
        return m;
    }

    /** Decimal con punto, no negativo y con a lo sumo 2 decimales y 8 dígitos enteros; si no, lanza ErrorSv. */
    protected static BigDecimal dinero(HttpServletRequest req, String nombre, String etiqueta) throws ErrorSv {
        try {
            BigDecimal d = new BigDecimal(Web.texto(req, nombre));
            if (d.signum() < 0 || d.scale() > 2 || d.precision() - d.scale() > 8) {
                throw new NumberFormatException();
            }
            return d;
        } catch (NumberFormatException e) {
            throw new ErrorSv(400, etiqueta + " no es válido.");
        }
    }

    /** Falla con un estado HTTP y un mensaje que se muestra al administrador. */
    static final class ErrorSv extends Exception {
        final int estado;

        ErrorSv(int estado, String mensaje) {
            super(mensaje);
            this.estado = estado;
        }
    }
}
