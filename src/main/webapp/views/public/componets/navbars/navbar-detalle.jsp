<%-- NAVBAR DEL DETALLE (flecha de regreso al catálogo, carrito y perfil). El contador #cartBadge lo actualiza producto.jsp. --%>
<header class="sticky top-0 z-40 bg-cv-cream/95 backdrop-blur-md border-b border-cv-dark/10">
    <div class="max-w-6xl mx-auto px-3 py-2.5 flex items-center justify-between gap-2">
        <a href="${pageContext.request.contextPath}/" aria-label="Volver al catálogo" class="flex items-center gap-2 min-h-11">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="m15 18-6-6 6-6"/></svg>
            <span class="text-sm sm:text-lg font-extrabold tracking-tight">CRISPA <span class="text-cv-green">VERDE</span></span>
        </a>
        <div class="flex items-center gap-1">
            <button type="button" aria-label="Ver carrito" class="relative p-3 rounded-full hover:bg-cv-dark/5 cursor-pointer"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="M3 3h2l2.4 11h10.8l2-8H6M9 20h.01M17 20h.01"/></svg>
                <span id="cartBadge" class="absolute top-1 right-1 min-w-[18px] h-[18px] px-1 rounded-full bg-cv-orange text-[11px] font-bold flex items-center justify-center">0</span>
            </button>
            <button type="button" aria-label="Perfil" class="p-3 rounded-full hover:bg-cv-dark/5 cursor-pointer"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" d="M16 6a4 4 0 1 1-8 0 4 4 0 0 1 8 0ZM4.5 20a7.5 7.5 0 0 1 15 0"/></svg></button>
        </div>
    </div>
</header>
