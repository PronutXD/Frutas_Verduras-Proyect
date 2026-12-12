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
import java.util.Set;

/**
 * Chatbot del cliente (público, solo lectura): responde con las preguntas frecuentes de la base.
 * GET /chat/preguntas        -> [{id, pregunta}] para los botones de preguntas rápidas
 * GET /chat/cliente?id=N     -> {texto} la respuesta de esa pregunta
 * GET /chat/cliente?q=texto  -> {texto, encontrada} la pregunta que más se parece a lo escrito
 */
@WebServlet(urlPatterns = {"/chat/preguntas", "/chat/cliente"})
public class ChatbotServlet extends HttpServlet {

    private static final String SIN_RESPUESTA =
            "No tengo esa respuesta todavía. Escríbenos por WhatsApp y te ayudamos personalmente.";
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
        String q = Web.texto(req, "q");
        if (q.length() > 200) {
            q = q.substring(0, 200);
        }
        Set<String> buscadas = Texto.raices(q);
        Pregunta mejor = null;
        int mejorPuntos = 0;
        for (Pregunta p : faq) {
            Set<String> enPregunta = Texto.raices(p.pregunta());
            Set<String> enRespuesta = Texto.raices(p.respuesta());
            int puntos = 0;
            for (String r : buscadas) {
                if (enPregunta.contains(r)) {
                    puntos += 3;          // coincide con la pregunta: pesa más
                } else if (enRespuesta.contains(r)) {
                    puntos += 2;
                }
            }
            if (puntos > mejorPuntos) {
                mejorPuntos = puntos;
                mejor = p;
            }
        }
        boolean hay = mejor != null && mejorPuntos >= 2;
        m.put("texto", hay ? mejor.respuesta() : SIN_RESPUESTA);
        m.put("encontrada", hay);
        return m;
    }
}
