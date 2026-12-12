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
 * POST /admin/productos accion=crear      -> nombre, categoria, presentacion, precio, costo, descripcion, ingredientes,
 *                                            descripcion_larga, sabor_textura, usos, conservacion, vida_util, elaboracion,
 *                                            imagen1..imagen4 (frontal, trasera, en perspectiva, en uso), existencia
 * POST /admin/productos accion=editar     -> lo mismo + id y estado (DISPONIBLE|AGOTADO|PROXIMAMENTE|OCULTO), sin existencia
 * POST /admin/productos accion=movimiento -> id, tipo (entradas|vendidas|muestras|devoluciones|ajustes), cantidad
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
            case "editar":
                return editar(req);
            default:
                throw new ErrorSv(400, "Acción no válida.");
        }
    }

    /** Datos comunes de "crear" y "editar", ya validados. */
    private record Datos(String nombre, String categoria, String presentacion, BigDecimal precio, BigDecimal costo,
                         String descripcion, String ingredientes, Map<String, String> ficha,
                         List<String> imagenes) {
    }

    private Datos leer(HttpServletRequest req) throws ErrorSv {
        String nombre = Web.texto(req, "nombre");
        String presentacion = Web.texto(req, "presentacion");
        String descripcion = Web.texto(req, "descripcion");
        String ingredientes = Web.texto(req, "ingredientes");
        if (nombre.isEmpty() || nombre.length() > 100) {
            throw new ErrorSv(400, "El nombre es obligatorio (máximo 100 caracteres).");
        }
        if (presentacion.isEmpty() || presentacion.length() > 50) {
            throw new ErrorSv(400, "La presentación es obligatoria (máximo 50 caracteres).");
        }
        if (descripcion.length() > 255 || ingredientes.length() > 255) {
            throw new ErrorSv(400, "La descripción y los ingredientes admiten máximo 255 caracteres.");
        }
        List<String> imagenes = new ArrayList<>();
        for (int i = 1; i <= ProductoAdminDAO.VISTAS; i++) {
            String url = Web.texto(req, "imagen" + i);
            if (!url.isEmpty() && (url.length() > 500 || !url.matches("(?i)https?://\\S+"))) {
                throw new ErrorSv(400, "Las imágenes deben ser enlaces que empiecen con http:// o https://.");
            }
            imagenes.add(url);
        }
        Map<String, String> ficha = new LinkedHashMap<>();
        for (String campo : ProductoAdminDAO.CAMPOS_FICHA) {
            String valor = Web.texto(req, campo);
            int maximo = campo.equals("descripcion_larga") || campo.equals("sabor_textura") || campo.equals("conservacion")
                    ? 2000 : campo.equals("vida_util") ? 100 : 255;
            if (valor.length() > maximo) {
                throw new ErrorSv(400, "El campo \"" + campo.replace('_', ' ') + "\" admite máximo " + maximo + " caracteres.");
            }
            ficha.put(campo, valor);
        }
        BigDecimal precio = dinero(req, "precio", "El precio");
        String costoTexto = Web.texto(req, "costo");
        BigDecimal costo = costoTexto.isEmpty() ? BigDecimal.ZERO : dinero(req, "costo", "El costo");
        return new Datos(nombre, Web.texto(req, "categoria"), presentacion, precio, costo, descripcion, ingredientes, ficha, imagenes);
    }

    private Object crear(HttpServletRequest req) throws SQLException, ErrorSv {
        Datos d = leer(req);
        Integer existencia = Web.texto(req, "existencia").isEmpty() ? Integer.valueOf(0) : Web.entero(req, "existencia");
        if (existencia == null || existencia < 0 || existencia > 1_000_000) {
            throw new ErrorSv(400, "La existencia inicial no es válida.");
        }
        int id = dao.crear(d.nombre(), d.categoria(), d.presentacion(), d.precio(), d.costo(),
                d.descripcion(), d.ingredientes(), d.ficha(), d.imagenes(), existencia);
        if (id < 0) {
            throw new ErrorSv(400, "La categoría no existe.");
        }
        Map<String, Object> m = ok();
        m.put("id", id);
        return m;
    }

    private Object editar(HttpServletRequest req) throws SQLException, ErrorSv {
        Integer id = Web.entero(req, "id");
        String estado = Web.texto(req, "estado");
        if (id == null || !ESTADOS.contains(estado)) {
            throw new ErrorSv(400, "Datos del producto no válidos.");
        }
        Datos d = leer(req);
        switch (dao.actualizar(id, d.nombre(), d.categoria(), d.presentacion(), d.precio(), d.costo(),
                d.descripcion(), d.ingredientes(), d.ficha(), estado, d.imagenes())) {
            case 1:
                throw new ErrorSv(404, "El producto no existe.");
            case 2:
                throw new ErrorSv(400, "La categoría no existe.");
            default:
                return ok();
        }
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
}
