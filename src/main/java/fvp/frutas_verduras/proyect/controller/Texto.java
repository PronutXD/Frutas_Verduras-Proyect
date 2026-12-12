package fvp.frutas_verduras.proyect.controller;

import java.text.Normalizer;
import java.util.LinkedHashSet;
import java.util.Set;

/** Utilidades para entender el texto escrito en los chatbots (sin acentos, minúsculas, raíces de palabras). */
final class Texto {

    private static final Set<String> VACIAS = Set.of("que", "como", "cual", "cuales", "cuando", "donde", "quien",
            "para", "por", "con", "sin", "una", "uno", "unos", "unas", "los", "las", "del", "les", "mis", "sus",
            "hay", "son", "esta", "este", "esto", "eso", "pueden", "puedo", "quiero", "tengo", "tiene", "tienen",
            "hacer", "hago", "hola", "favor", "gracias", "buenas", "buenos", "dias", "tardes", "noches", "mas", "muy");

    /** Sinónimos comunes -> palabra con la que suelen estar escritas las preguntas. */
    private static final java.util.Map<String, String> SINONIMOS = java.util.Map.of(
            "pido", "pedido", "pide", "pedido", "ordenar", "pedido", "comprar", "pedido", "compro", "pedido",
            "envio", "entrega", "envios", "entrega", "enviar", "entrega", "domicilio", "entrega");

    private Texto() {
    }

    /** Minúsculas, sin acentos ni signos. */
    static String normalizar(String t) {
        String s = Normalizer.normalize(t == null ? "" : t, Normalizer.Form.NFD).replaceAll("\\p{M}", "");
        return s.toLowerCase().replaceAll("[^a-z0-9ñ ]", " ").replaceAll("\\s+", " ").trim();
    }

    /** Raíces de las palabras con significado (se corta a 4 letras para ignorar plurales y conjugaciones). */
    static Set<String> raices(String t) {
        Set<String> r = new LinkedHashSet<>();
        for (String p : normalizar(t).split(" ")) {
            p = SINONIMOS.getOrDefault(p, p);
            if (p.length() >= 3 && !VACIAS.contains(p)) {
                r.add(p.length() > 4 ? p.substring(0, 4) : p);
            }
        }
        return r;
    }
}
