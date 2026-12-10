package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.ProductoDAO;
import fvp.frutas_verduras.proyect.model.ItemCarrito;
import fvp.frutas_verduras.proyect.model.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * El carrito vive en la sesión (productoId -> cantidad).
 * GET  /carrito
 * POST /carrito  accion = agregar | cantidad | eliminar, productoId, cantidad
 *      "agregar" responde el total de unidades (para el contador de la navbar)
 */
@WebServlet("/carrito")
public class CarritoServlet extends HttpServlet {

    private static final int MAXIMO = 20;
    private final ProductoDAO dao = new ProductoDAO();

    @SuppressWarnings("unchecked")
    static Map<Integer, Integer> carrito(HttpSession s) {
        Map<Integer, Integer> c = (Map<Integer, Integer>) s.getAttribute("carrito");
        if (c == null) {
            c = new LinkedHashMap<>();
            s.setAttribute("carrito", c);
        }
        return c;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        List<ItemCarrito> items = new ArrayList<>();
        try {
            Map<Integer, Integer> c = carrito(req.getSession());
            for (Map.Entry<Integer, Integer> e : new ArrayList<>(c.entrySet())) {
                Producto p = dao.buscarPorId(e.getKey());
                if (p == null || !"DISPONIBLE".equals(p.getEstado())) {
                    c.remove(e.getKey());
                } else {
                    items.add(new ItemCarrito(p, e.getValue()));
                }
            }
            req.setAttribute("sugeridos", dao.listar(null, null).stream()
                    .filter(p -> "DISPONIBLE".equals(p.getEstado()) && !c.containsKey(p.getId()))
                    .limit(3)
                    .toList());
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        req.setAttribute("items", items);
        req.setAttribute("carritoJson", json(items));
        req.getRequestDispatcher(Web.VISTAS + "carrito.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = Web.texto(req, "accion");
        Integer id = Web.entero(req, "productoId");
        Integer cantidad = Web.entero(req, "cantidad");
        if (id == null) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        Map<Integer, Integer> c = carrito(req.getSession());
        int n = cantidad == null ? 1 : Math.max(1, Math.min(MAXIMO, cantidad));

        switch (accion) {
            case "agregar" -> {
                c.merge(id, n, (a, b) -> Math.min(MAXIMO, a + b));
                res.setContentType("text/plain");
                res.getWriter().print(c.values().stream().mapToInt(Integer::intValue).sum());
            }
            case "cantidad" -> {
                c.replace(id, n);
                res.setStatus(HttpServletResponse.SC_NO_CONTENT);
            }
            case "eliminar" -> {
                c.remove(id);
                res.setStatus(HttpServletResponse.SC_NO_CONTENT);
            }
            default -> res.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    private static String json(List<ItemCarrito> items) {
        StringBuilder sb = new StringBuilder("[");
        for (ItemCarrito i : items) {
            Producto p = i.getProducto();
            if (sb.length() > 1) sb.append(',');
            sb.append("{\"id\":").append(p.getId())
              .append(",\"nombre\":").append(cadena(p.getNombre()))
              .append(",\"presentacion\":").append(cadena(p.getPresentacion()))
              .append(",\"imagen\":").append(p.getImagenUrl() == null ? "null" : cadena(p.getImagenUrl()))
              .append(",\"precio\":").append(p.getPrecio().toPlainString())
              .append(",\"cantidad\":").append(i.getCantidad()).append('}');
        }
        return sb.append(']').toString();
    }

    /** Texto seguro para escribirlo dentro de un <script>. */
    private static String cadena(String s) {
        StringBuilder sb = new StringBuilder("\"");
        for (char ch : s.toCharArray()) {
            if (ch == '"' || ch == '\\' || ch == '<' || ch == '>' || ch == '&' || ch < 0x20) {
                sb.append(String.format("\\u%04x", (int) ch));
            } else {
                sb.append(ch);
            }
        }
        return sb.append('"').toString();
    }
}