package fvp.frutas_verduras.proyect.model;

import java.math.BigDecimal;

public class ItemCarrito {
    private final Producto producto;
    private final int cantidad;

    public ItemCarrito(Producto producto, int cantidad) {
        this.producto = producto;
        this.cantidad = cantidad;
    }

    public Producto getProducto() { return producto; }
    public int getCantidad() { return cantidad; }
    public BigDecimal getImporte() { return producto.getPrecio().multiply(BigDecimal.valueOf(cantidad)); }
}
