package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.LineaPedidoAdmin;
import fvp.frutas_verduras.proyect.model.PedidoAdmin;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Pedidos para el panel de administración. */
public class PedidoAdminDAO extends BaseDAO {

    private static final int LIMITE = 500;

    /** Los pedidos más recientes, con sus líneas. */
    public List<PedidoAdmin> listar() throws SQLException {
        String pedidos = "SELECT pedido_id, to_char(creado_en AT TIME ZONE 'America/Tegucigalpa', 'YYYY-MM-DD HH24:MI') AS fecha, "
                + "COALESCE(cliente, '') AS cliente, canal, estado, articulos, descuento, total, "
                + "COALESCE(telefono_entrega, '') AS telefono, COALESCE(lugar_entrega, '') AS lugar "
                + "FROM vista_pedido ORDER BY pedido_id DESC LIMIT " + LIMITE;
        String lineas = "SELECT pedido_id, producto, presentacion, cantidad, precio_unitario, importe "
                + "FROM vista_detalle_pedido WHERE pedido_id IN "
                + "(SELECT pedido_id FROM vista_pedido ORDER BY pedido_id DESC LIMIT " + LIMITE + ") "
                + "ORDER BY pedido_id DESC, producto";
        try (Connection cn = abrir()) {
            Map<Integer, PedidoAdmin> porId = new LinkedHashMap<>();
            try (PreparedStatement ps = cn.prepareStatement(pedidos); ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    PedidoAdmin p = new PedidoAdmin(rs.getInt("pedido_id"), rs.getString("fecha"),
                            rs.getString("cliente"), rs.getString("canal"), rs.getString("estado"),
                            rs.getInt("articulos"), rs.getBigDecimal("descuento"), rs.getBigDecimal("total"),
                            rs.getString("telefono"), rs.getString("lugar"));
                    porId.put(p.id(), p);
                }
            }
            try (PreparedStatement ps = cn.prepareStatement(lineas); ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    PedidoAdmin p = porId.get(rs.getInt("pedido_id"));
                    if (p != null) {
                        p.lineas().add(new LineaPedidoAdmin(rs.getString("producto"), rs.getString("presentacion"),
                                rs.getInt("cantidad"), rs.getBigDecimal("precio_unitario"), rs.getBigDecimal("importe")));
                    }
                }
            }
            return new ArrayList<>(porId.values());
        }
    }

    /**
     * Pasa un pedido PENDIENTE a ENTREGADO o CANCELADO. Al entregarlo descuenta las
     * existencias (movimientos VENTA). Devuelve false si el pedido no existe o ya no está pendiente.
     */
    public boolean cambiarEstado(int pedidoId, String nuevoEstado) throws SQLException {
        String actualizar = "UPDATE pedido SET estado = ? WHERE id = ? AND estado = 'PENDIENTE'";
        String descontar = "INSERT INTO movimiento_inventario (producto_id, tipo, cantidad, pedido_id) "
                + "SELECT producto_id, 'VENTA', -cantidad, pedido_id FROM detalle_pedido WHERE pedido_id = ?";
        try (Connection cn = abrir()) {
            cn.setAutoCommit(false);
            try {
                try (PreparedStatement ps = cn.prepareStatement(actualizar)) {
                    ps.setString(1, nuevoEstado);
                    ps.setInt(2, pedidoId);
                    if (ps.executeUpdate() == 0) {
                        cn.rollback();
                        return false;
                    }
                }
                if ("ENTREGADO".equals(nuevoEstado)) {
                    try (PreparedStatement ps = cn.prepareStatement(descontar)) {
                        ps.setInt(1, pedidoId);
                        ps.executeUpdate();
                    }
                }
                cn.commit();
                return true;
            } catch (SQLException e) {
                cn.rollback();
                throw e;
            }
        }
    }
}
