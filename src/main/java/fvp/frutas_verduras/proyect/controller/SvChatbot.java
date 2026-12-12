package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.ChatbotAdminDAO;
import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import java.sql.SQLException;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * GET /admin/chatbot?q=texto -> { texto, cifra, detalle, progreso? }
 * Asistente de negocio de solo lectura: reconoce la intención por palabras clave y ejecuta una consulta fija.
 */
@WebServlet("/admin/chatbot")
public class SvChatbot extends SvBase {

    private final ChatbotAdminDAO dao = new ChatbotAdminDAO();

    @Override
    protected Object obtener(HttpServletRequest req, Usuario admin) throws SQLException {
        String q = Texto.normalizar(Web.texto(req, "q"));
        if (q.length() > 300) {
            q = q.substring(0, 300);
        }
        // El orden importa: lo más específico va primero.
        if (tiene(q, "pendiente", "por entregar", "sin entregar")) {
            return dao.pendientes();
        }
        if (tiene(q, "ganancia", "utilidad", "beneficio", "margen")) {
            return dao.ganancia();
        }
        if (tiene(q, "recuper", "cubrir", "invers", "falta", "amortiz")) {
            return dao.recuperar();
        }
        if (tiene(q, "perdida", "merma", "desperdicio", "muestra")) {
            return dao.perdidas();
        }
        if (tiene(q, "mas vendido", "popular", "top", "mejor")) {
            return dao.masVendido();
        }
        if (tiene(q, "stock", "agot", "queda", "inventario", "existencia")) {
            return dao.stockBajo();
        }
        if (tiene(q, "mes", "mensual")) {
            return dao.ventasMes();
        }
        if (tiene(q, "hoy", "venta", "vendi", "ingres")) {
            return dao.ventasHoy();
        }
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("texto", "No entendí esa consulta. Prueba con: ventas de hoy, ventas del mes, ganancia del mes, "
                + "pérdidas, recuperar inventario, más vendido, stock bajo o pedidos pendientes.");
        m.put("cifra", "");
        m.put("detalle", "");
        return m;
    }

    private static boolean tiene(String q, String... claves) {
        for (String c : claves) {
            if (q.contains(c)) {
                return true;
            }
        }
        return false;
    }
}
