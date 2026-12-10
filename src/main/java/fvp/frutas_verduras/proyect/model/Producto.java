package fvp.frutas_verduras.proyect.model;

import java.math.BigDecimal;

public class Producto {
    private int id;
    private int categoriaId;
    private String categoria;
    private String codigo;
    private String nombre;
    private String descripcion;
    private String descripcionLarga;
    private String ingredientes;
    private String presentacion;
    private BigDecimal precio;
    private String estado;
    private String imagenUrl;
    private String textoAlternativo;
    private String saborTextura;
    private String usos;
    private String conservacion;
    private String vidaUtil;
    private String elaboracion;
    private int existencia;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getCategoriaId() { return categoriaId; }
    public void setCategoriaId(int categoriaId) { this.categoriaId = categoriaId; }

    public String getCategoria() { return categoria; }
    public void setCategoria(String categoria) { this.categoria = categoria; }

    public String getCodigo() { return codigo; }
    public void setCodigo(String codigo) { this.codigo = codigo; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public String getDescripcionLarga() { return descripcionLarga; }
    public void setDescripcionLarga(String descripcionLarga) { this.descripcionLarga = descripcionLarga; }

    public String getIngredientes() { return ingredientes; }
    public void setIngredientes(String ingredientes) { this.ingredientes = ingredientes; }

    public String getPresentacion() { return presentacion; }
    public void setPresentacion(String presentacion) { this.presentacion = presentacion; }

    public BigDecimal getPrecio() { return precio; }
    public void setPrecio(BigDecimal precio) { this.precio = precio; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }

    public String getImagenUrl() { return imagenUrl; }
    public void setImagenUrl(String imagenUrl) { this.imagenUrl = imagenUrl; }

    public String getTextoAlternativo() { return textoAlternativo; }
    public void setTextoAlternativo(String textoAlternativo) { this.textoAlternativo = textoAlternativo; }

    public String getSaborTextura() { return saborTextura; }
    public void setSaborTextura(String saborTextura) { this.saborTextura = saborTextura; }

    public String getUsos() { return usos; }
    public void setUsos(String usos) { this.usos = usos; }

    public String getConservacion() { return conservacion; }
    public void setConservacion(String conservacion) { this.conservacion = conservacion; }

    public String getVidaUtil() { return vidaUtil; }
    public void setVidaUtil(String vidaUtil) { this.vidaUtil = vidaUtil; }

    public String getElaboracion() { return elaboracion; }
    public void setElaboracion(String elaboracion) { this.elaboracion = elaboracion; }

    public int getExistencia() { return existencia; }
    public void setExistencia(int existencia) { this.existencia = existencia; }
}
