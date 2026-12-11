package fvp.frutas_verduras.proyect.model;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.Map;

/** Una línea del detalle de un pedido, tal como la muestra el panel de administración. */
public record LineaPedidoAdmin(String producto, String presentacion, int cantidad,
                               BigDecimal precioUnitario, BigDecimal importe) {

    public Map<String, Object> mapa() {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("producto", producto);
        m.put("presentacion", presentacion);
        m.put("cantidad", cantidad);
        m.put("precio_unitario", precioUnitario);
        m.put("importe", importe);
        m.put("descuento", 0);   // el descuento se guarda por pedido, no por línea
        return m;
    }
}
