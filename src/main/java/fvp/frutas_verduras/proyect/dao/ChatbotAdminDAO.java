package fvp.frutas_verduras.proyect.dao;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Consultas del asistente de negocio (solo lectura). Cada método ejecuta consultas fijas y devuelve
 * { texto, cifra, detalle, progreso? } para mostrarse como tarjeta.
 */
public class ChatbotAdminDAO extends BaseDAO {

    /** Existencia a partir de la cual un producto se considera con stock bajo. */
    public static final int STOCK_BAJO = 5;

    private static final String ZONA = "'America/Tegucigalpa'";
    private static final String HOY = "(creado_en AT TIME ZONE " + ZONA + ")::date = (now() AT TIME ZONE " + ZONA + ")::date";
    private static final String MES = "date_trunc('month', creado_en AT TIME ZONE " + ZONA + ") = date_trunc('month', now() AT TIME ZONE " + ZONA + ")";

    private static String lempiras(BigDecimal v) {
        return "L " + new DecimalFormat("#,##0.00", DecimalFormatSymbols.getInstance(Locale.US)).format(v);
    }

    private static Map<String, Object> tarjeta(String texto, String cifra, String detalle) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("texto", texto);
        m.put("cifra", cifra);
        m.put("detalle", detalle);
        return m;
    }

    private static String pedidos(long n) {
        return n + (n == 1 ? " pedido" : " pedidos");
    }

    private static String unidades(long n) {
        return n + (n == 1 ? " unidad" : " unidades");
    }

    public Map<String, Object> ventasHoy() throws SQLException {
        return ventas("Hoy", HOY, "hoy");
    }

    public Map<String, Object> ventasMes() throws SQLException {
        return ventas("Este mes", MES, "este mes");
    }

    private Map<String, Object> ventas(String cuando, String filtro, String corto) throws SQLException {
        String sql = "SELECT COUNT(*) FILTER (WHERE estado = 'ENTREGADO'), COALESCE(SUM(total) FILTER (WHERE estado = 'ENTREGADO'), 0), "
                + "COUNT(*) FILTER (WHERE estado = 'PENDIENTE'), COALESCE(SUM(total) FILTER (WHERE estado = 'PENDIENTE'), 0) "
                + "FROM vista_pedido WHERE " + filtro;
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            rs.next();
            long entregados = rs.getLong(1);
            long pendientes = rs.getLong(3);
            return tarjeta(cuando + " llevas " + pedidos(entregados) + " entregados.", lempiras(rs.getBigDecimal(2)),
                    pendientes == 0 ? "No hay pedidos pendientes de " + corto + "."
                            : pedidos(pendientes) + " pendientes por " + lempiras(rs.getBigDecimal(4)));
        }
    }

    public Map<String, Object> pendientes() throws SQLException {
        String sql = "SELECT COUNT(*), COALESCE(SUM(total), 0), MIN(creado_en AT TIME ZONE " + ZONA + ") "
                + "FROM vista_pedido WHERE estado = 'PENDIENTE'";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            rs.next();
            long n = rs.getLong(1);
            if (n == 0) {
                return tarjeta("No tienes pedidos pendientes.", "0", "Todo está al día.");
            }
            String desde = rs.getTimestamp(3).toLocalDateTime().toLocalDate().toString();
            return tarjeta("Pedidos pendientes de entregar:", String.valueOf(n),
                    "Suman " + lempiras(rs.getBigDecimal(2)) + ". El más antiguo es del " + desde + ".");
        }
    }

    public Map<String, Object> ganancia() throws SQLException {
        String ventas = "SELECT COALESCE(SUM(total), 0), COALESCE(SUM(costo), 0) FROM vista_pedido WHERE estado = 'ENTREGADO' AND " + MES;
        String gastos = "SELECT COALESCE(SUM(monto), 0) FROM gasto WHERE date_trunc('month', fecha) = date_trunc('month', (now() AT TIME ZONE "
                + ZONA + ")::date)";
        try (Connection cn = abrir()) {
            BigDecimal ingreso;
            BigDecimal costo;
            BigDecimal gasto;
            try (PreparedStatement ps = cn.prepareStatement(ventas); ResultSet rs = ps.executeQuery()) {
                rs.next();
                ingreso = rs.getBigDecimal(1);
                costo = rs.getBigDecimal(2);
            }
            try (PreparedStatement ps = cn.prepareStatement(gastos); ResultSet rs = ps.executeQuery()) {
                rs.next();
                gasto = rs.getBigDecimal(1);
            }
            return tarjeta("Ganancia del mes (ventas − costos − gastos):", lempiras(ingreso.subtract(costo).subtract(gasto)),
                    "Ventas " + lempiras(ingreso) + " − Costos " + lempiras(costo) + " − Gastos " + lempiras(gasto));
        }
    }

    /** Mermas: muestras regaladas y ajustes negativos del mes, valorados al costo del producto. */
    public Map<String, Object> perdidas() throws SQLException {
        String sql = "SELECT COALESCE(-SUM(m.cantidad), 0), COALESCE(-SUM(m.cantidad * p.costo_unitario), 0) "
                + "FROM movimiento_inventario m JOIN producto p ON p.id = m.producto_id "
                + "WHERE (m.tipo = 'MUESTRA' OR (m.tipo = 'AJUSTE' AND m.cantidad < 0)) AND " + MES.replace("creado_en", "m.creado_en");
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            rs.next();
            long uds = rs.getLong(1);
            return tarjeta(uds == 0 ? "Este mes no hay mermas registradas." : "Este mes se registraron mermas y muestras por:",
                    lempiras(rs.getBigDecimal(2)), unidades(uds) + " entre muestras y ajustes negativos, al costo del producto.");
        }
    }

    /** Cuánto de lo invertido en inventario ya se recuperó con las ventas entregadas. */
    public Map<String, Object> recuperar() throws SQLException {
        String inversion = "SELECT COALESCE(SUM(m.cantidad * p.costo_unitario), 0) FROM movimiento_inventario m "
                + "JOIN producto p ON p.id = m.producto_id WHERE m.tipo IN ('INICIAL', 'ENTRADA')";
        String ventas = "SELECT COUNT(*), COALESCE(SUM(total), 0) FROM vista_pedido WHERE estado = 'ENTREGADO'";
        try (Connection cn = abrir()) {
            BigDecimal invertido;
            BigDecimal vendido;
            long entregados;
            try (PreparedStatement ps = cn.prepareStatement(inversion); ResultSet rs = ps.executeQuery()) {
                rs.next();
                invertido = rs.getBigDecimal(1);
            }
            try (PreparedStatement ps = cn.prepareStatement(ventas); ResultSet rs = ps.executeQuery()) {
                rs.next();
                entregados = rs.getLong(1);
                vendido = rs.getBigDecimal(2);
            }
            if (invertido.signum() == 0) {
                return tarjeta("Aún no hay costos registrados en tus productos.", lempiras(BigDecimal.ZERO),
                        "Pon el costo por unidad de cada producto para calcular la recuperación del inventario.");
            }
            BigDecimal falta = invertido.subtract(vendido).max(BigDecimal.ZERO);
            int progreso = vendido.multiply(BigDecimal.valueOf(100)).divide(invertido, 0, RoundingMode.DOWN).min(BigDecimal.valueOf(100)).intValue();
            String detalle;
            if (falta.signum() == 0) {
                detalle = "Ya recuperaste el inventario: invertiste " + lempiras(invertido) + " y llevas " + lempiras(vendido) + " vendidos.";
            } else if (entregados == 0) {
                detalle = "Invertiste " + lempiras(invertido) + " y aún no hay pedidos entregados.";
            } else {
                BigDecimal promedio = vendido.divide(BigDecimal.valueOf(entregados), 2, RoundingMode.HALF_UP);
                long faltan = falta.divide(promedio, 0, RoundingMode.CEILING).longValue();
                detalle = "Invertiste " + lempiras(invertido) + " y llevas " + lempiras(vendido) + " vendidos. Faltan ~"
                        + pedidos(faltan) + " al promedio de " + lempiras(promedio) + ".";
            }
            Map<String, Object> m = tarjeta(falta.signum() == 0 ? "Inventario recuperado." : "Te falta por recuperar del inventario:",
                    lempiras(falta), detalle);
            m.put("progreso", progreso);
            return m;
        }
    }

    public Map<String, Object> masVendido() throws SQLException {
        String sql = "SELECT producto, unidades FROM vista_productos_vendidos ORDER BY unidades DESC, producto LIMIT 3";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            List<String> filas = new ArrayList<>();
            String primero = null;
            long uds = 0;
            while (rs.next()) {
                if (primero == null) {
                    primero = rs.getString(1);
                    uds = rs.getLong(2);
                }
                filas.add(rs.getString(1) + " (" + unidades(rs.getLong(2)) + ")");
            }
            if (primero == null) {
                return tarjeta("Todavía no hay pedidos entregados.", "—", "Cuando entregues pedidos verás aquí lo más vendido.");
            }
            return tarjeta("El producto más vendido (pedidos entregados) es " + primero + ".", unidades(uds),
                    "Top: " + String.join(" · ", filas));
        }
    }

    public Map<String, Object> stockBajo() throws SQLException {
        String sql = "SELECT p.nombre, s.existencia FROM stock_producto s JOIN producto p ON p.id = s.producto_id "
                + "WHERE p.estado <> 'OCULTO' AND s.existencia <= ? ORDER BY s.existencia, p.nombre LIMIT 8";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, STOCK_BAJO);
            try (ResultSet rs = ps.executeQuery()) {
                List<String> filas = new ArrayList<>();
                while (rs.next()) {
                    filas.add(rs.getString(1) + " (" + rs.getLong(2) + " uds)");
                }
                if (filas.isEmpty()) {
                    return tarjeta("Ningún producto tiene stock bajo.", "0", "Todos tienen más de " + STOCK_BAJO + " unidades.");
                }
                return tarjeta(filas.size() + (filas.size() == 1 ? " producto con " : " productos con ") + STOCK_BAJO + " unidades o menos.",
                        String.valueOf(filas.size()), String.join(" · ", filas));
            }
        }
    }
}
