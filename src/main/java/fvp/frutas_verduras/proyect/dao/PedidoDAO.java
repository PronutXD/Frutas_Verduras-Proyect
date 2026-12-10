package fvp.frutas_verduras.proyect.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Map;

public class PedidoDAO extends BaseDAO {

    /**
     * Guarda el pedido y su detalle en una sola transacción. El precio y el costo
     * se toman de la base, nunca del navegador.
     *
     * @param carrito productoId -> cantidad
     * @return id del pedido
     */
    public int crear(int usuarioId, String lugar, String telefono, Map<Integer, Integer> carrito) throws SQLException {
        String pedido = "INSERT INTO pedido (usuario_id, lugar_entrega, telefono_entrega) VALUES (?, ?, ?) RETURNING id";
        String detalle = "INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, costo_unitario) "
                + "SELECT ?, id, ?, precio, costo_unitario FROM producto WHERE id = ? AND estado = 'DISPONIBLE'";
        try (Connection cn = abrir()) {
            cn.setAutoCommit(false);
            try {
                int pedidoId;
                try (PreparedStatement ps = cn.prepareStatement(pedido)) {
                    ps.setInt(1, usuarioId);
                    ps.setString(2, lugar);
                    ps.setString(3, telefono);
                    try (ResultSet rs = ps.executeQuery()) {
                        rs.next();
                        pedidoId = rs.getInt(1);
                    }
                }
                try (PreparedStatement ps = cn.prepareStatement(detalle)) {
                    for (Map.Entry<Integer, Integer> linea : carrito.entrySet()) {
                        ps.setInt(1, pedidoId);
                        ps.setInt(2, linea.getValue());
                        ps.setInt(3, linea.getKey());
                        if (ps.executeUpdate() == 0) {
                            throw new ProductoNoDisponibleException();
                        }
                    }
                }
                cn.commit();
                return pedidoId;
            } catch (SQLException e) {
                cn.rollback();
                throw e;
            }
        }
    }

    public static class ProductoNoDisponibleException extends SQLException {
        ProductoNoDisponibleException() {
            super("Un producto del carrito ya no está disponible");
        }
    }
}
