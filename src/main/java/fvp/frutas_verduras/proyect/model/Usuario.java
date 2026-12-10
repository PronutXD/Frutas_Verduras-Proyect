package fvp.frutas_verduras.proyect.model;

import java.io.Serializable;

public class Usuario implements Serializable {
    private final int id;
    private final String nombre;
    private final String rol;

    public Usuario(int id, String nombre, String rol) {
        this.id = id;
        this.nombre = nombre;
        this.rol = rol;
    }

    public int getId() { return id; }
    public String getNombre() { return nombre; }
    public String getRol() { return rol; }
}
