<%-- NAVBAR DEL CATÁLOGO (logo, buscador, carrito y perfil). Su script avisa a las tarjetas con "krocia:busqueda". Reutilizable en otras páginas. --%>
<header class="sticky top-0 z-40 bg-cv-cream/95 backdrop-blur-md border-b border-cv-dark/10">
    <div class="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between gap-3">

        <!-- Marca / Logo (Apunta a tu ruta de recursos, ej. assets/img/logo-crispa-verde.jpg) -->
        <a href="index.jsp" class="flex items-center gap-2.5 shrink-0 group">
            <img 
                src="${pageContext.request.contextPath}/assets/img/logo-crispa-verde.jpg" 
                alt="Logo Crispa Verde" 
                class="w-10 h-10 sm:w-11 sm:h-11 rounded-xl object-cover border border-cv-dark/10 bg-white shadow-xs"
                onerror="this.style.display='none'; this.nextElementSibling.classList.remove('hidden');"
            >
            <!-- Respaldo visual SVG fiel al logo si aún no se ha copiado el archivo de imagen -->
            <div class="hidden w-10 h-10 sm:w-11 sm:h-11 rounded-xl bg-white border border-cv-dark/10 flex items-center justify-center shadow-xs">
                <svg viewBox="0 0 64 64" class="w-8 h-8" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M14 48C8.5 41.5 6 33 7.5 24C10 11.5 21 5 32 5C43 5 54 11.5 56.5 24C58 33 55.5 41.5 50 48" stroke="#14471F" stroke-width="2.5" stroke-linecap="round"/>
                    <path d="M15 28H22V41C22 47.5 26 51 30 52V56C21.5 54.5 15 48.5 15 40V28Z" fill="#F7A51D"/>
                    <path d="M49 28H42V41C42 47.5 38 51 34 52V56C42.5 54.5 49 48.5 49 40V28Z" fill="#F7A51D"/>
                    <path d="M31 48C23 45 20 36 22 28C28 31 31 38 31 48Z" fill="#14471F"/>
                    <path d="M33 48C41 45 44 36 42 28C36 31 33 38 33 48Z" fill="#4AA64A"/>
                    <path d="M32 28V16M32 21C27 19 24 15 24 12C28 12 31 15 32 21ZM32 21C37 19 40 15 40 12C36 12 33 15 32 21Z" stroke="#14471F" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/>
                    <circle cx="32" cy="10" r="2.5" fill="#14471F"/>
                </svg>
            </div>

            <div class="leading-none">
                <span class="text-base sm:text-lg font-extrabold tracking-tight text-cv-dark">CRISPA</span>
                <span class="inline-block w-1.5 h-1.5 rounded-full bg-cv-green mx-0.5 align-middle"></span>
                <span class="text-base sm:text-lg font-extrabold tracking-tight text-cv-green">VERDE</span>
            </div>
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
            <button 
                type="button" 
                aria-label="Ver carrito"
                class="relative p-2.5 rounded-full text-cv-dark hover:bg-cv-dark/5 active:bg-cv-dark/10 transition cursor-pointer">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M2.25 3h1.386c.51 0 .955.343 1.087.835l.383 1.437M7.5 14.25a3 3 0 0 0-3 3h15.75m-12.75-3h11.218c1.121-2.3 2.1-4.684 2.924-7.138a60.114 60.114 0 0 0-16.536-1.84M7.5 14.25 5.106 5.272M6 20.25a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Zm12.75 0a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Z"/>
                </svg>
                <span id="cartBadge" class="absolute top-1 right-1 min-w-[18px] h-[18px] px-1 rounded-full bg-cv-orange text-cv-dark text-[11px] font-bold flex items-center justify-center shadow-xs">
                    0
                </span>
            </button>

            <!-- Botón Perfil -->
            <button 
                type="button" 
                aria-label="Perfil de usuario"
                class="p-2.5 rounded-full text-cv-dark hover:bg-cv-dark/5 active:bg-cv-dark/10 transition cursor-pointer">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.501 20.118a7.5 7.5 0 0 1 14.998 0A17.933 17.933 0 0 1 12 21.75c-2.676 0-5.216-.584-7.499-1.632Z"/>
                </svg>
            </button>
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
