<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- AUTH: página única de acceso. Dibuja el marco y muestra el formulario según ?modo=login (por defecto) o ?modo=registro. --%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.modo == 'registro' ? 'Crear cuenta' : 'Iniciar sesión'} | Krocia</title>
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
<div class="min-h-screen lg:grid lg:grid-cols-2">

    <%-- PANEL DE MARCA (solo computadora): alto fijo de pantalla; no cambia de tamaño aunque el formulario sea más largo --%>
    <aside class="hidden lg:flex lg:sticky lg:top-0 lg:h-screen lg:self-start overflow-hidden bg-cv-dark text-white p-12 flex-col justify-between">
        <div class="absolute -top-24 -right-24 w-80 h-80 rounded-full bg-cv-green/30"></div>
        <div class="absolute -bottom-32 -left-20 w-96 h-96 rounded-full bg-cv-orange/20"></div>
        <a href="${pageContext.request.contextPath}/catalogo" aria-label="Krocia, ir al catálogo" class="relative inline-block"><img src="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/01-logo-web/krocia-cabecera-oscuro-80px.png" alt="Krocia" width="250" height="80" class="h-14 w-auto"></a>
        <div class="relative space-y-8 max-w-md">
            <h2 class="text-4xl font-extrabold leading-tight">Frutas y verduras deshidratadas, hechas en Juticalpa.</h2>
            <ul class="space-y-4 text-sm">
                <li class="flex gap-3"><span class="w-7 h-7 shrink-0 rounded-full bg-cv-orange text-cv-dark font-extrabold flex items-center justify-center">1</span><span>Pide en pocos minutos desde tu teléfono o computadora.</span></li>
                <li class="flex gap-3"><span class="w-7 h-7 shrink-0 rounded-full bg-cv-orange text-cv-dark font-extrabold flex items-center justify-center">2</span><span>Pagas al recibir tu pedido, sin pagos en línea.</span></li>
                <li class="flex gap-3"><span class="w-7 h-7 shrink-0 rounded-full bg-cv-orange text-cv-dark font-extrabold flex items-center justify-center">3</span><span>Descarga el comprobante de tus pedidos cuando quieras.</span></li>
            </ul>
        </div>
        <p class="relative text-xs text-white/60">Proyecto Integrador &bull; UTH Juticalpa</p>
    </aside>

    <main class="flex flex-col min-h-screen">
        <header class="lg:hidden bg-cv-dark text-white px-4 py-5 text-center">
            <a href="${pageContext.request.contextPath}/catalogo" aria-label="Krocia, ir al catálogo" class="inline-block"><img src="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/01-logo-web/krocia-cabecera-oscuro-40px.png" srcset="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/01-logo-web/krocia-cabecera-oscuro-80px.png 2x" alt="Krocia" width="125" height="40" class="h-10 w-auto"></a>
        </header>
        <div class="hidden lg:flex justify-end px-12 pt-8">
            <a href="${pageContext.request.contextPath}/catalogo" class="text-sm font-semibold underline">&larr; Volver al catálogo</a>
        </div>

        <div class="flex-1 flex items-start lg:items-center justify-center px-4 py-6 lg:py-10">
            <div class="w-full max-w-md space-y-5">
                <nav class="grid grid-cols-2 p-1 rounded-xl bg-cv-dark/10 text-sm font-bold text-center" aria-label="Acceso">
                    <a href="${pageContext.request.contextPath}/views/public/auth.jsp?modo=login" class="min-h-11 flex items-center justify-center rounded-lg ${param.modo != 'registro' ? 'bg-white shadow-sm' : ''}">Iniciar sesión</a>
                    <a href="${pageContext.request.contextPath}/views/public/auth.jsp?modo=registro" class="min-h-11 flex items-center justify-center rounded-lg ${param.modo == 'registro' ? 'bg-white shadow-sm' : ''}">Crear cuenta</a>
                </nav>

                <%-- Mensaje del servidor: request.setAttribute("error", "...") --%>
                <div id="aviso" role="alert" class="${empty error ? 'hidden' : ''} rounded-xl bg-red-50 border border-red-200 text-red-800 text-sm px-4 py-3">${error}</div>

                <%-- FORMULARIO ACTIVO --%>
                <jsp:include page="${param.modo == 'registro' ? 'componets/auth/register.jsp' : 'componets/auth/login.jsp'}" />

                <p class="text-xs text-center text-cv-dark/60">Tus datos solo se usan para gestionar tus pedidos.</p>
            </div>
        </div>
    </main>
</div>

<script>
    const aviso = document.getElementById('aviso');
    document.querySelectorAll('[data-ver]').forEach(function (b) {
        b.addEventListener('click', function () {
            const i = document.getElementById(b.dataset.ver);
            const ocultar = i.type === 'text';
            i.type = ocultar ? 'password' : 'text';
            b.textContent = ocultar ? 'Mostrar' : 'Ocultar';
        });
    });
</script>
    <%@ include file="componets/chatbot-cliente.jsp" %>
</body>
</html>
