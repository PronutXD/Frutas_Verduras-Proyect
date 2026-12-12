package fvp.frutas_verduras.proyect.model;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Un pedido con su cliente, totales y líneas (vista_pedido + vista_detalle_pedido). */
public record PedidoAdmin(int id, String creadoEn, String cliente, String canal, String estado,
                          int articulos, BigDecimal descuento, BigDecimal total,
                          String telefono, String lugarEntrega, List<LineaPedidoAdmin> lineas) {

    public PedidoAdmin(int id, String creadoEn, String cliente, String canal, String estado,
                       int articulos, BigDecimal descuento, BigDecimal total,
                       String telefono, String lugarEntrega) {
        this(id, creadoEn, cliente, canal, estado, articulos, descuento, total, telefono, lugarEntrega,
                new ArrayList<>());
    }

    public Map<String, Object> mapa() {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("pedido_id", id);
        m.put("creado_en", creadoEn);
        m.put("cliente", cliente);
        m.put("canal", canal);
        m.put("estado", estado);
        m.put("articulos", articulos);
        m.put("descuento", descuento);
        m.put("total", total);
        m.put("telefono", telefono);
        m.put("lugar_entrega", lugarEntrega);
        List<Object> items = new ArrayList<>();
        for (LineaPedidoAdmin l : lineas) {
            items.add(l.mapa());
        }
        m.put("detalle_items", items);
        return m;
    }
}
