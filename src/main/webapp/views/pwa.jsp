<%-- PWA: manifest, color del navegador, íconos y registro del service worker.
     Se incluye dentro del <head> de CADA página (también admin.jsp), con una sola línea:
         <%@ include file="/views/pwa.jsp" %>
     La ruta empieza con "/" (raíz de la aplicación), así que funciona igual desde views/public y desde views/privete. --%>
<link rel="manifest" href="${pageContext.request.contextPath}/manifest.json">
<meta name="theme-color" content="#14471F">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="Krocia">
<meta name="apple-mobile-web-app-status-bar-style" content="default">

<link rel="icon" href="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/05-iconos-sistema/favicon.ico" sizes="any">
<link rel="icon" type="image/png" sizes="32x32" href="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/05-iconos-sistema/favicon-32.png">
<link rel="icon" type="image/png" sizes="16x16" href="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/05-iconos-sistema/favicon-16.png">
<link rel="apple-touch-icon" href="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/05-iconos-sistema/apple-touch-icon.png">

<script>
    // sw.js está en la raíz de la app, por eso controla todas las páginas. updateViaCache:'none' hace que el
    // navegador siempre pregunte al servidor si hay una versión nueva del service worker.
    if ('serviceWorker' in navigator) {
        window.addEventListener('load', function () {
            navigator.serviceWorker.register('${pageContext.request.contextPath}/sw.js', { updateViaCache: 'none' })
                .catch(function (error) { console.warn('Service worker no registrado:', error); });
        });
    }
</script>
