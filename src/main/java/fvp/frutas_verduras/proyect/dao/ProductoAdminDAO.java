package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.ProductoAdmin;
import java.math.BigDecimal;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Productos e inventario para el panel de administración. */
public class ProductoAdminDAO extends BaseDAO {

    private static final SecureRandom AZAR = new SecureRandom();

    /** Cantidad de vistas por producto: 1 frontal, 2 trasera, 3 en perspectiva, 4 en uso. */
    public static final int VISTAS = 4;
    private static final String[] NOMBRE_VISTA = {"frontal", "trasera", "en perspectiva", "en uso"};

    /** Tipo de movimiento de la pantalla -> [tipo en la base, signo]. */
    private static final Map<String, Object[]> MOVIMIENTOS = Map.of(
            "entradas", new Object[]{"ENTRADA", 1},
            "vendidas", new Object[]{"VENTA", -1},
            "muestras", new Object[]{"MUESTRA", -1},
            "devoluciones", new Object[]{"DEVOLUCION", 1},
            "ajustes", new Object[]{"AJUSTE", 0});   // 0: la cantidad ya trae su signo

    public List<ProductoAdmin> listar() throws SQLException {
        String sql = "SELECT p.id, p.nombre, c.nombre AS categoria, p.presentacion, p.precio, p.costo_unitario, p.estado, "
                + "COALESCE(p.descripcion, '') AS descripcion, COALESCE(p.ingredientes, '') AS ingredientes, "
                + "COALESCE(p.descripcion_larga, '') AS descripcion_larga, COALESCE(p.sabor_textura, '') AS sabor_textura, "
                + "COALESCE(p.usos, '') AS usos, COALESCE(p.conservacion, '') AS conservacion, "
                + "COALESCE(p.vida_util, '') AS vida_util, COALESCE(p.elaboracion, '') AS elaboracion, "
                + "COALESCE(SUM(m.cantidad) FILTER (WHERE m.tipo = 'INICIAL'), 0) AS inicial, "
                + "COALESCE(SUM(m.cantidad) FILTER (WHERE m.tipo = 'ENTRADA'), 0) AS entradas, "
                + "COALESCE(-SUM(m.cantidad) FILTER (WHERE m.tipo = 'VENTA'), 0) AS vendidas, "
                + "COALESCE(-SUM(m.cantidad) FILTER (WHERE m.tipo = 'MUESTRA'), 0) AS muestras, "
                + "COALESCE(SUM(m.cantidad) FILTER (WHERE m.tipo = 'DEVOLUCION'), 0) AS devoluciones, "
                + "COALESCE(SUM(m.cantidad) FILTER (WHERE m.tipo = 'AJUSTE'), 0) AS ajustes "
                + "FROM producto p JOIN categoria c ON c.id = p.categoria_id "
                + "LEFT JOIN movimiento_inventario m ON m.producto_id = p.id "
                + "GROUP BY p.id, c.nombre ORDER BY p.nombre";
        String imagenes = "SELECT producto_id, orden, url FROM producto_imagen WHERE orden BETWEEN 1 AND " + VISTAS;
        try (Connection cn = abrir()) {
            Map<Integer, String[]> vistas = new HashMap<>();
            try (PreparedStatement ps = cn.prepareStatement(imagenes); ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    vistas.computeIfAbsent(rs.getInt("producto_id"), k -> vacias())[rs.getInt("orden") - 1] = rs.getString("url");
                }
            }
            try (PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
                List<ProductoAdmin> lista = new ArrayList<>();
                while (rs.next()) {
                    String[] v = vistas.getOrDefault(rs.getInt("id"), vacias());
                    lista.add(new ProductoAdmin(rs.getInt("id"), rs.getString("nombre"), rs.getString("categoria"),
                            rs.getString("presentacion"), rs.getBigDecimal("precio"), rs.getBigDecimal("costo_unitario"),
                            rs.getString("estado"), rs.getString("descripcion"), rs.getString("ingredientes"),
                            ficha(rs),
                            Arrays.asList(v), rs.getInt("inicial"), rs.getInt("entradas"), rs.getInt("vendidas"),
                            rs.getInt("muestras"), rs.getInt("devoluciones"), rs.getInt("ajustes")));
                }
                return lista;
            }
        }
    }

    /** Campos de la ficha, en el orden en que los muestra la pantalla. */
    public static final List<String> CAMPOS_FICHA =
            List.of("descripcion_larga", "sabor_textura", "usos", "conservacion", "vida_util", "elaboracion");

    private static Map<String, String> ficha(ResultSet rs) throws SQLException {
        Map<String, String> f = new java.util.LinkedHashMap<>();
        for (String c : CAMPOS_FICHA) {
            f.put(c, rs.getString(c));
        }
        return f;
    }

    private static final String SET_FICHA = "descripcion_larga = ?, sabor_textura = ?, usos = ?, "
            + "conservacion = ?, vida_util = ?, elaboracion = ?";

    private static void ponerFicha(PreparedStatement ps, int desde, Map<String, String> ficha) throws SQLException {
        for (int i = 0; i < CAMPOS_FICHA.size(); i++) {
            ps.setString(desde + i, vacioANulo(ficha.get(CAMPOS_FICHA.get(i))));
        }
    }

    private static String[] vacias() {
        String[] v = new String[VISTAS];
        Arrays.fill(v, "");
        return v;
    }

    /**
     * Crea el producto, su imagen principal y su existencia inicial en una sola transacción.
     * Devuelve el id nuevo, o -1 si la categoría no existe.
     */
    public int crear(String nombre, String categoria, String presentacion, BigDecimal precio, BigDecimal costo,
                     String descripcion, String ingredientes, Map<String, String> ficha,
                     List<String> imagenes, int existenciaInicial) throws SQLException {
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
                        ? "INSERT INTO producto (categoria_id, nombre, presentacion, precio, costo_unitario, descripcion, ingredientes, codigo, "
                          + "descripcion_larga, sabor_textura, usos, conservacion, vida_util, elaboracion) "
                          + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) RETURNING id"
                        : "INSERT INTO producto (categoria_id, nombre, presentacion, precio, costo_unitario, descripcion, ingredientes, "
                          + "descripcion_larga, sabor_textura, usos, conservacion, vida_util, elaboracion) "
                          + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) RETURNING id";
                try (PreparedStatement ps = cn.prepareStatement(insertar)) {
                    ps.setInt(1, categoriaId);
                    ps.setString(2, nombre);
                    ps.setString(3, presentacion);
                    ps.setBigDecimal(4, precio);
                    ps.setBigDecimal(5, costo);
                    ps.setString(6, vacioANulo(descripcion));
                    ps.setString(7, vacioANulo(ingredientes));
                    if (conCodigo) {
                        ps.setString(8, codigoNuevo());
                    }
                    ponerFicha(ps, conCodigo ? 9 : 8, ficha);
                    try (ResultSet rs = ps.executeQuery()) {
                        rs.next();
                        id = rs.getInt(1);
                    }
                }
                guardarImagenes(cn, id, nombre, imagenes);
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
     * Cambia los datos de un producto y sus 4 imágenes. Devuelve 0 si salió bien, 1 si el producto
     * no existe y 2 si la categoría no existe.
     */
    public int actualizar(int id, String nombre, String categoria, String presentacion, BigDecimal precio, BigDecimal costo,
                          String descripcion, String ingredientes, Map<String, String> ficha,
                          String estado, List<String> imagenes) throws SQLException {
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
                    return 2;
                }
                String sql = "UPDATE producto SET categoria_id = ?, nombre = ?, presentacion = ?, precio = ?, "
                        + "costo_unitario = ?, descripcion = ?, ingredientes = ?, estado = ?, "
                        + SET_FICHA + " WHERE id = ?";
                try (PreparedStatement ps = cn.prepareStatement(sql)) {
                    ps.setInt(1, categoriaId);
                    ps.setString(2, nombre);
                    ps.setString(3, presentacion);
                    ps.setBigDecimal(4, precio);
                    ps.setBigDecimal(5, costo);
                    ps.setString(6, vacioANulo(descripcion));
                    ps.setString(7, vacioANulo(ingredientes));
                    ps.setString(8, estado);
                    ponerFicha(ps, 9, ficha);
                    ps.setInt(15, id);
                    if (ps.executeUpdate() == 0) {
                        cn.rollback();
                        return 1;
                    }
                }
                guardarImagenes(cn, id, nombre, imagenes);
                cn.commit();
                return 0;
            } catch (SQLException e) {
                cn.rollback();
                throw e;
            }
        }
    }

    /** Deja en las posiciones 1 a 4 las imágenes dadas (una posición vacía queda sin imagen). */
    private static void guardarImagenes(Connection cn, int productoId, String nombre, List<String> imagenes) throws SQLException {
        try (PreparedStatement borrar = cn.prepareStatement("DELETE FROM producto_imagen WHERE producto_id = ? AND orden = ?");
             PreparedStatement poner = cn.prepareStatement(
                     "INSERT INTO producto_imagen (producto_id, url, texto_alternativo, orden) VALUES (?, ?, ?, ?)")) {
            for (int i = 0; i < VISTAS; i++) {
                borrar.setInt(1, productoId);
                borrar.setInt(2, i + 1);
                borrar.executeUpdate();
                String url = i < imagenes.size() ? imagenes.get(i) : "";
                if (url != null && !url.isEmpty()) {
                    poner.setInt(1, productoId);
                    poner.setString(2, url);
                    poner.setString(3, nombre + " - " + NOMBRE_VISTA[i]);
                    poner.setInt(4, i + 1);
                    poner.executeUpdate();
                }
            }
        }
    }

    private static String vacioANulo(String texto) {
        return texto == null || texto.isEmpty() ? null : texto;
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

    private static String codigoNuevo() {
        String letras = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
        StringBuilder sb = new StringBuilder("KRO-");
        for (int i = 0; i < 6; i++) {
            sb.append(letras.charAt(AZAR.nextInt(letras.length())));
        }
        return sb.toString();
    }
}
