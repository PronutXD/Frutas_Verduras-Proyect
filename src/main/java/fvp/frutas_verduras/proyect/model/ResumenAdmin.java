package fvp.frutas_verduras.proyect.model;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.Map;

/** Cifras del dashboard. Solo cuentan los pedidos ENTREGADOS (ya cobrados). */
public record ResumenAdmin(BigDecimal ingresoNeto, BigDecimal costoVendido, BigDecimal gastos) {

    public BigDecimal margenBruto() {
        return ingresoNeto.subtract(costoVendido);
    }

    public BigDecimal resultado() {
        return margenBruto().subtract(gastos);
    }

    public Map<String, Object> mapa() {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("ingreso_neto", ingresoNeto);
        m.put("costo_vendido", costoVendido);
        m.put("margen_bruto", margenBruto());
        m.put("gastos", gastos);
        m.put("resultado", resultado());
        return m;
    }
}
