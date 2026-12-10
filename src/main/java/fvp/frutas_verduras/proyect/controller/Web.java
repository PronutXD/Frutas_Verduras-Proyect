package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.model.Usuario;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

/** Utilidades compartidas. Si tus JSP están en otra carpeta, cambia VISTAS. */
final class Web {

    static final String VISTAS = "/views/public/";

    private Web() {
    }

    static Usuario usuario(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        return s == null ? null : (Usuario) s.getAttribute("usuario");
    }

    static String texto(HttpServletRequest req, String nombre) {
        String v = req.getParameter(nombre);
        return v == null ? "" : v.trim();
    }

    static Integer entero(HttpServletRequest req, String nombre) {
        try {
            return Integer.valueOf(texto(req, nombre));
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
