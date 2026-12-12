package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.PreguntaDAO;
import fvp.frutas_verduras.proyect.dao.PreguntaDAO.Pregunta;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Chatbot del cliente (público, solo lectura): responde con las preguntas frecuentes de la base.
 * GET /chat/preguntas        -> [{id, pregunta}] para los botones de preguntas rápidas
 * GET /chat/cliente?id=N     -> {texto, encontrada} la respuesta de esa pregunta (el cliente solo elige entre las predefinidas)
 */
@WebServlet(urlPatterns = {"/chat/preguntas", "/chat/cliente"})
public class ChatbotServlet extends HttpServlet {

    private static final String SIN_RESPUESTA =
            "No encontré esa pregunta. Escríbenos por nuestras redes sociales y te ayudamos personalmente.";
    private final PreguntaDAO dao = new PreguntaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        res.setCharacterEncoding("UTF-8");
        res.setContentType("application/json");
        res.setHeader("Cache-Control", "no-store");
        try {
            List<Pregunta> faq = dao.listarActivas();
            Object cuerpo;
            if (req.getServletPath().equals("/chat/preguntas")) {
                List<Object> lista = new ArrayList<>();
                for (Pregunta p : faq) {
                    Map<String, Object> m = new LinkedHashMap<>();
                    m.put("id", p.id());
                    m.put("pregunta", p.pregunta());
                    lista.add(m);
                }
                cuerpo = lista;
            } else {
                cuerpo = responder(req, faq);
            }
            res.getWriter().write(Json.escribir(cuerpo));
        } catch (SQLException e) {
            log("Error de base de datos en el chatbot del cliente", e);
            res.setStatus(500);
            res.getWriter().write(Json.escribir(Map.of("error", "No pude consultar las preguntas ahora. Intenta de nuevo.")));
        }
    }

    private Map<String, Object> responder(HttpServletRequest req, List<Pregunta> faq) {
        Map<String, Object> m = new LinkedHashMap<>();
        Integer id = Web.entero(req, "id");
        if (id != null) {
            for (Pregunta p : faq) {
                if (p.id() == id) {
                    m.put("texto", p.respuesta());
                    m.put("encontrada", true);
                    return m;
                }
            }
        }
        m.put("texto", SIN_RESPUESTA);
        m.put("encontrada", false);
        return m;
    }
}
