package fvp.frutas_verduras.proyect.model;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public record Comprobante(
        int numero, int pedidoId, Instant emitidoEn, Instant pedidoEn, String estado,
        String cliente, String correo, String telefono, String lugar,
        BigDecimal subtotal, BigDecimal descuento, BigDecimal total,
        List<Linea> lineas) {

    public record Linea(String producto, String presentacion, int cantidad,
                        BigDecimal precio, BigDecimal importe) {
    }
}
