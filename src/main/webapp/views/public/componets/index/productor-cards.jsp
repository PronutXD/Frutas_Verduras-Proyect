<%-- COMPONENTE: TARJETAS DE PRODUCTO + aviso "agregado al carrito".
     Escucha "krocia:categoria" (filtros) y "krocia:busqueda" (header).
     Cualquier botón con data-agregar="Nombre" suma al contador del carrito (#cartBadge, en header.jsp). --%>
<section aria-label="Catálogo de productos">
    <div id="productGrid" class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-3.5 sm:gap-5">

        <article
            data-category="frutas"
            data-name="mango deshidratado"
            class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">

            <!-- Fotografía del producto -->
            <div class="relative aspect-square bg-cv-cream overflow-hidden">
                <img
                    src="https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&amp;fit=crop&amp;w=600&amp;q=80"
                    alt="Mango Deshidratado"
                    loading="lazy"
                    class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                >
                <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold text-cv-dark border bg-cv-cream/95 border-cv-dark/10">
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
                        data-agregar="Mango Deshidratado"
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

        <article
            data-category="frutas"
            data-name="piña deshidratada"
            class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">

            <!-- Fotografía del producto -->
            <div class="relative aspect-square bg-cv-cream overflow-hidden">
                <img
                    src="https://images.unsplash.com/photo-1589820296156-2454bb8a6ad1?auto=format&amp;fit=crop&amp;w=600&amp;q=80"
                    alt="Piña Deshidratada"
                    loading="lazy"
                    class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                >
                <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold text-cv-dark border bg-cv-cream/95 border-cv-dark/10">
                    Frutas
                </span>
            </div>

            <!-- Información y acción -->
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
                        data-agregar="Piña Deshidratada"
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

        <article
            data-category="frutas"
            data-name="banano deshidratado"
            class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">

            <!-- Fotografía del producto -->
            <div class="relative aspect-square bg-cv-cream overflow-hidden">
                <img
                    src="https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&amp;fit=crop&amp;w=600&amp;q=80"
                    alt="Banano Deshidratado"
                    loading="lazy"
                    class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                >
                <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold text-cv-dark border bg-cv-cream/95 border-cv-dark/10">
                    Frutas
                </span>
            </div>

            <!-- Información y acción -->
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
                        data-agregar="Banano Deshidratado"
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

        <article
            data-category="mix"
            data-name="mix de frutas deshidratadas"
            class="product-card group bg-white rounded-2xl border border-cv-dark/10 overflow-hidden shadow-xs hover:shadow-md hover:border-cv-green/40 transition flex flex-col">

            <!-- Fotografía del producto -->
            <div class="relative aspect-square bg-cv-cream overflow-hidden">
                <img
                    src="https://images.unsplash.com/photo-1610832958506-aa56368176cf?auto=format&amp;fit=crop&amp;w=600&amp;q=80"
                    alt="Mix de Frutas Deshidratadas"
                    loading="lazy"
                    class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                >
                <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold text-cv-dark border bg-cv-orange/20 border-cv-orange/40">
                    Mix
                </span>
            </div>

            <!-- Información y acción -->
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
                        data-agregar="Mix de Frutas"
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

    <div id="emptyState" class="hidden text-center py-12 px-4 bg-white rounded-2xl border border-cv-dark/10 mt-4">
        <p class="text-sm sm:text-base font-semibold text-cv-dark">
            No encontramos productos en esta categoría por ahora.
        </p>
        <p class="text-xs text-cv-dark/60 mt-1">
            Prueba seleccionando "Todos" o limpiando tu búsqueda.
        </p>
    </div>
</section>

<div id="toast" class="fixed bottom-5 left-1/2 -translate-x-1/2 z-50 pointer-events-none opacity-0 transition-opacity duration-200">
    <div class="bg-cv-dark text-white text-xs sm:text-sm font-medium px-4 py-2.5 rounded-full shadow-lg flex items-center gap-2">
        <span class="w-2 h-2 rounded-full bg-cv-orange"></span>
        <span id="toastText">Producto agregado</span>
    </div>
</div>

<script>
    // Catálogo: muestra u oculta tarjetas según la categoría ("krocia:categoria") y el texto ("krocia:busqueda").
    (function () {
        let filtroActual = 'todos';
        let textoBusqueda = '';

        const cards = document.querySelectorAll('.product-card');
        const emptyState = document.getElementById('emptyState');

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

        document.addEventListener('krocia:categoria', e => { filtroActual = e.detail; aplicarFiltros(); });
        document.addEventListener('krocia:busqueda', e => { textoBusqueda = e.detail; aplicarFiltros(); });
    })();
</script>

<script>
    (function () {
        let totalCarrito = 0;
        let toastTimer;
        const toast = document.getElementById('toast');
        const toastText = document.getElementById('toastText');

        document.addEventListener('click', e => {
            const boton = e.target.closest('[data-agregar]');
            if (!boton) return;

            totalCarrito++;
            const cartBadge = document.getElementById('cartBadge');   // el contador vive en la cabecera
            if (cartBadge) cartBadge.textContent = totalCarrito;

            toastText.textContent = boton.dataset.agregar + ' agregado al carrito';
            toast.classList.remove('opacity-0');
            clearTimeout(toastTimer);
            toastTimer = setTimeout(() => {
                toast.classList.add('opacity-0');
            }, 1800);
        });
    })();
</script>
