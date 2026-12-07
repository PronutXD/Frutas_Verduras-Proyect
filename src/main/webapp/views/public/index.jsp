<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crispa Verde | Frutas y Verduras Deshidratadas</title>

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
</head>
<body class="bg-cv-cream text-cv-dark font-sans antialiased min-h-screen flex flex-col">

    <%-- ===================================================================== --%>
    <%-- INICIO COMPONENTE: CABECERA PRINCIPAL (Extraer a header.jspf)         --%>
    <%-- ===================================================================== --%>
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
    <%-- ===================================================================== --%>
    <%-- FIN COMPONENTE: CABECERA PRINCIPAL                                    --%>
    <%-- ===================================================================== --%>

    <!-- Contenido Principal -->
    <main class="flex-1 max-w-6xl w-full mx-auto px-4 pt-5 pb-12">

        <!-- Encabezado compacto de tienda -->
        <section class="mb-5">
            <span class="inline-flex items-center gap-1.5 text-xs font-semibold uppercase tracking-wider text-cv-green bg-cv-green/10 px-3 py-1 rounded-full mb-2">
                <span class="w-1.5 h-1.5 rounded-full bg-cv-orange"></span>
                100% Natural &bull; Crujiente
            </span>
            <h1 class="text-xl sm:text-2xl font-bold text-cv-dark tracking-tight">
                Snacks deshidratados listos para disfrutar
            </h1>
            <p class="text-xs sm:text-sm text-cv-dark/70 mt-1">
                Frutas y verduras seleccionadas sin azúcares añadidos ni conservantes.
            </p>
        </section>

        <!-- Barra de Filtros por Categoría -->
        <section aria-label="Filtros de categoría" class="mb-6">
            <div class="flex items-center gap-2 overflow-x-auto no-scrollbar pb-1" id="categoryFilters">
                <button 
                    type="button" 
                    data-filter="todos"
                    class="filter-btn active shrink-0 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold bg-cv-dark text-white shadow-xs transition cursor-pointer">
                    Todos
                </button>
                <button 
                    type="button" 
                    data-filter="frutas"
                    class="filter-btn shrink-0 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold bg-white text-cv-dark border border-cv-dark/15 hover:border-cv-green transition cursor-pointer">
                    Frutas
                </button>
                <button 
                    type="button" 
                    data-filter="verduras"
                    class="filter-btn shrink-0 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold bg-white text-cv-dark border border-cv-dark/15 hover:border-cv-green transition cursor-pointer">
                    Verduras
                </button>
                <button 
                    type="button" 
                    data-filter="mix"
                    class="filter-btn shrink-0 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold bg-white text-cv-dark border border-cv-dark/15 hover:border-cv-green transition cursor-pointer">
                    Mix
                </button>
            </div>
        </section>

        <!-- Cuadrícula de Productos (2 columnas en celular, 3 en tablet, 4 en computadora) -->
        <section aria-label="Catálogo de productos">
            <div id="productGrid" class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-3.5 sm:gap-5">

                <%-- ===================================================================== --%>
                <%-- INICIO COMPONENTE: TARJETA DE PRODUCTO (Extraer a productCard.jspf)   --%>
                <%-- ===================================================================== --%>
                <article 
                    data-category="frutas" 
                    data-name="mango deshidratado"
                    class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">
                    
                    <!-- Fotografía del producto -->
                    <div class="relative aspect-square bg-cv-cream overflow-hidden">
                        <img 
                            src="https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&fit=crop&w=600&q=80" 
                            alt="Mango Deshidratado" 
                            loading="lazy"
                            class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                        >
                        <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-cv-cream/95 text-cv-dark border border-cv-dark/10">
                            Frutas
                        </span>
                    </div>

                    <!-- Información y acción -->
                    <div class="p-3.5 sm:p-4 flex-1 flex flex-col justify-between gap-3">
                        <div>
                            <h2 class="text-sm sm:text-base font-bold text-cv-dark leading-snug line-clamp-2">
                                Mango Deshidratado
                            </h2>
                            <p class="text-[11px] sm:text-xs text-cv-dark/60 mt-0.5">
                                Láminas dulces y crujientes
                            </p>
                        </div>

                        <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
                            <span class="text-base sm:text-lg font-extrabold text-cv-dark whitespace-nowrap">
                                L --
                            </span>
                            <button 
                                type="button" 
                                onclick="agregarAlCarrito('Mango Deshidratado')"
                                aria-label="Agregar Mango Deshidratado"
                                class="inline-flex items-center justify-center gap-1.5 px-3 py-2 rounded-xl bg-cv-green hover:bg-cv-dark active:scale-95 text-white text-xs sm:text-sm font-semibold transition cursor-pointer">
                                <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/>
                                </svg>
                                <span>Agregar</span>
                            </button>
                        </div>
                    </div>
                </article>
                <%-- ===================================================================== --%>
                <%-- FIN COMPONENTE: TARJETA DE PRODUCTO                                   --%>
                <%-- ===================================================================== --%>

                <!-- Producto 2: Piña -->
                <article 
                    data-category="frutas" 
                    data-name="piña deshidratada"
                    class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">
                    <div class="relative aspect-square bg-cv-cream overflow-hidden">
                        <img 
                            src="https://images.unsplash.com/photo-1589820296156-2454bb8a6ad1?auto=format&fit=crop&w=600&q=80" 
                            alt="Piña Deshidratada" 
                            loading="lazy"
                            class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                        >
                        <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-cv-cream/95 text-cv-dark border border-cv-dark/10">
                            Frutas
                        </span>
                    </div>
                    <div class="p-3.5 sm:p-4 flex-1 flex flex-col justify-between gap-3">
                        <div>
                            <h2 class="text-sm sm:text-base font-bold text-cv-dark leading-snug line-clamp-2">
                                Piña Deshidratada
                            </h2>
                            <p class="text-[11px] sm:text-xs text-cv-dark/60 mt-0.5">
                                Rodajas tropicales intensas
                            </p>
                        </div>
                        <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
                            <span class="text-base sm:text-lg font-extrabold text-cv-dark whitespace-nowrap">
                                L --
                            </span>
                            <button 
                                type="button" 
                                onclick="agregarAlCarrito('Piña Deshidratada')"
                                aria-label="Agregar Piña Deshidratada"
                                class="inline-flex items-center justify-center gap-1.5 px-3 py-2 rounded-xl bg-cv-green hover:bg-cv-dark active:scale-95 text-white text-xs sm:text-sm font-semibold transition cursor-pointer">
                                <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/>
                                </svg>
                                <span>Agregar</span>
                            </button>
                        </div>
                    </div>
                </article>

                <!-- Producto 3: Banano -->
                <article 
                    data-category="frutas" 
                    data-name="banano deshidratado"
                    class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">
                    <div class="relative aspect-square bg-cv-cream overflow-hidden">
                        <img 
                            src="https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=600&q=80" 
                            alt="Banano Deshidratado" 
                            loading="lazy"
                            class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                        >
                        <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-cv-cream/95 text-cv-dark border border-cv-dark/10">
                            Frutas
                        </span>
                    </div>
                    <div class="p-3.5 sm:p-4 flex-1 flex flex-col justify-between gap-3">
                        <div>
                            <h2 class="text-sm sm:text-base font-bold text-cv-dark leading-snug line-clamp-2">
                                Banano Deshidratado
                            </h2>
                            <p class="text-[11px] sm:text-xs text-cv-dark/60 mt-0.5">
                                Chips naturales extra crocantes
                            </p>
                        </div>
                        <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
                            <span class="text-base sm:text-lg font-extrabold text-cv-dark whitespace-nowrap">
                                L --
                            </span>
                            <button 
                                type="button" 
                                onclick="agregarAlCarrito('Banano Deshidratado')"
                                aria-label="Agregar Banano Deshidratado"
                                class="inline-flex items-center justify-center gap-1.5 px-3 py-2 rounded-xl bg-cv-green hover:bg-cv-dark active:scale-95 text-white text-xs sm:text-sm font-semibold transition cursor-pointer">
                                <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/>
                                </svg>
                                <span>Agregar</span>
                            </button>
                        </div>
                    </div>
                </article>

                <!-- Producto 4: Mix de Frutas -->
                <article 
                    data-category="mix" 
                    data-name="mix de frutas deshidratadas"
                    class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">
                    <div class="relative aspect-square bg-cv-cream overflow-hidden">
                        <img 
                            src="https://images.unsplash.com/photo-1610832958506-aa56368176cf?auto=format&fit=crop&w=600&q=80" 
                            alt="Mix de Frutas Deshidratadas" 
                            loading="lazy"
                            class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                        >
                        <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-cv-orange/20 text-cv-dark border border-cv-orange/40">
                            Mix
                        </span>
                    </div>
                    <div class="p-3.5 sm:p-4 flex-1 flex flex-col justify-between gap-3">
                        <div>
                            <h2 class="text-sm sm:text-base font-bold text-cv-dark leading-snug line-clamp-2">
                                Mix de Frutas
                            </h2>
                            <p class="text-[11px] sm:text-xs text-cv-dark/60 mt-0.5">
                                Mango, piña y banano surtidos
                            </p>
                        </div>
                        <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
                            <span class="text-base sm:text-lg font-extrabold text-cv-dark whitespace-nowrap">
                                L --
                            </span>
                            <button 
                                type="button" 
                                onclick="agregarAlCarrito('Mix de Frutas')"
                                aria-label="Agregar Mix de Frutas"
                                class="inline-flex items-center justify-center gap-1.5 px-3 py-2 rounded-xl bg-cv-green hover:bg-cv-dark active:scale-95 text-white text-xs sm:text-sm font-semibold transition cursor-pointer">
                                <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/>
                                </svg>
                                <span>Agregar</span>
                            </button>
                        </div>
                    </div>
                </article>

            </div>

            <!-- Estado vacío al filtrar o buscar -->
            <div id="emptyState" class="hidden text-center py-12 px-4 bg-white rounded-2xl border border-cv-dark/10 mt-4">
                <p class="text-sm sm:text-base font-semibold text-cv-dark">
                    No encontramos productos en esta categoría por ahora.
                </p>
                <p class="text-xs text-cv-dark/60 mt-1">
                    Prueba seleccionando "Todos" o limpiando tu búsqueda.
                </p>
            </div>
        </section>

    </main>

    <!-- Notificación visual rápida al agregar producto -->
    <div id="toast" class="fixed bottom-5 left-1/2 -translate-x-1/2 z-50 pointer-events-none opacity-0 transition-opacity duration-200">
        <div class="bg-cv-dark text-white text-xs sm:text-sm font-medium px-4 py-2.5 rounded-full shadow-lg flex items-center gap-2">
            <span class="w-2 h-2 rounded-full bg-cv-orange"></span>
            <span id="toastText">Producto agregado</span>
        </div>
    </div>

    <!-- Interactividad básica de interfaz (filtros, búsqueda y contador de carrito) -->
    <script>
        let totalCarrito = 0;
        let filtroActual = 'todos';
        let textoBusqueda = '';

        const cards = document.querySelectorAll('.product-card');
        const emptyState = document.getElementById('emptyState');
        const filterButtons = document.querySelectorAll('.filter-btn');
        const cartBadge = document.getElementById('cartBadge');
        const toast = document.getElementById('toast');
        const toastText = document.getElementById('toastText');
        let toastTimer;

        function aplicarFiltros() {
            let visibles = 0;
            cards.forEach(card => {
                const categoria = card.dataset.category;
                const nombre = card.dataset.name;
                const coincideCategoria = (filtroActual === 'todos') || (categoria === filtroActual);
                const coincideTexto = nombre.includes(textoBusqueda.trim().toLowerCase());

                if (coincideCategoria && coincideTexto) {
                    card.classList.remove('hidden');
                    visibles++;
                } else {
                    card.classList.add('hidden');
                }
            });

            emptyState.classList.toggle('hidden', visibles > 0);
        }

        // Eventos de botones de categoría
        filterButtons.forEach(btn => {
            btn.addEventListener('click', () => {
                filtroActual = btn.dataset.filter;

                filterButtons.forEach(b => {
                    b.classList.remove('bg-cv-dark', 'text-white', 'shadow-xs');
                    b.classList.add('bg-white', 'text-cv-dark', 'border', 'border-cv-dark/15');
                });

                btn.classList.remove('bg-white', 'text-cv-dark', 'border', 'border-cv-dark/15');
                btn.classList.add('bg-cv-dark', 'text-white', 'shadow-xs');

                aplicarFiltros();
            });
        });

        // Búsqueda en tiempo real (móvil y escritorio sincronizados)
        const searchDesktop = document.getElementById('searchDesktop');
        const searchMobile = document.getElementById('searchMobile');

        function manejarBusqueda(valor) {
            textoBusqueda = valor;
            if (searchDesktop && searchDesktop.value !== valor) searchDesktop.value = valor;
            if (searchMobile && searchMobile.value !== valor) searchMobile.value = valor;
            aplicarFiltros();
        }

        if (searchDesktop) searchDesktop.addEventListener('input', e => manejarBusqueda(e.target.value));
        if (searchMobile) searchMobile.addEventListener('input', e => manejarBusqueda(e.target.value));

        // Desplegar buscador en móvil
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

        // Contador visual de carrito
        function agregarAlCarrito(nombreProducto) {
            totalCarrito++;
            cartBadge.textContent = totalCarrito;

            toastText.textContent = nombreProducto + ' agregado al carrito';
            toast.classList.remove('opacity-0');
            clearTimeout(toastTimer);
            toastTimer = setTimeout(() => {
                toast.classList.add('opacity-0');
            }, 1800);
        }
    </script>
    <%@include file="componets/chatbot-cliente.jsp" %>
</body>
</html>