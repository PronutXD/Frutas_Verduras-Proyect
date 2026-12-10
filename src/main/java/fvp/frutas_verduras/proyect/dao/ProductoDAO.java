package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.Categoria;
import fvp.frutas_verduras.proyect.model.Imagen;
import fvp.frutas_verduras.proyect.model.Producto;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO extends BaseDAO {

    private static final String SELECT = "SELECT * FROM vista_producto_ficha WHERE estado <> 'OCULTO'";

    /** categoriaId y texto son opcionales (null). */
    public List<Producto> listar(Integer categoriaId, String texto) throws SQLException {
        StringBuilder sql = new StringBuilder(SELECT);
        List<Object> parametros = new ArrayList<>();
        if (categoriaId != null) {
            sql.append(" AND categoria_id = ?");
            parametros.add(categoriaId);
        }
        if (texto != null && !texto.isBlank()) {
            sql.append(" AND nombre ILIKE ?");
            parametros.add("%" + texto.trim() + "%");
        }
        sql.append(" ORDER BY nombre");
        return consultar(sql.toString(), parametros.toArray());
    }

    public Producto buscarPorId(int id) throws SQLException {
        List<Producto> r = consultar(SELECT + " AND producto_id = ?", id);
        return r.isEmpty() ? null : r.get(0);
    }

    public Producto buscarPorCodigo(String codigo) throws SQLException {
        List<Producto> r = consultar(SELECT + " AND codigo = ?", codigo);
        return r.isEmpty() ? null : r.get(0);
    }

    public List<Categoria> listarCategorias() throws SQLException {
        try (Connection cn = abrir();
             PreparedStatement ps = cn.prepareStatement("SELECT id, nombre FROM categoria ORDER BY id");
             ResultSet rs = ps.executeQuery()) {
            List<Categoria> lista = new ArrayList<>();
            while (rs.next()) {
                lista.add(new Categoria(rs.getInt("id"), rs.getString("nombre")));
            }
            return lista;
        }
    }

    public List<Imagen> listarImagenes(int productoId) throws SQLException {
        String sql = "SELECT url, texto_alternativo FROM producto_imagen WHERE producto_id = ? ORDER BY orden";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, productoId);
            try (ResultSet rs = ps.executeQuery()) {
                List<Imagen> lista = new ArrayList<>();
                while (rs.next()) {
                    Imagen i = new Imagen();
                    i.setUrl(rs.getString("url"));
                    i.setTextoAlternativo(rs.getString("texto_alternativo"));
                    lista.add(i);
                }
                return lista;
            }
        }
    }

    private List<Producto> consultar(String sql, Object... parametros) throws SQLException {
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql)) {
            for (int i = 0; i < parametros.length; i++) {
                ps.setObject(i + 1, parametros[i]);
            }
            try (ResultSet rs = ps.executeQuery()) {
                List<Producto> lista = new ArrayList<>();
                while (rs.next()) {
                    lista.add(mapear(rs));
                }
                return lista;
            }
        }
    }

    private Producto mapear(ResultSet rs) throws SQLException {
        Producto p = new Producto();
        p.setId(rs.getInt("producto_id"));
        p.setCategoriaId(rs.getInt("categoria_id"));
        p.setCategoria(rs.getString("categoria"));
        p.setCodigo(rs.getString("codigo"));
        p.setNombre(rs.getString("nombre"));
        p.setDescripcion(rs.getString("descripcion"));
        p.setDescripcionLarga(rs.getString("descripcion_larga"));
        p.setIngredientes(rs.getString("ingredientes"));
        p.setPresentacion(rs.getString("presentacion"));
        p.setPrecio(rs.getBigDecimal("precio"));
        p.setEstado(rs.getString("estado"));
        p.setImagenUrl(rs.getString("imagen_url"));
        p.setTextoAlternativo(rs.getString("texto_alternativo"));
        p.setSaborTextura(rs.getString("sabor_textura"));
        p.setUsos(rs.getString("usos"));
        p.setConservacion(rs.getString("conservacion"));
        p.setVidaUtil(rs.getString("vida_util"));
        p.setElaboracion(rs.getString("elaboracion"));
        p.setExistencia(rs.getInt("existencia"));
        return p;
    }
}
