<%-- NAVBAR DEL CARRITO (flecha de regreso al catálogo y perfil). --%>
<header class="sticky top-0 z-40 bg-cv-cream/95 backdrop-blur-md border-b border-cv-dark/10">
    <div class="max-w-6xl mx-auto px-3 py-2.5 flex items-center justify-between gap-2">
        <a href="${pageContext.request.contextPath}/" aria-label="Volver al catálogo" class="flex items-center gap-2 min-h-11">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="m15 18-6-6 6-6"/></svg>
            <span class="text-sm sm:text-lg font-extrabold tracking-tight">CRISPA <span class="text-cv-green">VERDE</span></span>
        </a>
        <div class="flex items-center gap-1">
            <button type="button" aria-label="Perfil" class="p-3 rounded-full hover:bg-cv-dark/5 cursor-pointer"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" aria-hidden="true"><path stroke-linecap="round" d="M16 6a4 4 0 1 1-8 0 4 4 0 0 1 8 0ZM4.5 20a7.5 7.5 0 0 1 15 0"/></svg></button>
        </div>
    </div>
</header>
