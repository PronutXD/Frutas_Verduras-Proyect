package fvp.frutas_verduras.proyect.model;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.Map;

/** Un producto con su desglose de inventario (por tipo de movimiento). */
public record ProductoAdmin(int id, String nombre, String categoria, String presentacion,
                            BigDecimal precio, BigDecimal costo, String estado, String imagenUrl,
                            int inicial, int entradas, int vendidas, int muestras,
                            int devoluciones, int ajustes) {

    public int existencia() {
        return inicial + entradas - vendidas - muestras + devoluciones + ajustes;
    }

    public Map<String, Object> mapa() {
        Map<String, Object> d = new LinkedHashMap<>();
        d.put("inicial", inicial);
        d.put("entradas", entradas);
        d.put("vendidas", vendidas);
        d.put("muestras", muestras);
        d.put("devoluciones", devoluciones);
        d.put("ajustes", ajustes);
        d.put("existencia", existencia());

        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", id);
        m.put("nombre", nombre);
        m.put("categoria", categoria);
        m.put("presentacion", presentacion);
        m.put("precio", precio);
        m.put("costo", costo);
        m.put("estado", estado);
        m.put("imagen_url", imagenUrl);
        m.put("existencia", existencia());
        m.put("desglose", d);
        return m;
    }
}
