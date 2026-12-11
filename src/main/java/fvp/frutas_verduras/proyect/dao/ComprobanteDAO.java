package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.Comprobante;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ComprobanteDAO extends BaseDAO {

    /**
     * Emite el comprobante la primera vez y luego devuelve siempre el mismo.
     * Devuelve null si el pedido no existe, está cancelado o es de otra persona.
     */
    public Comprobante obtener(int pedidoId, int usuarioId, boolean esAdmin) throws SQLException {
        String emitir = "INSERT INTO comprobante (pedido_id, nombre_cliente, subtotal, descuento) "
                + "SELECT pedido_id, COALESCE(cliente, 'Cliente'), subtotal, descuento FROM vista_pedido "
                + "WHERE pedido_id = ? AND (usuario_id = ? OR ?) AND estado <> 'CANCELADO' "
                + "ON CONFLICT (pedido_id) DO NOTHING";
        String consultar = "SELECT c.id, c.emitido_en, c.nombre_cliente, c.subtotal, c.descuento, c.total, "
                + "v.creado_en, v.estado, v.correo, v.telefono_entrega, v.lugar_entrega "
                + "FROM comprobante c JOIN vista_pedido v ON v.pedido_id = c.pedido_id "
                + "WHERE c.pedido_id = ? AND (v.usuario_id = ? OR ?) AND v.estado <> 'CANCELADO'";

        try (Connection cn = abrir()) {
            try (PreparedStatement ps = cn.prepareStatement(emitir)) {
                ps.setInt(1, pedidoId);
                ps.setInt(2, usuarioId);
                ps.setBoolean(3, esAdmin);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = cn.prepareStatement(consultar)) {
                ps.setInt(1, pedidoId);
                ps.setInt(2, usuarioId);
                ps.setBoolean(3, esAdmin);
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        return null;
                    }
                    return new Comprobante(
                            rs.getInt("id"), pedidoId,
                            rs.getTimestamp("emitido_en").toInstant(),
                            rs.getTimestamp("creado_en").toInstant(),
                            rs.getString("estado"), rs.getString("nombre_cliente"),
                            rs.getString("correo"), rs.getString("telefono_entrega"),
                            rs.getString("lugar_entrega"), rs.getBigDecimal("subtotal"),
                            rs.getBigDecimal("descuento"), rs.getBigDecimal("total"),
                            lineas(cn, pedidoId));
                }
            }
        }
    }

    private List<Comprobante.Linea> lineas(Connection cn, int pedidoId) throws SQLException {
        String sql = "SELECT producto, presentacion, cantidad, precio_unitario, importe "
                + "FROM vista_detalle_pedido WHERE pedido_id = ? ORDER BY producto";
        try (PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, pedidoId);
            try (ResultSet rs = ps.executeQuery()) {
                List<Comprobante.Linea> lista = new ArrayList<>();
                while (rs.next()) {
                    lista.add(new Comprobante.Linea(rs.getString("producto"), rs.getString("presentacion"),
                            rs.getInt("cantidad"), rs.getBigDecimal("precio_unitario"),
                            rs.getBigDecimal("importe")));
                }
                return lista;
            }
        }
    }
}
