<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- NAVBAR DEL CARRITO (flecha de regreso al catálogo y perfil). --%>
<header class="sticky top-0 z-40 bg-cv-cream/95 backdrop-blur-md border-b border-cv-dark/10">
    <div class="max-w-6xl mx-auto px-3 py-2.5 flex items-center justify-between gap-2">
        <a href="${pageContext.request.contextPath}/catalogo" aria-label="Volver al catálogo" class="flex items-center gap-2 min-h-11">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="m15 18-6-6 6-6"/></svg>
            <img src="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/01-logo-web/krocia-cabecera-40px.png" srcset="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/01-logo-web/krocia-cabecera-80px.png 2x" alt="Krocia" width="125" height="40" class="h-7 sm:h-9 w-auto">
        </a>
        <div class="flex items-center gap-1">
            <%@ include file="perfil.jsp" %>
        </div>
    </div>
</header>
