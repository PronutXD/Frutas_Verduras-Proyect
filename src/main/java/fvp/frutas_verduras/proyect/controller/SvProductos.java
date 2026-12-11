package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.dao.ProductoAdminDAO;
import fvp.frutas_verduras.proyect.model.ProductoAdmin;
import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * GET  /admin/productos                   -> productos con su desglose de inventario
 * POST /admin/productos accion=crear      -> nombre, categoria, presentacion, precio, costo, imagen_url, existencia
 * POST /admin/productos accion=movimiento -> id, tipo (entradas|vendidas|muestras|devoluciones|ajustes), cantidad
 * POST /admin/productos accion=estado     -> id, estado (DISPONIBLE|AGOTADO|PROXIMAMENTE|OCULTO)
 */
@WebServlet("/admin/productos")
public class SvProductos extends SvBase {

    private static final Set<String> ESTADOS = Set.of("DISPONIBLE", "AGOTADO", "PROXIMAMENTE", "OCULTO");
    private final ProductoAdminDAO dao = new ProductoAdminDAO();

    @Override
    protected Object obtener(HttpServletRequest req, Usuario admin) throws SQLException {
        List<Object> salida = new ArrayList<>();
        for (ProductoAdmin p : dao.listar()) {
            salida.add(p.mapa());
        }
        return salida;
    }

    @Override
    protected Object enviar(HttpServletRequest req, Usuario admin) throws SQLException, ErrorSv {
        switch (Web.texto(req, "accion")) {
            case "crear":
                return crear(req);
            case "movimiento":
                return movimiento(req);
            case "estado":
                return estado(req);
            default:
                throw new ErrorSv(400, "Acción no válida.");
        }
    }

    private Object crear(HttpServletRequest req) throws SQLException, ErrorSv {
        String nombre = Web.texto(req, "nombre");
        String categoria = Web.texto(req, "categoria");
        String presentacion = Web.texto(req, "presentacion");
        String imagen = Web.texto(req, "imagen_url");
        if (nombre.isEmpty() || nombre.length() > 100) {
            throw new ErrorSv(400, "El nombre es obligatorio (máximo 100 caracteres).");
        }
        if (presentacion.isEmpty() || presentacion.length() > 50) {
            throw new ErrorSv(400, "La presentación es obligatoria (máximo 50 caracteres).");
        }
        if (!imagen.isEmpty() && (imagen.length() > 500 || !imagen.matches("(?i)https?://\\S+"))) {
            throw new ErrorSv(400, "La imagen debe ser un enlace que empiece con http:// o https://.");
        }
        BigDecimal precio = dinero(req, "precio", "El precio");
        String costoTexto = Web.texto(req, "costo");
        BigDecimal costo = costoTexto.isEmpty() ? BigDecimal.ZERO : dinero(req, "costo", "El costo");
        Integer existencia = Web.texto(req, "existencia").isEmpty() ? Integer.valueOf(0) : Web.entero(req, "existencia");
        if (existencia == null || existencia < 0 || existencia > 1_000_000) {
            throw new ErrorSv(400, "La existencia inicial no es válida.");
        }
        int id = dao.crear(nombre, categoria, presentacion, precio, costo, imagen, existencia);
        if (id < 0) {
            throw new ErrorSv(400, "La categoría no existe.");
        }
        Map<String, Object> m = ok();
        m.put("id", id);
        return m;
    }

    private Object movimiento(HttpServletRequest req) throws SQLException, ErrorSv {
        Integer id = Web.entero(req, "id");
        Integer cantidad = Web.entero(req, "cantidad");
        if (id == null || cantidad == null || cantidad == 0 || Math.abs((long) cantidad) > 1_000_000) {
            throw new ErrorSv(400, "La cantidad no es válida.");
        }
        if (!dao.registrarMovimiento(id, Web.texto(req, "tipo"), cantidad)) {
            throw new ErrorSv(409, "No se pudo registrar: la existencia no puede quedar en negativo.");
        }
        return ok();
    }

    private Object estado(HttpServletRequest req) throws SQLException, ErrorSv {
        Integer id = Web.entero(req, "id");
        String estado = Web.texto(req, "estado");
        if (id == null || !ESTADOS.contains(estado)) {
            throw new ErrorSv(400, "Estado no válido.");
        }
        if (!dao.cambiarEstado(id, estado)) {
            throw new ErrorSv(404, "El producto no existe.");
        }
        return ok();
    }
}
