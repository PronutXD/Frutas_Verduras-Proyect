<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- Se abre con /catalogo; si alguien entra directo al .jsp, se le manda alli --%>
<c:if test="${productos == null}"><c:redirect url="/catalogo"/></c:if>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Krocia | Frutas y Verduras Deshidratadas</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Fuente Google: Montserrat -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <!-- Tailwind CSS v4 por CDN -->
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>

    <!-- Configuración de tema en Tailwind CSS v4 -->
    <style type="text/tailwindcss">
        @theme {
            --color-cv-dark: #14471F;
            --color-cv-green: #4AA64A;
            --color-cv-orange: #F7A51D;
            --color-cv-cream: #FAFBF6;
            --font-sans: "Montserrat", ui-sans-serif, system-ui, sans-serif;
        }
    </style>

    <style>
        /* Ocultar scrollbar horizontal en filtros móviles manteniendo desplazamiento táctil */
        .no-scrollbar::-webkit-scrollbar {
            display: none;
        }
        .no-scrollbar {
            -ms-overflow-style: none;
            scrollbar-width: none;
        }
    </style>
    <%@ include file="/views/pwa.jsp" %>
</head>
<body class="bg-cv-cream text-cv-dark font-sans antialiased min-h-screen flex flex-col">

    <%@ include file="componets/navbars/navbar-catalogo.jsp" %>

    <main class="flex-1 max-w-6xl w-full mx-auto px-4 pt-5 pb-12">
        <%@ include file="componets/index/filtros.jsp" %>
        <%@ include file="componets/index/productor-cards.jsp" %>
    </main>

    <%@ include file="componets/chatbot-cliente.jsp" %>
</body>
</html>
