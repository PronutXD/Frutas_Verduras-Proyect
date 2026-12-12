package fvp.frutas_verduras.proyect.model;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Un producto con su desglose de inventario (por tipo de movimiento).
 * ficha: descripcion_larga, sabor_textura, usos, conservacion, vida_util, elaboracion ("" si falta).
 * imagenes: las 4 vistas de la ficha (1 frontal, 2 trasera, 3 en perspectiva, 4 en uso); "" si falta alguna.
 */
public record ProductoAdmin(int id, String nombre, String categoria, String presentacion,
                            BigDecimal precio, BigDecimal costo, String estado,
                            String descripcion, String ingredientes, Map<String, String> ficha, List<String> imagenes,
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
        m.put("descripcion", descripcion);
        m.put("ingredientes", ingredientes);
        m.put("ficha", ficha);
        m.put("imagen_url", imagenes.get(0));   // la principal (frontal)
        m.put("imagenes", imagenes);
        m.put("existencia", existencia());
        m.put("desglose", d);
        return m;
    }
}
