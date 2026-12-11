package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.ProductoAdmin;
import java.math.BigDecimal;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Productos e inventario para el panel de administración. */
public class ProductoAdminDAO extends BaseDAO {

    private static final SecureRandom AZAR = new SecureRandom();

    /** Tipo de movimiento de la pantalla -> [tipo en la base, signo]. */
    private static final Map<String, Object[]> MOVIMIENTOS = Map.of(
            "entradas", new Object[]{"ENTRADA", 1},
            "vendidas", new Object[]{"VENTA", -1},
            "muestras", new Object[]{"MUESTRA", -1},
            "devoluciones", new Object[]{"DEVOLUCION", 1},
            "ajustes", new Object[]{"AJUSTE", 0});   // 0: la cantidad ya trae su signo

    public List<ProductoAdmin> listar() throws SQLException {
        String sql = "SELECT p.id, p.nombre, c.nombre AS categoria, p.presentacion, p.precio, p.costo_unitario, p.estado, "
                + "COALESCE(i.url, '') AS imagen_url, "
                + "COALESCE(SUM(m.cantidad) FILTER (WHERE m.tipo = 'INICIAL'), 0) AS inicial, "
                + "COALESCE(SUM(m.cantidad) FILTER (WHERE m.tipo = 'ENTRADA'), 0) AS entradas, "
                + "COALESCE(-SUM(m.cantidad) FILTER (WHERE m.tipo = 'VENTA'), 0) AS vendidas, "
                + "COALESCE(-SUM(m.cantidad) FILTER (WHERE m.tipo = 'MUESTRA'), 0) AS muestras, "
                + "COALESCE(SUM(m.cantidad) FILTER (WHERE m.tipo = 'DEVOLUCION'), 0) AS devoluciones, "
                + "COALESCE(SUM(m.cantidad) FILTER (WHERE m.tipo = 'AJUSTE'), 0) AS ajustes "
                + "FROM producto p JOIN categoria c ON c.id = p.categoria_id "
                + "LEFT JOIN producto_imagen i ON i.producto_id = p.id AND i.orden = 1 "
                + "LEFT JOIN movimiento_inventario m ON m.producto_id = p.id "
                + "GROUP BY p.id, c.nombre, i.url ORDER BY p.nombre";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            List<ProductoAdmin> lista = new ArrayList<>();
            while (rs.next()) {
                lista.add(new ProductoAdmin(rs.getInt("id"), rs.getString("nombre"), rs.getString("categoria"),
                        rs.getString("presentacion"), rs.getBigDecimal("precio"), rs.getBigDecimal("costo_unitario"),
                        rs.getString("estado"), rs.getString("imagen_url"),
                        rs.getInt("inicial"), rs.getInt("entradas"), rs.getInt("vendidas"),
                        rs.getInt("muestras"), rs.getInt("devoluciones"), rs.getInt("ajustes")));
            }
            return lista;
        }
    }

    /**
     * Crea el producto, su imagen principal y su existencia inicial en una sola transacción.
     * Devuelve el id nuevo, o -1 si la categoría no existe.
     */
    public int crear(String nombre, String categoria, String presentacion, BigDecimal precio, BigDecimal costo,
                     String imagenUrl, int existenciaInicial) throws SQLException {
        try (Connection cn = abrir()) {
            cn.setAutoCommit(false);
            try {
                Integer categoriaId = null;
                try (PreparedStatement ps = cn.prepareStatement("SELECT id FROM categoria WHERE lower(nombre) = lower(?)")) {
                    ps.setString(1, categoria);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            categoriaId = rs.getInt(1);
                        }
                    }
                }
                if (categoriaId == null) {
                    cn.rollback();
                    return -1;
                }

                // Si la tabla trae una columna "codigo" obligatoria, se genera una.
                boolean conCodigo = false;
                String hayCodigo = "SELECT 1 FROM information_schema.columns "
                        + "WHERE table_schema = 'crispa' AND table_name = 'producto' AND column_name = 'codigo'";
                try (PreparedStatement ps = cn.prepareStatement(hayCodigo); ResultSet rs = ps.executeQuery()) {
                    conCodigo = rs.next();
                }

                int id;
                String insertar = conCodigo
                        ? "INSERT INTO producto (categoria_id, nombre, presentacion, precio, costo_unitario, codigo) "
                          + "VALUES (?, ?, ?, ?, ?, ?) RETURNING id"
                        : "INSERT INTO producto (categoria_id, nombre, presentacion, precio, costo_unitario) "
                          + "VALUES (?, ?, ?, ?, ?) RETURNING id";
                try (PreparedStatement ps = cn.prepareStatement(insertar)) {
                    ps.setInt(1, categoriaId);
                    ps.setString(2, nombre);
                    ps.setString(3, presentacion);
                    ps.setBigDecimal(4, precio);
                    ps.setBigDecimal(5, costo);
                    if (conCodigo) {
                        ps.setString(6, codigoNuevo());
                    }
                    try (ResultSet rs = ps.executeQuery()) {
                        rs.next();
                        id = rs.getInt(1);
                    }
                }
                if (imagenUrl != null && !imagenUrl.isEmpty()) {
                    try (PreparedStatement ps = cn.prepareStatement(
                            "INSERT INTO producto_imagen (producto_id, url, texto_alternativo, orden) VALUES (?, ?, ?, 1)")) {
                        ps.setInt(1, id);
                        ps.setString(2, imagenUrl);
                        ps.setString(3, nombre);
                        ps.executeUpdate();
                    }
                }
                if (existenciaInicial > 0) {
                    try (PreparedStatement ps = cn.prepareStatement(
                            "INSERT INTO movimiento_inventario (producto_id, tipo, cantidad) VALUES (?, 'INICIAL', ?)")) {
                        ps.setInt(1, id);
                        ps.setInt(2, existenciaInicial);
                        ps.executeUpdate();
                    }
                }
                cn.commit();
                return id;
            } catch (SQLException e) {
                cn.rollback();
                throw e;
            }
        }
    }

    /**
     * Registra un movimiento de inventario. La cantidad llega siempre positiva, salvo en "ajustes".
     * Devuelve false si el tipo no existe o si la existencia quedaría en negativo.
     */
    public boolean registrarMovimiento(int productoId, String tipoPantalla, int cantidad) throws SQLException {
        Object[] tipo = MOVIMIENTOS.get(tipoPantalla);
        if (tipo == null || cantidad == 0) {
            return false;
        }
        int signo = (Integer) tipo[1];
        int firmada = signo == 0 ? cantidad : signo * Math.abs(cantidad);
        String sql = "INSERT INTO movimiento_inventario (producto_id, tipo, cantidad) "
                + "SELECT p.id, ?, ? FROM producto p WHERE p.id = ? "
                + "AND (SELECT COALESCE(SUM(cantidad), 0) FROM movimiento_inventario WHERE producto_id = p.id) + ? >= 0";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, (String) tipo[0]);
            ps.setInt(2, firmada);
            ps.setInt(3, productoId);
            ps.setInt(4, firmada);
            return ps.executeUpdate() == 1;
        }
    }

    public boolean cambiarEstado(int productoId, String estado) throws SQLException {
        try (Connection cn = abrir();
             PreparedStatement ps = cn.prepareStatement("UPDATE producto SET estado = ? WHERE id = ?")) {
            ps.setString(1, estado);
            ps.setInt(2, productoId);
            return ps.executeUpdate() == 1;
        }
    }

    private static String codigoNuevo() {
        String letras = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
        StringBuilder sb = new StringBuilder("KRO-");
        for (int i = 0; i < 6; i++) {
            sb.append(letras.charAt(AZAR.nextInt(letras.length())));
        }
        return sb.toString();
    }
}
