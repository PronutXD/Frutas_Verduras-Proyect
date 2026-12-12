package fvp.frutas_verduras.proyect.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/** Preguntas frecuentes que contesta el chatbot del cliente (tabla pregunta_frecuente). */
public class PreguntaDAO extends BaseDAO {

    /** Una pregunta con su respuesta. */
    public record Pregunta(int id, String pregunta, String respuesta) {
    }

    public List<Pregunta> listarActivas() throws SQLException {
        String sql = "SELECT id, pregunta, respuesta FROM pregunta_frecuente WHERE activa ORDER BY id";
        try (Connection cn = abrir(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            List<Pregunta> lista = new ArrayList<>();
            while (rs.next()) {
                lista.add(new Pregunta(rs.getInt("id"), rs.getString("pregunta"), rs.getString("respuesta")));
            }
            return lista;
        }
    }
}
