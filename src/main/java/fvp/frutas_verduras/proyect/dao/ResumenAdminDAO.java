package fvp.frutas_verduras.proyect.dao;

import fvp.frutas_verduras.proyect.model.ResumenAdmin;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/** Cifras del dashboard. */
public class ResumenAdminDAO extends BaseDAO {

    public ResumenAdmin obtener() throws SQLException {
        String ventas = "SELECT COALESCE(SUM(total), 0), COALESCE(SUM(costo), 0) FROM vista_pedido WHERE estado = 'ENTREGADO'";
        String gastos = "SELECT COALESCE(SUM(monto), 0) FROM gasto";
        try (Connection cn = abrir()) {
            BigDecimal ingreso;
            BigDecimal costo;
            try (PreparedStatement ps = cn.prepareStatement(ventas); ResultSet rs = ps.executeQuery()) {
                rs.next();
                ingreso = rs.getBigDecimal(1);
                costo = rs.getBigDecimal(2);
            }
            try (PreparedStatement ps = cn.prepareStatement(gastos); ResultSet rs = ps.executeQuery()) {
                rs.next();
                return new ResumenAdmin(ingreso, costo, rs.getBigDecimal(1));
            }
        }
    }
}
