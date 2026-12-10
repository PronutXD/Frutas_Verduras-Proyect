package fvp.frutas_verduras.proyect.dao;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

/** Abre la conexión y apunta al esquema "crispa", donde están las tablas. */
abstract class BaseDAO {

    protected Connection abrir() throws SQLException {
        Connection cn = conexionDB.getConnection();
        try (Statement st = cn.createStatement()) {
            st.execute("SET search_path TO crispa, public, extensions");
        } catch (SQLException e) {
            cn.close();
            throw e;
        }
        return cn;
    }
}
