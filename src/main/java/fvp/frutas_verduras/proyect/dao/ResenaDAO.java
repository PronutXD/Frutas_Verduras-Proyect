package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.Resena;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ResenaDAO extends BaseDAO {

    /** Solo las reseñas visibles, de la más nueva a la más antigua. */
    public List<Resena> listarPorProducto(int productoId) throws SQLException {
        String sql = "SELECT v.resena_id, v.usuario_id, v.nombre_usuario, v.calificacion, v.comentario, v.creado_en "
                + "FROM vista_resena v JOIN resena r ON r.id = v.resena_id "
                + "WHERE v.producto_id = ? AND r.visible ORDER BY v.creado_en DESC";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, productoId);
            try (ResultSet rs = ps.executeQuery()) {
                List<Resena> lista = new ArrayList<>();
                while (rs.next()) {
                    Resena r = new Resena();
                    r.setId(rs.getInt("resena_id"));
                    r.setUsuarioId(rs.getInt("usuario_id"));
                    r.setNombreUsuario(rs.getString("nombre_usuario"));
                    r.setCalificacion(rs.getInt("calificacion"));
                    r.setComentario(rs.getString("comentario"));
                    r.setCreadoEn(rs.getTimestamp("creado_en"));
                    lista.add(r);
                }
                return lista;
            }
        }
    }

    /** Una reseña por cliente y producto: si ya existe se actualiza. */
    public void guardar(int productoId, int usuarioId, int calificacion, String comentario) throws SQLException {
        String actualizar = "UPDATE resena SET calificacion = ?, comentario = ? WHERE producto_id = ? AND usuario_id = ?";
        String insertar = "INSERT INTO resena (calificacion, comentario, producto_id, usuario_id, visible) "
                + "VALUES (?, ?, ?, ?, TRUE)";
        try (Connection cn = abrir()) {
            if (ejecutar(cn, actualizar, calificacion, comentario, productoId, usuarioId) == 0) {
                ejecutar(cn, insertar, calificacion, comentario, productoId, usuarioId);
            }
        }
    }

    private int ejecutar(Connection cn, String sql, int calificacion, String comentario,
                         int productoId, int usuarioId) throws SQLException {
        try (PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, calificacion);
            ps.setString(2, comentario);
            ps.setInt(3, productoId);
            ps.setInt(4, usuarioId);
            return ps.executeUpdate();
        }
    }
}
