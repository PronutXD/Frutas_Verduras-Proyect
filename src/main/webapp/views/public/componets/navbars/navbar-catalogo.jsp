<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="enCarrito" value="0"/>
<c:forEach var="linea" items="${sessionScope.carrito}"><c:set var="enCarrito" value="${enCarrito + linea.value}"/></c:forEach>
<%-- NAVBAR DEL CATÁLOGO (logo, buscador, carrito y perfil). Su script avisa a las tarjetas con "krocia:busqueda". Reutilizable en otras páginas. --%>
<header class="sticky top-0 z-40 bg-cv-cream/95 backdrop-blur-md border-b border-cv-dark/10">
    <div class="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between gap-3">

        <!-- Marca / Logo -->
        <a href="${pageContext.request.contextPath}/catalogo" aria-label="Krocia, ir al catálogo" class="flex items-center shrink-0">
            <img src="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/01-logo-web/krocia-cabecera-40px.png" srcset="${pageContext.request.contextPath}/views/assets/img/Krocia-marca/01-logo-web/krocia-cabecera-80px.png 2x" alt="Krocia" width="125" height="40" class="h-8 sm:h-10 w-auto">
        </a>

        <!-- Barra de búsqueda (Visible en escritorio y desplegable en móvil) -->
        <div class="hidden md:flex flex-1 max-w-md mx-4">
            <div class="relative w-full">
                <input 
                    type="search" 
                    id="searchDesktop"
                    placeholder="Buscar snacks deshidratados..." 
                    class="w-full pl-10 pr-4 py-2 text-sm bg-white border border-cv-dark/15 rounded-full text-cv-dark placeholder:text-cv-dark/45 focus:outline-none focus:border-cv-green focus:ring-2 focus:ring-cv-green/20 transition"
                >
                <svg class="w-4 h-4 text-cv-dark/50 absolute left-3.5 top-1/2 -translate-y-1/2" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                    <circle cx="11" cy="11" r="8"></circle>
                    <path stroke-linecap="round" d="m21 21-4.3-4.3"></path>
                </svg>
            </div>
        </div>

        <!-- Acciones: Búsqueda móvil, Carrito y Perfil -->
        <div class="flex items-center gap-1.5 sm:gap-2">
            <!-- Botón Búsqueda (solo móvil) -->
            <button 
                type="button" 
                id="btnToggleSearch"
                aria-label="Buscar productos"
                class="md:hidden p-2.5 rounded-full text-cv-dark hover:bg-cv-dark/5 active:bg-cv-dark/10 transition cursor-pointer">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <circle cx="11" cy="11" r="8"></circle>
                    <path stroke-linecap="round" d="m21 21-4.3-4.3"></path>
                </svg>
            </button>

            <!-- Botón Carrito -->
            <a href="${pageContext.request.contextPath}/carrito" 
                 
                aria-label="Ver carrito"
                class="relative p-2.5 rounded-full text-cv-dark hover:bg-cv-dark/5 active:bg-cv-dark/10 transition">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M2.25 3h1.386c.51 0 .955.343 1.087.835l.383 1.437M7.5 14.25a3 3 0 0 0-3 3h15.75m-12.75-3h11.218c1.121-2.3 2.1-4.684 2.924-7.138a60.114 60.114 0 0 0-16.536-1.84M7.5 14.25 5.106 5.272M6 20.25a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Zm12.75 0a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Z"/>
                </svg>
                <span id="cartBadge" class="absolute top-1 right-1 min-w-[18px] h-[18px] px-1 rounded-full bg-cv-orange text-cv-dark text-[11px] font-bold flex items-center justify-center shadow-xs">${enCarrito}</span>
            </a>

            <!-- Botón Perfil -->
            <%@ include file="perfil.jsp" %>
        </div>
    </div>

    <!-- Barra de búsqueda desplegable en celular -->
    <div id="mobileSearchBar" class="hidden md:hidden px-4 pb-3">
        <div class="relative">
            <input 
                type="search" 
                id="searchMobile"
                placeholder="Buscar mango, piña, mix..." 
                class="w-full pl-9 pr-4 py-2 text-sm bg-white border border-cv-dark/15 rounded-full text-cv-dark placeholder:text-cv-dark/45 focus:outline-none focus:border-cv-green focus:ring-2 focus:ring-cv-green/20"
            >
            <svg class="w-4 h-4 text-cv-dark/50 absolute left-3 top-1/2 -translate-y-1/2" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                <circle cx="11" cy="11" r="8"></circle>
                <path stroke-linecap="round" d="m21 21-4.3-4.3"></path>
            </svg>
        </div>
    </div>
</header>

<script>
    // Cabecera: sincroniza los dos buscadores (escritorio y celular) y despliega el de celular.
    // Avisa al catálogo con el evento "krocia:busqueda" (así no depende de ninguna otra parte de la página).
    (function () {
        const searchDesktop = document.getElementById('searchDesktop');
        const searchMobile = document.getElementById('searchMobile');

        function buscar(valor) {
            if (searchDesktop && searchDesktop.value !== valor) searchDesktop.value = valor;
            if (searchMobile && searchMobile.value !== valor) searchMobile.value = valor;
            document.dispatchEvent(new CustomEvent('krocia:busqueda', { detail: valor }));
        }

        if (searchDesktop) searchDesktop.addEventListener('input', e => buscar(e.target.value));
        if (searchMobile) searchMobile.addEventListener('input', e => buscar(e.target.value));

        const btnToggleSearch = document.getElementById('btnToggleSearch');
        const mobileSearchBar = document.getElementById('mobileSearchBar');
        if (btnToggleSearch && mobileSearchBar) {
            btnToggleSearch.addEventListener('click', () => {
                mobileSearchBar.classList.toggle('hidden');
                if (!mobileSearchBar.classList.contains('hidden')) {
                    searchMobile.focus();
                }
            });
        }
    })();
</script>
