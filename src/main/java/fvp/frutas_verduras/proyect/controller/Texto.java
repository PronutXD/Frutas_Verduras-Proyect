package fvp.frutas_verduras.proyect.controller;

import java.text.Normalizer;

/** Utilidades para entender el texto escrito en el chatbot de administración. */
final class Texto {

    private Texto() {
    }

    /** Minúsculas, sin acentos ni signos. */
    static String normalizar(String t) {
        String s = Normalizer.normalize(t == null ? "" : t, Normalizer.Form.NFD).replaceAll("\\p{M}", "");
        return s.toLowerCase().replaceAll("[^a-z0-9ñ ]", " ").replaceAll("\\s+", " ").trim();
    }
}
