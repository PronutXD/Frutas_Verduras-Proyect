package fvp.frutas_verduras.proyect.controller;

import fvp.frutas_verduras.proyect.model.Comprobante;
import java.awt.Color;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.nio.charset.Charset;
import java.time.Instant;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import javax.imageio.ImageIO;

/** Dibuja el comprobante en PDF (tamaño carta) sin librerías externas. */
final class ComprobantePdf {

    private static final Charset ANSI = Charset.forName("windows-1252");
    private static final DateTimeFormatter FECHA = DateTimeFormatter
            .ofPattern("dd/MM/yyyy HH:mm").withZone(ZoneId.of("America/Tegucigalpa"));
    private static final String VERDE_OSCURO = "0.078 0.278 0.122";
    private static final String VERDE = "0.290 0.651 0.290";
    private static final String NARANJA = "0.969 0.647 0.114";
    private static final String GRIS = "0.4 0.4 0.4";
    private static final String NEGRO = "0.1 0.1 0.1";

    private final List<StringBuilder> paginas = new ArrayList<>();
    private StringBuilder pagina;
    private int y;

    private ComprobantePdf() {
    }

    /** logo y mascota pueden ser null: en ese caso no se dibujan. */
    static byte[] generar(Comprobante c, InputStream logo, InputStream mascota) throws IOException {
        BufferedImage imagenLogo = logo == null ? null : ImageIO.read(logo);
        BufferedImage imagenMascota = mascota == null ? null : ImageIO.read(mascota);
        ComprobantePdf pdf = new ComprobantePdf();
        pdf.dibujar(c, imagenLogo, imagenMascota);
        return pdf.armar(imagenLogo, imagenMascota);
    }

    /** Mascota pequeña a la izquierda, más abajo y alineada con el bloque de totales. */
    private void dibujarMascota(BufferedImage mascota, int yReferenciaTotales, int yPie) {
        double escala = Math.min(68.0 / mascota.getWidth(), 68.0 / mascota.getHeight());
        int ancho = (int) (mascota.getWidth() * escala);
        int alto = (int) (mascota.getHeight() * escala);

        int xMascota = 50;
        int yMascota = yReferenciaTotales - alto - 6;
        int limiteInferior = yPie + 26;
        if (yMascota < limiteInferior) {
            yMascota = limiteInferior;
        }

        pagina.append("q ").append(ancho).append(" 0 0 ").append(alto).append(' ')
              .append(xMascota).append(' ').append(yMascota).append(" cm /Mascota Do Q\n");
    }

