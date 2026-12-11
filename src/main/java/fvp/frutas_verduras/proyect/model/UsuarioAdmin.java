package fvp.frutas_verduras.proyect.model;

import java.util.LinkedHashMap;
import java.util.Map;

/** Datos de una cuenta de administrador (nunca incluye la contraseña). */
public record UsuarioAdmin(int id, String nombre, String correo, String telefono, boolean activo) {

    public Map<String, Object> mapa() {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", id);
        m.put("nombre", nombre);
        m.put("correo", correo);
        m.put("telefono", telefono);
        m.put("activo", activo);
        return m;
    }
}
