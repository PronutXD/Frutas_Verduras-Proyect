<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:if test="${producto == null}"><c:redirect url="/catalogo"/></c:if>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${producto.nombre}"/> | Krocia</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <style type="text/tailwindcss">
        @theme {
            --color-cv-dark: #14471F;
            --color-cv-green: #4AA64A;
            --color-cv-orange: #F7A51D;
            --color-cv-cream: #FAFBF6;
            --font-sans: "Montserrat", ui-sans-serif, system-ui, sans-serif;
        }
    </style>
    <%@ include file="/views/pwa.jsp" %>
</head>
<body class="bg-cv-cream text-cv-dark font-sans antialiased min-h-screen">

    <%@ include file="componets/navbars/navbar-detalle.jsp" %>

    <main class="max-w-6xl mx-auto px-4 py-5 pb-28 md:pb-10">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 md:gap-10 items-start">
            <%@ include file="componets/detalle-producto/galeria-producto.jsp" %>

            <div class="min-w-0 space-y-5">
                <%@ include file="componets/detalle-producto/info-producto.jsp" %>
                <%@ include file="componets/detalle-producto/ficha-producto.jsp" %>
            </div>
        </div>

        <%@ include file="componets/detalle-producto/resenas.jsp" %>
    </main>
     <%@ include file="componets/chatbot-cliente.jsp" %>

</body>
</html>