    private void dibujar(Comprobante c, BufferedImage logo, BufferedImage mascota) {
        nuevaPagina();

        // Encabezado
        int x = 50;
        if (logo != null) {
            double escala = Math.min(220.0 / logo.getWidth(), 60.0 / logo.getHeight());
            pagina.append("q ").append((int) (logo.getWidth() * escala)).append(" 0 0 ")
                  .append((int) (logo.getHeight() * escala)).append(" 50 ")
                  .append(762 - (int) (logo.getHeight() * escala)).append(" cm /Logo Do Q\n");
            x = 132;
        }

        derecha(562, 740, 14, true, VERDE_OSCURO, "COMPROBANTE DE PEDIDO");
        derecha(562, 722, 12, true, NEGRO, String.format("No. %06d", c.numero()));
        derecha(562, 706, 10, false, GRIS, "Emitido: " + fecha(c.emitidoEn()));
        rectangulo(50, 678, 512, 3, VERDE);

        // Datos del cliente y del pedido
        texto(50, 656, 11, true, VERDE_OSCURO, "CLIENTE");
        texto(330, 656, 11, true, VERDE_OSCURO, "PEDIDO");
        int izq = 640;
        for (String linea : partir(c.cliente(), 45)) {
            texto(50, izq, 10, true, NEGRO, linea);
            izq -= 14;
        }
        for (String dato : new String[]{"Correo: " + nulo(c.correo()), "Teléfono: " + nulo(c.telefono()),
            "Entrega: " + nulo(c.lugar())}) {
            for (String linea : partir(dato, 48)) {
                texto(50, izq, 10, false, NEGRO, linea);
                izq -= 14;
            }
        }
        texto(330, 640, 10, false, NEGRO, "Número de pedido: " + c.pedidoId());
        texto(330, 626, 10, false, NEGRO, "Fecha del pedido: " + fecha(c.pedidoEn()));
        texto(330, 612, 10, false, NEGRO, "Estado: " + c.estado());
        texto(330, 598, 10, false, NEGRO, "Forma de pago: Contra entrega");

        // Detalle
        y = Math.min(izq, 584) - 14;
        cabeceraTabla();
        for (Comprobante.Linea l : c.lineas()) {
            List<String> nombre = partir(l.producto(), 40);
            if (y - 14 * nombre.size() - 14 < 90) {
                nuevaPagina();
                y = 740;
                cabeceraTabla();
            }
            texto(58, y, 10, false, NEGRO, String.valueOf(l.cantidad()));
            derecha(458, y, 10, false, NEGRO, lempiras(l.precio()));
            derecha(554, y, 10, false, NEGRO, lempiras(l.importe()));
            for (String parte : nombre) {
                texto(100, y, 10, true, NEGRO, parte);
                y -= 13;
            }
            texto(100, y, 9, false, GRIS, l.presentacion());
            y -= 9;
            rectangulo(50, y, 512, 1, "0.87 0.87 0.87");
            y -= 17;
        }

        // Totales
        if (y < 190) {
            nuevaPagina();
            y = 740;
        }
        int yInicioTotales = y;
        derecha(458, y, 10, false, NEGRO, "Subtotal");
        derecha(554, y, 10, false, NEGRO, lempiras(c.subtotal()));
        y -= 16;
        derecha(458, y, 10, false, NEGRO, "Descuento");
        derecha(554, y, 10, false, NEGRO, lempiras(c.descuento()));
        y -= 28;
        rectangulo(330, y - 8, 232, 26, NARANJA);
        texto(342, y, 13, true, VERDE_OSCURO, "TOTAL A PAGAR");
        derecha(554, y, 13, true, VERDE_OSCURO, lempiras(c.total()));

        int yPie = y - 58;
        if (mascota != null) {
            dibujarMascota(mascota, yInicioTotales, yPie);
        }

        y = yPie;
        texto(50, y, 11, true, VERDE_OSCURO, "¡Gracias por tu compra!");
        texto(50, y - 16, 9, false, GRIS, "Pagas al recibir tu pedido. Te contactaremos para coordinar la entrega.");
        texto(50, y - 29, 9, false, GRIS, "Este comprobante no es una factura fiscal.");
    }

    private void cabeceraTabla() {
        rectangulo(50, y - 7, 512, 22, VERDE_OSCURO);
        texto(58, y, 10, true, "1 1 1", "Cant.");
        texto(100, y, 10, true, "1 1 1", "Producto");
        derecha(458, y, 10, true, "1 1 1", "Precio");
        derecha(554, y, 10, true, "1 1 1", "Importe");
        y -= 26;
    }

    private void nuevaPagina() {
        pagina = new StringBuilder();
        paginas.add(pagina);
    }

    private void rectangulo(int x, int yy, int ancho, int alto, String color) {
        pagina.append(color).append(" rg ").append(x).append(' ').append(yy).append(' ')
              .append(ancho).append(' ').append(alto).append(" re f\n");
    }

    private void texto(int x, int yy, int tam, boolean negrita, String color, String s) {
        pagina.append("BT /").append(negrita ? "F2" : "F1").append(' ').append(tam).append(" Tf ")
              .append(color).append(" rg ").append(x).append(' ').append(yy).append(" Td (")
              .append(s.replace("\\", "\\\\").replace("(", "\\(").replace(")", "\\)").replaceAll("[\\r\\n\\t]", " "))
              .append(") Tj ET\n");
    }

    /** Texto alineado a la derecha, con el ancho aproximado de Helvetica. */
    private void derecha(int xFin, int yy, int tam, boolean negrita, String color, String s) {
        double ancho = 0;
        for (char ch : s.toCharArray()) {
            if (Character.isDigit(ch)) ancho += 0.556;
            else if (" .,:/ilI".indexOf(ch) >= 0) ancho += 0.278;
            else if (Character.isUpperCase(ch)) ancho += negrita ? 0.71 : 0.67;
            else ancho += negrita ? 0.58 : 0.53;
        }
        texto((int) Math.round(xFin - ancho * tam), yy, tam, negrita, color, s);
    }

