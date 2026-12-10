package fvp.frutas_verduras.proyect.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class conexionDB {

    private static final String URL = getEnvOrDefault(
            "SUPABASE_DB_URL",
            "jdbc:postgresql://aws-2-us-east-1.pooler.supabase.com:5432/postgres?sslmode=require"
    );

    private static final String USER = getEnvOrDefault(
            "SUPABASE_DB_USER",
            "postgres.rxbmwghmarnsrlhvgfar"
    );

    private static final String PASSWORD = getEnvOrDefault(
            "SUPABASE_DB_PASSWORD",
            "@BASEDATOSFB342"
    );

    static {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("[ConexionBD] ERROR: No se encontró el driver JDBC de PostgreSQL (org.postgresql.Driver).");
            throw new IllegalStateException("No se encontró el driver JDBC de PostgreSQL.", e);
        }
    }

    private conexionDB() {
    }

    public static Connection getConnection() throws SQLException {
        try {
            Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("[ConexionBD] Conexión exitosa a Supabase (PostgreSQL).");
            return conn;
        } catch (SQLException e) {
            System.err.println("[ConexionBD] ERROR al conectar a Supabase: " + e.getMessage());
            throw e;
        }
    }

    // Método auxiliar opcional para probar la conexión rápido desde un main o un servlet
    public static boolean probarConexion() {
        try (Connection conn = getConnection()) {
            return conn != null && !conn.isClosed();
        } catch (SQLException e) {
            return false;
        }
    }

    private static String getEnvOrDefault(String key, String defaultValue) {
        String value = System.getenv(key);
        return (value != null && !value.isBlank()) ? value.trim() : defaultValue;
    }
    
}