    private static List<String> partir(String s, int max) {
        List<String> lineas = new ArrayList<>();
        String resto = nulo(s).trim();
        while (resto.length() > max) {
            int corte = resto.lastIndexOf(' ', max);
            if (corte <= 0) corte = max;
            lineas.add(resto.substring(0, corte));
            resto = resto.substring(corte).trim();
        }
        lineas.add(resto);
        return lineas;
    }

    private static String nulo(String s) {
        return s == null || s.isBlank() ? "-" : s;
    }

    private static String fecha(Instant i) {
        return FECHA.format(i);
    }

    private static String lempiras(BigDecimal n) {
        return "L " + n.setScale(2, java.math.RoundingMode.HALF_UP).toPlainString();
    }

    // ---------- estructura del archivo PDF ----------

    private byte[] armar(BufferedImage logo, BufferedImage mascota) throws IOException {
        // Las imágenes ocupan los objetos 5 en adelante; después van las páginas
        List<byte[]> imagenes = new ArrayList<>();
        StringBuilder nombres = new StringBuilder();
        if (logo != null) {
            nombres.append("/Logo ").append(5 + imagenes.size()).append(" 0 R ");
            imagenes.add(imagen(logo));
        }
        if (mascota != null) {
            nombres.append("/Mascota ").append(5 + imagenes.size()).append(" 0 R ");
            imagenes.add(imagen(mascota));
        }

        List<byte[]> objetos = new ArrayList<>();
        int primeraPagina = 5 + imagenes.size();
        StringBuilder hijos = new StringBuilder();
        for (int i = 0; i < paginas.size(); i++) {
            hijos.append(primeraPagina + i * 2).append(" 0 R ");
        }

        objetos.add(bytes("<< /Type /Catalog /Pages 2 0 R >>"));
        objetos.add(bytes("<< /Type /Pages /Kids [" + hijos + "] /Count " + paginas.size() + " >>"));
        objetos.add(bytes("<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>"));
        objetos.add(bytes("<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>"));
        objetos.addAll(imagenes);
        String recursos = "<< /Font << /F1 3 0 R /F2 4 0 R >> /XObject << " + nombres + ">> >>";
        for (int i = 0; i < paginas.size(); i++) {
            objetos.add(bytes("<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Resources " + recursos
                    + " /Contents " + (primeraPagina + i * 2 + 1) + " 0 R >>"));
            objetos.add(flujo("", paginas.get(i).toString().getBytes(ANSI)));
        }

        ByteArrayOutputStream out = new ByteArrayOutputStream();
        out.write(bytes("%PDF-1.4\n"));
        List<Integer> posiciones = new ArrayList<>();
        for (int i = 0; i < objetos.size(); i++) {
            posiciones.add(out.size());
            out.write(bytes((i + 1) + " 0 obj\n"));
            out.write(objetos.get(i));
            out.write(bytes("\nendobj\n"));
        }
        int tabla = out.size();
        out.write(bytes("xref\n0 " + (objetos.size() + 1) + "\n0000000000 65535 f \n"));
        for (int p : posiciones) {
            out.write(bytes(String.format("%010d 00000 n \n", p)));
        }
        out.write(bytes("trailer\n<< /Size " + (objetos.size() + 1) + " /Root 1 0 R >>\nstartxref\n"
                + tabla + "\n%%EOF"));
        return out.toByteArray();
    }

    /** Pasa la imagen a JPEG sobre fondo blanco (sirve aunque el original sea PNG). */
    private static byte[] imagen(BufferedImage original) throws IOException {
        BufferedImage rgb = new BufferedImage(original.getWidth(), original.getHeight(), BufferedImage.TYPE_INT_RGB);
        Graphics2D g = rgb.createGraphics();
        g.drawImage(original, 0, 0, Color.WHITE, null);
        g.dispose();
        ByteArrayOutputStream jpg = new ByteArrayOutputStream();
        ImageIO.write(rgb, "jpg", jpg);
        return flujo("/Type /XObject /Subtype /Image /Width " + rgb.getWidth() + " /Height " + rgb.getHeight()
                + " /ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /DCTDecode", jpg.toByteArray());
    }

    private static byte[] flujo(String diccionario, byte[] datos) throws IOException {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        o.write(bytes("<< " + diccionario + " /Length " + datos.length + " >>\nstream\n"));
        o.write(datos);
        o.write(bytes("\nendstream"));
        return o.toByteArray();
    }

    private static byte[] bytes(String s) {
        return s.getBytes(ANSI);
    }
}